unit UDemo;

{ TMS FNC Core - Hints and Popups

  A TTMSFNCPopup shows any control in a small window placed beside another one: here a panel with a calendar and two
  buttons. A TTMSFNCHint shows a text with a picture and a shadow at a place you give, until you hide it. WEB has
  the popup only: TMS FNC Core has no hint component there. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Types, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, VCL.TMSFNCThemeStyles, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics,
  VCL.TMSFNCGraphicsTypes, VCL.TMSFNCBitmapContainer, VCL.TMSFNCHint, VCL.TMSFNCPopup,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Types, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls,
  FMX.Edit, FMX.Calendar, FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCBitmapContainer,
  FMX.TMSFNCHint, FMX.TMSFNCPopup,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, Types, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.Calendar,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCPopup,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    PopupCaption: TDemoLabel;
    PlaceComboLabel: TDemoLabel;
    PlaceCombo: TDemoComboBox;
    WidthEditLabel: TDemoLabel;
    WidthEdit: TEdit;
    HeightEditLabel: TDemoLabel;
    HeightEdit: TEdit;
    StayRow: TDemoBox;
    StayCheck: TCheckBox;
    StayLabel: TDemoLabel;
    OpenRow: TDemoBox;
    HintCaption: TDemoLabel;
    TextEditLabel: TDemoLabel;
    TextEdit: TEdit;
    PictureRow: TDemoBox;
    PictureCheck: TCheckBox;
    PictureLabel: TDemoLabel;
    ShadowRow: TDemoBox;
    ShadowCheck: TCheckBox;
    ShadowLabel: TDemoLabel;
    HintRow: TDemoBox;
    SubjectCard: TDemoCard;
    DateBox: TDemoBox;
    PrintBox: TDemoBox;
    PopupHeading: TDemoLabel;
    PopupNote: TDemoLabel;
    HintHeading: TDemoLabel;
    HintNote: TDemoLabel;
    CalendarPanel: TDemoBox;
    TodayBox: TDemoBox;
    CloseBox: TDemoBox;
    Popup: TTMSFNCPopup;
    procedure FormCreate(Sender: TObject);
    procedure OpenClick(Sender: TObject);
    procedure TodayClick(Sender: TObject);
    procedure CloseClick(Sender: TObject);
    procedure PopupOpened(Sender: TObject);
    procedure PopupClosed(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
    procedure HintClick(Sender: TObject);
  private
    FCalendar: {$IFDEF FMX}TCalendar{$ENDIF}{$IFDEF VCL}TMonthCalendar{$ENDIF}{$IFDEF WEBLIB}TCalendar{$ENDIF};
    FDateButton: TDemoButton;
    FOpenButton: TDemoButton;
    {$IFNDEF WEBLIB}
    FHint: TTMSFNCHint;
    FPictures: TTMSFNCBitmapContainer;
    FPrintButton: TDemoButton;
    FHintButton: TDemoButton;
    procedure CreateHintPicture;
    procedure PrintClick(Sender: TObject);
    procedure ShowHint;
    procedure HideHint;
    {$ENDIF}
  protected
    procedure ThemeChanged(Sender: TObject); override;
  end;

var
  Form1: TForm1;

implementation

{$IFDEF FMX}
{$R *.fmx}
{$ENDIF}
{$IFNDEF FMX}
{$R *.dfm}
{$ENDIF}

const
  { the items of PlaceCombo }
  Places: array[0..3] of TTMSFNCPopupPlacement = (ppBottom, ppTop, ppLeft, ppRight);

function IsChecked(ACheck: TCheckBox): Boolean;
begin
  Result := ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF};
end;

{ a button of the demo in a box of the form, filling it }
function AddButton(AOwner: TComponent; AParent: TDemoBox; const AText: string; AClick: TNotifyEvent): TDemoButton;
begin
  Result := TDemoButton.Create(AOwner);
  Result.Parent := AParent;
  Result.Align := {$IFDEF FMX}TAlignLayout.Client{$ELSE}alClient{$ENDIF};
  Result.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := AText;
  Result.OnClick := AClick;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FDateButton := AddButton(Self, DateBox, 'Pick a date', {$IFDEF WEBLIB}@{$ENDIF}OpenClick);
  FOpenButton := AddButton(Self, OpenRow, 'Open the popup', {$IFDEF WEBLIB}@{$ENDIF}OpenClick);
  AddButton(Self, TodayBox, 'Today', {$IFDEF WEBLIB}@{$ENDIF}TodayClick);
  AddButton(Self, CloseBox, 'Close', {$IFDEF WEBLIB}@{$ENDIF}CloseClick);

  { the calendar is made here: every framework has its own class }
  {$IFDEF FMX}
  FCalendar := TCalendar.Create(Self);
  {$ENDIF}
  {$IFDEF VCL}
  FCalendar := TMonthCalendar.Create(Self);
  {$ENDIF}
  {$IFDEF WEBLIB}
  FCalendar := TCalendar.Create(Self);
  {$ENDIF}
  FCalendar.Parent := CalendarPanel;
  {$IFDEF FMX}
  FCalendar.SetBounds(10, 10, 250, 212);
  {$ENDIF}
  {$IFDEF VCL}
  FCalendar.SetBounds(ScaleValue(10), ScaleValue(10), ScaleValue(250), ScaleValue(212));
  {$ENDIF}
  {$IFDEF WEBLIB}
  FCalendar.Left := 10;
  FCalendar.Top := 10;
  FCalendar.Width := 250;
  FCalendar.Height := 212;
  {$ENDIF}
  CalendarPanel.Visible := False;
  Popup.PlacementControl := FDateButton;
  Popup.ContentControl := CalendarPanel;

  {$IFNDEF WEBLIB}
  FPrintButton := AddButton(Self, PrintBox, 'Print', {$IFDEF WEBLIB}@{$ENDIF}PrintClick);
  FHintButton := AddButton(Self, HintRow, 'Show the hint', {$IFDEF WEBLIB}@{$ENDIF}HintClick);
  FHint := TTMSFNCHint.Create(Self);
  FPictures := TTMSFNCBitmapContainer.Create(Self);
  CreateHintPicture;
  FHint.BitmapContainer := FPictures;
  {$ELSE}
  { no hint component on WEB: its settings and texts are not shown }
  DemoDescription.Caption := 'Any control in a small window beside a button.';
  CodeText.Caption := 'Popup.PlacementControl := DateButton;'#13#10 +
    'Popup.ContentControl := CalendarPanel;'#13#10'Popup.Popup;';
  PrintBox.Visible := False;
  HintRow.Visible := False;
  HintCaption.Visible := False;
  TextEditLabel.Visible := False;
  TextEdit.Visible := False;
  PictureRow.Visible := False;
  ShadowRow.Visible := False;
  HintHeading.Visible := False;
  HintNote.Visible := False;
  {$ENDIF}
  SettingChange(nil);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if (csLoading in ComponentState) or not Assigned(FDateButton) then
    Exit;
  Popup.Placement := Places[PlaceCombo.ItemIndex];
  { the VCL popup takes its size in pixels of the screen, the other frameworks in design units }
  Popup.DropDownWidth := {$IFDEF VCL}ScaleValue{$ENDIF}(StrToIntDef(WidthEdit.Text, 270));
  Popup.DropDownHeight := {$IFDEF VCL}ScaleValue{$ENDIF}(StrToIntDef(HeightEdit.Text, 268));
  Popup.StaysOpen := IsChecked(StayCheck);
  {$IFNDEF WEBLIB}
  FHint.Shadow := IsChecked(ShadowCheck);
  HideHint;
  {$ENDIF}
end;

procedure TForm1.OpenClick(Sender: TObject);
begin
  Popup.Popup;
end;

procedure TForm1.PopupOpened(Sender: TObject);
begin
  ShowLastAction('Popup opened');
end;

procedure TForm1.PopupClosed(Sender: TObject);
begin
  ShowLastAction('Popup closed');
end;

procedure TForm1.TodayClick(Sender: TObject);
begin
  FCalendar.{$IFDEF WEBLIB}SelectedDate{$ELSE}Date{$ENDIF} := Date;
  ShowLastAction('Today chosen in the calendar');
end;

procedure TForm1.CloseClick(Sender: TObject);
begin
  Popup.IsOpen := False;
end;

{ the text of a check box is a label, which takes the text colour of the theme: a click on it is a click on the box }
procedure TForm1.CheckLabelClick(Sender: TObject);
var
  check: TCheckBox;
begin
  check := (Sender as TLabel).FocusControl as TCheckBox;
  check.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF} := not IsChecked(check);
