unit UDemo;

{ TMS FNC Core - DataLink CSV and JSON

  A TTMSFNCDataLinkCSV or a TTMSFNCDataLinkJSON turns a plain text file into the records of a TTMSFNCDataSet: the
  fields come from the file, the dataset navigates, edits, appends and deletes like any TDataSet, and with
  AutoSaveChanges every post goes back to the file. The demo writes a small product list to the temporary folder
  as CSV and as JSON and shows the records next to the text of the file. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Forms, FMX.Controls, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Memo, FMX.Memo.Types, FMX.ScrollBox, FMX.Controls.Presentation,
  {$ENDIF}
  System.IOUtils, Data.DB, TMS.TMSFNCCustomDataLink, TMS.TMSFNCDataLinkCSV, TMS.TMSFNCDataLinkJSON, TMS.TMSFNCDataSet,
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    SourceCaption: TDemoLabel;
    SourceCombo: TDemoComboBox;
    FileText: TDemoLabel;
    ChangesCaption: TDemoLabel;
    SaveCombo: TDemoComboBox;
    RestockButton: TDemoButton;
    AppendButton: TDemoButton;
    DeleteButton: TDemoButton;
    ReloadButton: TDemoButton;
    ChangesNote: TDemoLabel;
    NavigateCaption: TDemoLabel;
    NavigateRow: TDemoBox;
    FirstButton: TDemoButton;
    PriorButton: TDemoButton;
    NextButton: TDemoButton;
    LastButton: TDemoButton;
    RecordsBox: TDemoBox;
    RecordsCaption: TDemoLabel;
    RecordsNote: TDemoLabel;
    RecordsMemo: TMemo;
    FileCaption: TDemoLabel;
    FileStatus: TDemoLabel;
    FileMemo: TMemo;
    procedure FormCreate(Sender: TObject);
    procedure SourceComboChange(Sender: TObject);
    procedure SaveComboChange(Sender: TObject);
    procedure RestockButtonClick(Sender: TObject);
    procedure AppendButtonClick(Sender: TObject);
    procedure DeleteButtonClick(Sender: TObject);
    procedure ReloadButtonClick(Sender: TObject);
    procedure FirstButtonClick(Sender: TObject);
    procedure PriorButtonClick(Sender: TObject);
    procedure NextButtonClick(Sender: TObject);
    procedure LastButtonClick(Sender: TObject);
  private
    FDataSet: TTMSFNCDataSet;
    FLink: TTMSFNCCustomDataLink;
    FCSVFile, FJSONFile, FFileName: string;
    FShowing: Boolean;
    procedure SetAutoSave(AValue: Boolean);
    procedure WriteSampleFiles;
    procedure OpenSource;
    procedure ShowRecords;
    procedure ShowFile;
    procedure ShowPosition;
    procedure DataChanged(DataSet: TDataSet);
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
  CSVText =
    'Name;Category;Price;Stock' + #13#10 +
    'Walnut desk;Furniture;749;4' + #13#10 +
    'Task chair;Furniture;289;12' + #13#10 +
    'Monitor arm;Accessories;89;30' + #13#10 +
    'Desk lamp;Lighting;59;17' + #13#10 +
    'Cable tray;Accessories;24;48' + #13#10 +
    'Floor lamp;Lighting;139;6' + #13#10;

  JSONText =
    '[' + #13#10 +
    '  {"Name": "Walnut desk", "Category": "Furniture", "Price": 749, "Stock": 4},' + #13#10 +
    '  {"Name": "Task chair", "Category": "Furniture", "Price": 289, "Stock": 12},' + #13#10 +
    '  {"Name": "Monitor arm", "Category": "Accessories", "Price": 89, "Stock": 30},' + #13#10 +
    '  {"Name": "Desk lamp", "Category": "Lighting", "Price": 59, "Stock": 17},' + #13#10 +
    '  {"Name": "Cable tray", "Category": "Accessories", "Price": 24, "Stock": 48},' + #13#10 +
    '  {"Name": "Floor lamp", "Category": "Lighting", "Price": 139, "Stock": 6}' + #13#10 +
    ']' + #13#10;

  { the mark of the current record in the records table }
  CurrentMark = '> ';
  OtherMark = '  ';
  ColumnGap = 2;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FCSVFile := TPath.Combine(TPath.GetTempPath, 'fnc-products.csv');
  FJSONFile := TPath.Combine(TPath.GetTempPath, 'fnc-products.json');
  WriteSampleFiles;
  FDataSet := TTMSFNCDataSet.Create(Self);
  FDataSet.AfterScroll := DataChanged;
  FDataSet.AfterPost := DataChanged;
  FDataSet.AfterDelete := DataChanged;
  OpenSource;
end;

{ UTF-8 without a byte order mark: the first field name of the CSV file would carry it }
procedure TForm1.WriteSampleFiles;
var
  enc: TEncoding;
begin
  enc := TUTF8Encoding.Create(False);
  try
    TFile.WriteAllText(FCSVFile, CSVText, enc);
    TFile.WriteAllText(FJSONFile, JSONText, enc);
  finally
    enc.Free;
  end;
end;

procedure TForm1.OpenSource;
var
  csv: TTMSFNCDataLinkCSV;
  js: TTMSFNCDataLinkJSON;
begin
  FDataSet.Active := False;
  FDataSet.DataLink := nil;
  FreeAndNil(FLink);
  if SourceCombo.ItemIndex = 0 then
  begin
    csv := TTMSFNCDataLinkCSV.Create(Self);
    { the separator is detected from the first lines; the first line holds the field names }
    csv.HasFieldNames := True;
    csv.FileName := FCSVFile;
    FFileName := FCSVFile;
    FLink := csv;
  end
  else
  begin
    js := TTMSFNCDataLinkJSON.Create(Self);
    { the root of the file is the array of records; a nested array is named with DataRootElement }
    js.FileName := FJSONFile;
    FFileName := FJSONFile;
    FLink := js;
  end;
  SetAutoSave(SaveCombo.ItemIndex = 0);
  FileText.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := FFileName;
  FDataSet.DataLink := FLink;
  FDataSet.Active := True;
  ShowRecords;
  ShowFile;
end;

{ the records as a text table: a column per field, as wide as its widest value }
procedure TForm1.ShowRecords;
var
  rows: TStringList;
  widths: array of Integer;
  rec: Integer;

  function Line(const AMark: string; const AValues: array of string): string;
  var
    J: Integer;
  begin
    Result := AMark;
    for J := 0 to High(AValues) do
      Result := Result + AValues[J] + StringOfChar(' ', widths[J] - Length(AValues[J]) + ColumnGap);
    Result := TrimRight(Result);
  end;

  function Values: TArray<string>;
  var
    J: Integer;
  begin
    SetLength(Result, FDataSet.FieldCount);
    for J := 0 to FDataSet.FieldCount - 1 do
      Result[J] := FDataSet.Fields[J].DisplayText;
  end;

  function Header: TArray<string>;
  var
    J: Integer;
  begin
    SetLength(Result, FDataSet.FieldCount);
    for J := 0 to FDataSet.FieldCount - 1 do
      Result[J] := FDataSet.Fields[J].FieldName + ' (' + FieldTypeNames[FDataSet.Fields[J].DataType] + ')';
  end;

  procedure Measure(const AValues: array of string);
  var
    J: Integer;
  begin
    for J := 0 to High(AValues) do
      if Length(AValues[J]) > widths[J] then
        widths[J] := Length(AValues[J]);
  end;

begin
  { the walk over the records scrolls the dataset: no second table while this one is built, and none while a record
    is being edited or appended, which the walk would cancel }
  if FShowing or not FDataSet.Active or (FDataSet.State in dsEditModes) then
    Exit;
  FShowing := True;
  FDataSet.DisableControls;
  rows := TStringList.Create;
  try
    rec := FDataSet.RecNo;
    SetLength(widths, FDataSet.FieldCount);
    Measure(Header);
    FDataSet.First;
    while not FDataSet.Eof do
    begin
      Measure(Values);
      FDataSet.Next;
    end;
    rows.Add(Line(OtherMark, Header));
    FDataSet.First;
    while not FDataSet.Eof do
    begin
      if FDataSet.RecNo = rec then
        rows.Add(Line(CurrentMark, Values))
      else
        rows.Add(Line(OtherMark, Values));
      FDataSet.Next;
    end;
    if rec > 0 then
      FDataSet.RecNo := rec;
    RecordsMemo.Lines.Assign(rows);
  finally
    rows.Free;
    FDataSet.EnableControls;
    FShowing := False;
  end;
end;

procedure TForm1.ShowFile;
begin
  if TFile.Exists(FFileName) then
  begin
    FileMemo.Lines.Text := TFile.ReadAllText(FFileName, TEncoding.UTF8);
    FileStatus.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := ExtractFileName(FFileName) + ' as it is on disk';
  end
  else
  begin
    FileMemo.Lines.Clear;
    FileStatus.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := 'The file does not exist';
  end;
end;

procedure TForm1.ShowPosition;
begin
  ShowLastAction('Record ' + IntToStr(FDataSet.RecNo) + ' of ' + IntToStr(FDataSet.RecordCount));
end;

procedure TForm1.SourceComboChange(Sender: TObject);
begin
  if not Assigned(FLink) then
    Exit;
  OpenSource;
  ShowLastAction('Opened ' + ExtractFileName(FFileName));
end;

procedure TForm1.SetAutoSave(AValue: Boolean);
begin
  if FLink is TTMSFNCDataLinkCSV then
    TTMSFNCDataLinkCSV(FLink).AutoSaveChanges := AValue
  else if FLink is TTMSFNCDataLinkJSON then
    TTMSFNCDataLinkJSON(FLink).AutoSaveChanges := AValue;
end;

procedure TForm1.SaveComboChange(Sender: TObject);
begin
  if not Assigned(FLink) then
    Exit;
  SetAutoSave(SaveCombo.ItemIndex = 0);
  ShowLastAction(SaveCombo.Items[SaveCombo.ItemIndex]);
end;

procedure TForm1.DataChanged(DataSet: TDataSet);
begin
  ShowRecords;
  ShowFile;
end;

procedure TForm1.FirstButtonClick(Sender: TObject);
begin
  FDataSet.First;
  ShowPosition;
end;

procedure TForm1.PriorButtonClick(Sender: TObject);
begin
  FDataSet.Prior;
  ShowPosition;
end;

procedure TForm1.NextButtonClick(Sender: TObject);
begin
  FDataSet.Next;
  ShowPosition;
end;

procedure TForm1.LastButtonClick(Sender: TObject);
begin
  FDataSet.Last;
  ShowPosition;
end;

procedure TForm1.RestockButtonClick(Sender: TObject);
begin
  if FDataSet.RecordCount = 0 then
    Exit;
  FDataSet.Edit;
  FDataSet.FieldByName('Stock').AsInteger := FDataSet.FieldByName('Stock').AsInteger + 10;
  FDataSet.Post;
  ShowLastAction(FDataSet.FieldByName('Name').AsString + ': stock ' + FDataSet.FieldByName('Stock').AsString);
end;

procedure TForm1.AppendButtonClick(Sender: TObject);
begin
  FDataSet.Append;
  FDataSet.FieldByName('Name').AsString := 'Bookshelf ' + IntToStr(FDataSet.RecordCount);
  FDataSet.FieldByName('Category').AsString := 'Furniture';
  FDataSet.FieldByName('Price').AsInteger := 199;
  FDataSet.FieldByName('Stock').AsInteger := 1;
  FDataSet.Post;
  ShowLastAction('Appended ' + FDataSet.FieldByName('Name').AsString);
end;

procedure TForm1.DeleteButtonClick(Sender: TObject);
var
  n: string;
begin
  if FDataSet.RecordCount = 0 then
    Exit;
  n := FDataSet.FieldByName('Name').AsString;
  FDataSet.Delete;
  ShowLastAction('Deleted ' + n);
end;

procedure TForm1.ReloadButtonClick(Sender: TObject);
begin
  if not TFile.Exists(FFileName) then
    WriteSampleFiles;
  OpenSource;
  ShowLastAction('Reloaded ' + ExtractFileName(FFileName));
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([SourceCaption, ChangesCaption, NavigateCaption, RecordsCaption, FileCaption]);
  ColorTexts([FileText, ChangesNote, RecordsNote, FileStatus], True);
end;

end.
