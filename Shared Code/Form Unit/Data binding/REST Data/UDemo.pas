unit UDemo;

{ TMS FNC Core - REST Data

  A TTMSFNCDataLinkREST reads the answer of a web service into a TTMSFNCDataSet: the address and the resource, the
  dialect of the service (REST or XData), the way of signing in, the pages and a filter are properties of the link.
  Load reads them while the application goes on, page after page, and a load can be stopped; OnLoaded then opens the
  dataset. The secret of a sign-in has a name here, never a value: the link asks for the value and keeps it in the
  credential store of the system. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Grids, VCL.TMSFNCThemeStyles,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Math, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.StdCtrls, FMX.Edit, FMX.Grid, FMX.Grid.Style, FMX.ScrollBox, FMX.Layouts, FMX.Objects, FMX.ListBox,
  FMX.Controls.Presentation,
  {$ENDIF}
  Data.DB, TMS.TMSFNCDataSet,
  {$IFDEF VCL}
  VCL.TMSFNCDataLinkREST,
  {$ELSE}
  FMX.TMSFNCDataLinkREST,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    AddressEditLabel: TDemoLabel;
    AddressEdit: TEdit;
    ResourceEditLabel: TDemoLabel;
    ResourceEdit: TEdit;
    KindComboLabel: TDemoLabel;
    KindCombo: TDemoComboBox;
    AuthComboLabel: TDemoLabel;
    AuthCombo: TDemoComboBox;
    SecretEditLabel: TDemoLabel;
    SecretEdit: TEdit;
    PagingComboLabel: TDemoLabel;
    PagingCombo: TDemoComboBox;
    PageSizeEditLabel: TDemoLabel;
    PageSizeEdit: TEdit;
    FilterEditLabel: TDemoLabel;
    FilterEdit: TEdit;
    LoadRow: TDemoBox;
    LoadButton: TDemoButton;
    StopButton: TDemoButton;
    StatusCard: TDemoCard;
    StatusCode: TDemoLabel;
    StatusDuration: TDemoLabel;
    StatusText: TDemoLabel;
    GridCard: TDemoCard;
    GridHeader: TDemoBox;
    RecordLabel: TDemoLabel;
    GridCaption: TDemoLabel;
    Grid: TStringGrid;
    Link: TTMSFNCDataLinkREST;
    DataSet: TTMSFNCDataSet;
    procedure AuthChange(Sender: TObject);
    procedure LoadClick(Sender: TObject);
    procedure StopClick(Sender: TObject);
    procedure LinkLoaded(Sender: TObject; ARecordCount: Integer);
    procedure LinkError(Sender: TObject; AStatusCode: Integer; const AMessage: string);
    {$IFDEF FMX}
    procedure GridSelectCell(Sender: TObject; const ACol, ARow: Integer; var CanSelect: Boolean);
    {$ELSE}
    procedure GridSelectCell(Sender: TObject; ACol, ARow: LongInt; var CanSelect: Boolean);
    {$ENDIF}
  private
    procedure SetStatus(const ACode, AText, ADuration: string);
    procedure ClearRecords;
    procedure ShowRecords;
    procedure ShowRecordNumber;
  protected
    procedure ThemeChanged(Sender: TObject); override;
  end;

var
  Form1: TForm1;

implementation

{$IFDEF FMX}
{$R *.fmx}
{$ENDIF}
{$IFDEF VCL}
{$R *.dfm}
{$ENDIF}

const
  { the columns leave room for the scroll bar and the lines of the grid }
  ScrollBarRoom = 28;
  { the items of AuthCombo }
  AuthKinds: array[0..2] of TTMSFNCDataRESTAuth = (draNone, draBearer, draAPIKeyHeader);

procedure TForm1.AuthChange(Sender: TObject);
begin
  SecretEdit.Enabled := AuthCombo.ItemIndex > 0;
end;

procedure TForm1.LoadClick(Sender: TObject);
begin
  DataSet.Active := False;
  ClearRecords;
  Link.BaseURL := AddressEdit.Text;
  Link.Resource := ResourceEdit.Text;
  Link.Dialect := TTMSFNCDataRESTDialect(KindCombo.ItemIndex);
  Link.Auth := AuthKinds[AuthCombo.ItemIndex];
  Link.Secret := SecretEdit.Text;
  Link.Paging := TTMSFNCDataRESTPaging(PagingCombo.ItemIndex);
  { an XData service gets its pages from a page size alone, so all at once is a size of 0 }
  Link.PageSize := 0;
  if Link.Paging <> drpNone then
    Link.PageSize := StrToIntDef(PageSizeEdit.Text, 0);
  { XData has its own filter parameter; a REST service takes its filter as parameters of its own }
  Link.Filter := '';
  Link.Query := '';
  if Link.Dialect = drdXData then
    Link.Filter := FilterEdit.Text
  else
    Link.Query := FilterEdit.Text;
  SetStatus('-', 'Loading...', '');
  ShowLastAction('Loading');
  Link.Load;
end;

procedure TForm1.StopClick(Sender: TObject);
begin
  if not Link.Loading then
    Exit;
  Link.Cancel;
  SetStatus('-', 'Stopped before the answer was complete.', '');
  ShowLastAction('Loading stopped');
end;

procedure TForm1.LinkLoaded(Sender: TObject; ARecordCount: Integer);
var
  pages: Integer;
begin
  DataSet.Active := True;
  ShowRecords;
  SetStatus(IntToStr(Link.LastStatusCode), 'GET ' + Link.RequestURL, Format('%d ms', [Link.LastDuration]));
  pages := 1;
  if Link.PageSize > 0 then
    pages := Max(1, Ceil(ARecordCount / Link.PageSize));
  ShowLastAction(Format('Loaded %s in %s', [Counted(ARecordCount, 'record'), Counted(pages, 'page')]));
end;

procedure TForm1.LinkError(Sender: TObject; AStatusCode: Integer; const AMessage: string);
var
  code: string;
begin
  code := 'Error';
  if AStatusCode > 0 then
    code := IntToStr(AStatusCode);
  SetStatus(code, AMessage, '');
  ShowLastAction('The service could not be read');
end;

procedure TForm1.SetStatus(const ACode, AText, ADuration: string);
begin
  {$IFDEF FMX}
  { the address of a request holds '&', which a label takes as an accelerator }
  StatusText.PrefixStyle := TPrefixStyle.NoPrefix;
  {$ENDIF}
  StatusCode.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := ACode;
  StatusText.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := AText;
  StatusDuration.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := ADuration;
end;

{ the names of the columns stay until the next records are there }
procedure TForm1.ClearRecords;
begin
  {$IFDEF FMX}
  Grid.RowCount := 0;
  RecordLabel.Text := '';
  {$ELSE}
  Grid.RowCount := 2;
  Grid.Rows[1].Clear;
  RecordLabel.Caption := '';
  {$ENDIF}
end;

{ the records of the dataset in the grid: a column per field }
procedure TForm1.ShowRecords;
var
  c, r, w: Integer;
  {$IFDEF FMX}
  column: TStringColumn;
  {$ENDIF}
begin
  if DataSet.FieldCount = 0 then
    Exit;
  w := Trunc(Grid.Width - {$IFDEF VCL}ScaleValue{$ENDIF}(ScrollBarRoom)) div DataSet.FieldCount;
  {$IFDEF FMX}
  Grid.ClearColumns;
  for c := 0 to DataSet.FieldCount - 1 do
  begin
    column := TStringColumn.Create(Grid);
    column.Header := DataSet.Fields[c].FieldName;
    column.Width := w;
    Grid.AddObject(column);
  end;
  Grid.RowCount := DataSet.RecordCount;
  {$ELSE}
  Grid.ColCount := DataSet.FieldCount;
  Grid.RowCount := Max(2, DataSet.RecordCount + 1);
  Grid.FixedRows := 1;
  for c := 0 to DataSet.FieldCount - 1 do
  begin
    Grid.ColWidths[c] := w;
    Grid.Cells[c, 0] := DataSet.Fields[c].FieldName;
  end;
  {$ENDIF}

  DataSet.DisableControls;
  try
    r := {$IFDEF FMX}0{$ELSE}1{$ENDIF};
    DataSet.First;
    while not DataSet.Eof do
    begin
      for c := 0 to DataSet.FieldCount - 1 do
        Grid.Cells[c, r] := DataSet.Fields[c].DisplayText;
      Inc(r);
      DataSet.Next;
    end;
    DataSet.First;
  finally
    DataSet.EnableControls;
  end;
  ShowRecordNumber;
end;

procedure TForm1.ShowRecordNumber;
begin
  RecordLabel.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} :=
    Format('record %d of %d', [DataSet.RecNo, DataSet.RecordCount]);
end;

{ a row of the grid is a record of the dataset }
{$IFDEF FMX}
procedure TForm1.GridSelectCell(Sender: TObject; const ACol, ARow: Integer; var CanSelect: Boolean);
{$ELSE}
procedure TForm1.GridSelectCell(Sender: TObject; ACol, ARow: LongInt; var CanSelect: Boolean);
{$ENDIF}
begin
  if not DataSet.Active or (DataSet.RecordCount = 0) then
    Exit;
  DataSet.RecNo := ARow + {$IFDEF FMX}1{$ELSE}0{$ENDIF};
  ShowRecordNumber;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([AddressEditLabel, ResourceEditLabel, KindComboLabel, AuthComboLabel, SecretEditLabel,
    PagingComboLabel, PageSizeEditLabel, FilterEditLabel, StatusCode, StatusText, GridCaption]);
  ColorTexts([StatusDuration, RecordLabel], True);
  ColorCards([GridCard, StatusCard]);
end;

end.
