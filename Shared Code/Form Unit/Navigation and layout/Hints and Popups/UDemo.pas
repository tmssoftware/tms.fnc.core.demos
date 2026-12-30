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
    OpenButton: TDemoButton;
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
    HintButton: TDemoButton;
    SubjectCard: TDemoCard;
    DateBox: TDemoBox;
    DateButton: TDemoButton;
    PrintBox: TDemoBox;
    PrintButton: TDemoButton;
    PopupHeading: TDemoLabel;
    PopupNote: TDemoLabel;
    HintHeading: TDemoLabel;
    HintNote: TDemoLabel;
    CalendarPanel: TDemoBox;
    TodayBox: TDemoBox;
    TodayButton: TDemoButton;
    CloseBox: TDemoBox;
    CloseButton: TDemoButton;
    Popup: TTMSFNCPopup;
    procedure FormCreate(Sender: TObject);
    procedure OpenClick(Sender: TObject);
    procedure TodayClick(Sender: TObject);
    procedure CloseClick(Sender: TObject);
    procedure PopupOpened(Sender: TObject);
    procedure PopupClosed(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure PrintClick(Sender: TObject);
    procedure HintClick(Sender: TObject);
  private
    FCalendar: {$IFDEF FMX}TCalendar{$ENDIF}{$IFDEF VCL}TMonthCalendar{$ENDIF}{$IFDEF WEBLIB}TCalendar{$ENDIF};
    {$IFNDEF WEBLIB}
    FHint: TTMSFNCHint;
    FPictures: TTMSFNCBitmapContainer;
    procedure CreateHintPicture;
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

procedure TForm1.FormCreate(Sender: TObject);
begin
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
  Popup.PlacementControl := DateButton;
  Popup.ContentControl := CalendarPanel;

  {$IFNDEF WEBLIB}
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
  if (csLoading in ComponentState) or not Assigned(FCalendar) then
    Exit;
  Popup.Placement := Places[PlaceCombo.ItemIndex];
  Popup.StaysOpen := IsChecked(StayCheck);
  {$IFNDEF WEBLIB}
  FHint.Shadow := IsChecked(ShadowCheck);
  HideHint;
  {$ENDIF}
end;

procedure TForm1.OpenClick(Sender: TObject);
begin
  { the VCL popup takes its size in pixels of the screen the form is on now, the other frameworks in design units }
  Popup.DropDownWidth := {$IFDEF VCL}ScaleValue{$ENDIF}(StrToIntDef(WidthEdit.Text, 270));
  Popup.DropDownHeight := {$IFDEF VCL}ScaleValue{$ENDIF}(StrToIntDef(HeightEdit.Text, 268));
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

procedure TForm1.PrintClick(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  ShowHint;
  {$ENDIF}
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

{ under the Print button: the hint takes a place on the screen }
procedure TForm1.ShowHint;
var
  s: string;
  {$IFDEF FMX}
  at: TPointF;
  scale: Single;
  {$ELSE}
  at: TPoint;
  {$ENDIF}
begin
  HideHint;
  s := '<b>' + TextEdit.Text + '</b><br>Two sides, on the office printer';
  if IsChecked(PictureCheck) then
    s := '<img src="print"/> ' + s;
  {$IFDEF FMX}
  at := PrintButton.LocalToScreen(PointF(0, PrintButton.Height + 6));
  { the hint takes its place in pixels of the screen, FMX counts in design units }
  scale := TTMSFNCUtils.GetDPIScale(Self);
  FHint.ShowHintAt(s, Round(at.X * scale), Round(at.Y * scale));
  {$ELSE}
  at := PrintButton.ClientToScreen(Point(0, PrintButton.Height + 6));
  FHint.ShowHintAt(s, at.X, at.Y);
  {$ENDIF}
  HintButton.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := 'Hide the hint';
  ShowLastAction('Hint shown');
end;

procedure TForm1.HideHint;
begin
  if not Assigned(FHint) or not FHint.IsShowing then
    Exit;
  FHint.HideHint;
  HintButton.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := 'Show the hint';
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