end;

procedure TForm1.HintClick(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  if FHint.IsShowing then
    HideHint
  else
    ShowHint;
  {$ENDIF}
end;

{$IFNDEF WEBLIB}
{ a printer for the <img> tag of the hint }
procedure TForm1.CreateHintPicture;
var
  g: TTMSFNCGraphics;
  item: TTMSFNCBitmapItem;
begin
  g := TTMSFNCGraphics.CreateBitmapCanvas(24, 24);
  try
    g.BeginScene;
    g.Fill.Color := gcSteelblue;
    g.DrawRectangle(RectF(6, 2, 18, 8));
    g.DrawRectangle(RectF(2, 8, 22, 17));
    g.Fill.Color := gcWhite;
    g.DrawRectangle(RectF(6, 13, 18, 22));
    g.EndScene;
    item := FPictures.Items.Add;
    item.Name := 'print';
    item.Bitmap.Assign(g.Bitmap);
  finally
    g.Free;
  end;
end;

procedure TForm1.PrintClick(Sender: TObject);
begin
  ShowHint;
end;

{ under the Print button: the hint takes a place on the screen }
procedure TForm1.ShowHint;
var
  s: string;
  {$IFDEF FMX}
  at: TPointF;
  {$ELSE}
  at: TPoint;
  {$ENDIF}
begin
  HideHint;
  s := '<b>' + TextEdit.Text + '</b><br>Two sides, on the office printer';
  if IsChecked(PictureCheck) then
    s := '<img src="print"/> ' + s;
  {$IFDEF FMX}
  at := FPrintButton.LocalToScreen(PointF(0, FPrintButton.Height + 6));
  FHint.ShowHintAt(s, Round(at.X), Round(at.Y));
  {$ELSE}
  at := FPrintButton.ClientToScreen(Point(0, FPrintButton.Height + 6));
  FHint.ShowHintAt(s, at.X, at.Y);
  {$ENDIF}
  FHintButton.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := 'Hide the hint';
  ShowLastAction('Hint shown');
end;

procedure TForm1.HideHint;
begin
  if not Assigned(FHint) or not FHint.IsShowing then
    Exit;
  FHint.HideHint;
  FHintButton.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := 'Show the hint';
  ShowLastAction('Hint hidden');
end;
{$ENDIF}

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([PopupCaption, PlaceComboLabel, WidthEditLabel, HeightEditLabel, StayLabel, HintCaption, TextEditLabel,
    PictureLabel, ShadowLabel, PopupHeading, HintHeading]);
  ColorTexts([PopupNote, HintNote], True);
  ColorCards([SubjectCard]);
end;

end.
