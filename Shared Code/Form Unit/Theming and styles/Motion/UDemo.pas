unit UDemo;

{ TMS FNC Core - Motion

  TTMSFNCMotion is the animation engine of the themes: Timing gives the duration and the curve of a motion scheme (eased
  or one of the springs) for what moves, Animate runs it on any component, and Progress gives the curve itself. A person
  who asks the system for no movement gets none: that is RespectReducedMotion. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Types, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls,
  Vcl.ExtCtrls, VCL.TMSFNCThemeStyles, VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCTheme, VCL.TMSFNCLooks,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Graphics, FMX.StdCtrls, FMX.Edit, FMX.Objects, FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCTheme, FMX.TMSFNCLooks,
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, Types, Math, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, WEBLib.Graphics,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCTheme,
  WEBLib.TMSFNCLooks,
  {$ENDIF}
  UDemoFrame;

const
  WayCount = 4;

type
  TForm1 = class(TDemoFrameForm)
    MovementCaption: TDemoLabel;
    WayComboLabel: TDemoLabel;
    WayCombo: TDemoComboBox;
    RoleComboLabel: TDemoLabel;
    RoleCombo: TDemoComboBox;
    ChangeComboLabel: TDemoLabel;
    ChangeCombo: TDemoComboBox;
    SpeedEditLabel: TDemoLabel;
    SpeedEdit: TEdit;
    PlayRow: TDemoBox;
    QuietCaption: TDemoLabel;
    FollowRow: TDemoBox;
    FollowCheck: TCheckBox;
    FollowLabel: TDemoLabel;
    OffRow: TDemoBox;
    OffCheck: TCheckBox;
    OffLabel: TDemoLabel;
    CurveCard: TDemoCard;
    CurvePaint: TPaintBox;
    TrackCard: TDemoCard;
    TrackPaint: TPaintBox;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
    procedure PlayClick(Sender: TObject);
    {$IFDEF FMX}
    procedure CurvePaintPaint(Sender: TObject; Canvas: TCanvas);
    procedure TrackPaintPaint(Sender: TObject; Canvas: TCanvas);
    {$ELSE}
    procedure CurvePaintPaint(Sender: TObject);
    procedure TrackPaintPaint(Sender: TObject);
    {$ENDIF}
  private
    FPositions: array[0..WayCount - 1] of Single;
    FTitle: string;
    FRunning: Integer;
    function Timing(AWay: Integer): TTMSFNCMotionSpec;
    procedure ShowStart;
    procedure StepBox(Sender: TObject; AID: Integer; AValue: Single);
    procedure BoxDone(Sender: TObject; AID: Integer);
    procedure DrawCurves(AGraphics: TTMSFNCGraphics; AWidth, AHeight: Single);
    procedure DrawTracks(AGraphics: TTMSFNCGraphics; AWidth, AHeight: Single);
    function PixelScale: Single;
    function Box(ALeft, ATop, ARight, ABottom: Single): TRectF;
    function WayColor(AWay: Integer): TTMSFNCGraphicsColor;
    function ThemeColor(AToken: TTMSFNCThemeToken; ADefault: TTMSFNCGraphicsColor): TTMSFNCGraphicsColor;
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
  Ways: array[0..WayCount - 1] of TTMSFNCMotionScheme = (mosEased, mosSpringStandard, mosSpringExpressive,
    mosSpringSnappy);
  WayNames: array[0..WayCount - 1] of string = ('Eased', 'Standard spring', 'Expressive spring', 'Snappy spring');
  { the items of RoleCombo }
  Roles: array[0..3] of TTMSFNCMotionRole = (morEnter, morExit, morExpand, morMove);
  { the time on the chart, and the moment the start position of the boxes shows }
  ChartTime = 600;
  LookTime = 120;
  TopValue = 120;
  { ChangeCombo: the boxes move, or change their color in place }
  ChangePlace = 0;

resourcestring
  sAfter = 'After %d ms';
  sPlaying = 'Playing';
  sArrived = 'Arrived';

procedure TForm1.FormCreate(Sender: TObject);
var
  play: TDemoButton;
begin
  play := TDemoButton.Create(Self);
  play.Parent := PlayRow;
  play.Align := {$IFDEF FMX}TAlignLayout.Client{$ELSE}alClient{$ENDIF};
  play.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := 'Play';
  play.OnClick := PlayClick;
  SettingChange(nil);
end;

function TForm1.Timing(AWay: Integer): TTMSFNCMotionSpec;
var
  kind: TTMSFNCMotionKind;
  speed: Double;
begin
  if {$IFDEF FMX}OffCheck.IsChecked{$ELSE}OffCheck.Checked{$ENDIF} then
    Exit(TTMSFNCMotion.Instant);
  kind := mokSpatial;
  if ChangeCombo.ItemIndex <> ChangePlace then
    kind := mokEffect;
  speed := StrToFloatDef(SpeedEdit.Text, 1{$IFNDEF WEBLIB}, TFormatSettings.Invariant{$ENDIF});
  Result := TTMSFNCMotion.Timing(Ways[AWay], Roles[RoleCombo.ItemIndex], kind, TTMSFNCMotion.Instant,
    Max(0.1, speed));
end;

{ the boxes where they are a moment after the start }
procedure TForm1.ShowStart;
var
  I: Integer;
begin
  for I := 0 to WayCount - 1 do
  begin
    TTMSFNCMotion.Cancel(Self, I);
    FPositions[I] := TTMSFNCMotion.Progress(Timing(I), LookTime);
  end;
  FRunning := 0;
  FTitle := Format(sAfter, [LookTime]);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if csLoading in ComponentState then
    Exit;
  TTMSFNCMotion.RespectReducedMotion := {$IFDEF FMX}FollowCheck.IsChecked{$ELSE}FollowCheck.Checked{$ENDIF};
  ShowStart;
  CurvePaint.{$IFDEF FMX}Repaint{$ELSE}Invalidate{$ENDIF};
  TrackPaint.{$IFDEF FMX}Repaint{$ELSE}Invalidate{$ENDIF};
end;

procedure TForm1.PlayClick(Sender: TObject);
var
  I, first, last: Integer;
begin
  first := 0;
  last := WayCount - 1;
  if WayCombo.ItemIndex > 0 then
  begin
    first := WayCombo.ItemIndex - 1;
    last := first;
  end;
  ShowStart;
  FTitle := sPlaying;
  FRunning := last - first + 1;
  for I := first to last do
    TTMSFNCMotion.Animate(Self, I, Timing(I), 0, 1, {$IFDEF WEBLIB}@{$ENDIF}StepBox, {$IFDEF WEBLIB}@{$ENDIF}BoxDone);
  ShowLastAction('Played in ' + Counted(last - first + 1, 'way'));
end;

procedure TForm1.StepBox(Sender: TObject; AID: Integer; AValue: Single);
begin
  FPositions[AID] := AValue;
  TrackPaint.{$IFDEF FMX}Repaint{$ELSE}Invalidate{$ENDIF};
end;

procedure TForm1.BoxDone(Sender: TObject; AID: Integer);
begin
  Dec(FRunning);
  if FRunning = 0 then
    FTitle := sArrived;
  TrackPaint.{$IFDEF FMX}Repaint{$ELSE}Invalidate{$ENDIF};
end;

{ the text of a check box is a label, which takes the text colour of the theme: a click on it is a click on the box }
procedure TForm1.CheckLabelClick(Sender: TObject);
var
  check: TCheckBox;
begin
  check := (Sender as TLabel).FocusControl as TCheckBox;
  check.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF} := not check.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF};
end;

function TForm1.ThemeColor(AToken: TTMSFNCThemeToken; ADefault: TTMSFNCGraphicsColor): TTMSFNCGraphicsColor;
var
  t: TTMSFNCResolvedTheme;
begin
  Result := ADefault;
  t := ThemeOf(Self);
  if Assigned(t) then
    Result := t[AToken];
end;

function TForm1.WayColor(AWay: Integer): TTMSFNCGraphicsColor;
const
  Colors: array[1..WayCount - 1] of TTMSFNCGraphicsColor = (gcDarkorange, gcSeagreen, gcCrimson);
begin
  if AWay = 0 then
    Result := ThemeColor(ttAccent, gcSteelblue)
  else
    Result := Colors[AWay];
end;

{ the pictures are drawn in the units of the form designer; a VCL paint box counts in pixels of the screen }
function TForm1.PixelScale: Single;
begin
  Result := {$IFDEF VCL}CurrentPPI / 96{$ELSE}1{$ENDIF};
end;

function TForm1.Box(ALeft, ATop, ARight, ABottom: Single): TRectF;
var
  k: Single;
begin
  k := PixelScale;
  Result := RectF(ALeft * k, ATop * k, ARight * k, ABottom * k);
end;

{ the four curves from 0 to ChartTime milliseconds with a mark at LookTime }
procedure TForm1.DrawCurves(AGraphics: TTMSFNCGraphics; AWidth, AHeight: Single);
const
  Left = 52;
  Top = 40;
  Right = 34;
  Bottom = 28;
  Step = 10;
var
  I, t, v: Integer;
  plot: TRectF;
  spec: TTMSFNCMotionSpec;
  prior, next: TPointF;

  function Position(ATime, AValue: Single): TPointF;
  begin
    Result := PointF(plot.Left + (plot.Right - plot.Left) * ATime / ChartTime,
      plot.Bottom - (plot.Bottom - plot.Top) * AValue / TopValue);
  end;

  procedure Line(const AFrom, ATo: TPointF);
  begin
    AGraphics.DrawLine(PointF(AFrom.X * PixelScale, AFrom.Y * PixelScale),
      PointF(ATo.X * PixelScale, ATo.Y * PixelScale));
  end;

  procedure AxisText(ARect: TRectF; const AText: string; AHorizontal: TTMSFNCGraphicsTextAlign);
  begin
    AGraphics.DrawText(ARect, AText, False, AHorizontal, gtaCenter);
  end;

begin
  plot := RectF(Left, Top, AWidth - Right, AHeight - Bottom);
  AGraphics.Font.Color := ThemeColor(ttText, gcBlack);
  DemoPixelFont(AGraphics.Font, 13, CurvePaint);
  AxisText(Box(12, 6, 300, 26), 'The way to the new place', gtaLeading);
  for I := 0 to WayCount - 1 do
  begin
    AGraphics.Fill.Color := WayColor(I);
    AGraphics.Stroke.Kind := gskNone;
    AGraphics.DrawRectangle(Box(280 + I * 130, 12, 290 + I * 130, 22));
    AxisText(Box(294 + I * 130, 6, 404 + I * 130, 26), WayNames[I], gtaLeading);
  end;

  AGraphics.Font.Color := ThemeColor(ttTextSecondary, gcGray);
  DemoPixelFont(AGraphics.Font, 11, CurvePaint);
  AGraphics.Stroke.Kind := gskSolid;
  AGraphics.Stroke.Color := ThemeColor(ttDivider, gcLightgray);
  AGraphics.Stroke.Width := PixelScale;
  for v := 0 to 6 do
  begin
    Line(Position(0, v * 20), Position(ChartTime, v * 20));
    AxisText(Box(4, Position(0, v * 20).Y - 8, Left - 6, Position(0, v * 20).Y + 8), IntToStr(v * 20) + ' %',
      gtaTrailing);
  end;
  for t := 0 to ChartTime div 100 do
    AxisText(Box(Position(t * 100, 0).X - 30, plot.Bottom + 4, Position(t * 100, 0).X + 30, plot.Bottom + 22),
      IntToStr(t * 100) + ' ms', gtaCenter);

  AGraphics.Stroke.Color := ThemeColor(ttText, gcBlack);
  Line(Position(LookTime, 0), Position(LookTime, TopValue));

  AGraphics.Stroke.Width := 2 * PixelScale;
  for I := 0 to WayCount - 1 do
  begin
    spec := Timing(I);
    AGraphics.Stroke.Color := WayColor(I);
    prior := Position(0, 100 * TTMSFNCMotion.Progress(spec, 0));
    for t := 1 to ChartTime div Step do
    begin
      next := Position(t * Step, 100 * TTMSFNCMotion.Progress(spec, t * Step));
      Line(prior, next);
      prior := next;
    end;
  end;
end;

{ a track per way: the box at its place, or for a color change in the middle of the two colors }
procedure TForm1.DrawTracks(AGraphics: TTMSFNCGraphics; AWidth, AHeight: Single);
const
  NameWidth = 150;
  PercentWidth = 70;
  BoxSize = 20;
  { room past the end of a track for a spring that shoots over its place }
  Overshoot = 60;
  RowHeight = 25;
  Top = 36;
var
  I: Integer;
  y, x, lane: Single;
  value: Single;
begin
  AGraphics.Font.Color := ThemeColor(ttText, gcBlack);
  DemoPixelFont(AGraphics.Font, 13, TrackPaint);
  AGraphics.DrawText(Box(12, 6, AWidth - 12, 28), FTitle, False, gtaLeading, gtaCenter);
  lane := AWidth - NameWidth - PercentWidth - Overshoot;
  for I := 0 to WayCount - 1 do
  begin
    y := Top + I * RowHeight;
    value := FPositions[I];
    AGraphics.Font.Color := ThemeColor(ttText, gcBlack);
    AGraphics.DrawText(Box(12, y, NameWidth, y + RowHeight), WayNames[I], False, gtaLeading, gtaCenter);
    AGraphics.Stroke.Kind := gskNone;
    AGraphics.Fill.Color := ThemeColor(ttDivider, gcLightgray);
    AGraphics.DrawRectangle(Box(NameWidth, y + RowHeight / 2 - 2, NameWidth + lane, y + RowHeight / 2 + 2));
    x := NameWidth;
    if ChangeCombo.ItemIndex = ChangePlace then
    begin
      x := NameWidth + (lane - BoxSize) * value;
      AGraphics.Fill.Color := WayColor(I);
    end
    else
      AGraphics.Fill.Color := TTMSFNCGraphics.MixColor(WayColor(I), ThemeColor(ttDivider, gcLightgray), 100 * value);
    AGraphics.DrawRectangle(Box(x, y + (RowHeight - BoxSize) / 2, x + BoxSize, y + (RowHeight + BoxSize) / 2));
    AGraphics.Font.Color := ThemeColor(ttTextSecondary, gcGray);
    AGraphics.DrawText(Box(AWidth - PercentWidth, y, AWidth - 12, y + RowHeight), Format('%.0f %%', [100 * value]),
      False, gtaTrailing, gtaCenter);
  end;
end;

{$IFDEF FMX}
procedure TForm1.CurvePaintPaint(Sender: TObject; Canvas: TCanvas);
{$ELSE}
procedure TForm1.CurvePaintPaint(Sender: TObject);
{$ENDIF}
var
  g: TTMSFNCGraphics;
begin
  g := TTMSFNCGraphics.Create({$IFDEF FMX}Canvas{$ELSE}CurvePaint.Canvas{$ENDIF});
  try
    { on FMX the canvas is in its scene already, and BeginScene would clear the whole form }
    {$IFDEF FMX}
    DrawCurves(g, CurvePaint.Width / PixelScale, CurvePaint.Height / PixelScale);
    {$ELSE}
    g.BeginScene;
    try
      DrawCurves(g, CurvePaint.Width / PixelScale, CurvePaint.Height / PixelScale);
    finally
      g.EndScene;
    end;
    {$ENDIF}
  finally
    g.Free;
  end;
end;

{$IFDEF FMX}
procedure TForm1.TrackPaintPaint(Sender: TObject; Canvas: TCanvas);
{$ELSE}
procedure TForm1.TrackPaintPaint(Sender: TObject);
{$ENDIF}
var
  g: TTMSFNCGraphics;
begin
  g := TTMSFNCGraphics.Create({$IFDEF FMX}Canvas{$ELSE}TrackPaint.Canvas{$ENDIF});
  try
    { on FMX the canvas is in its scene already, and BeginScene would clear the whole form }
    {$IFDEF FMX}
    DrawTracks(g, TrackPaint.Width / PixelScale, TrackPaint.Height / PixelScale);
    {$ELSE}
    g.BeginScene;
    try
      DrawTracks(g, TrackPaint.Width / PixelScale, TrackPaint.Height / PixelScale);
    finally
      g.EndScene;
    end;
    {$ENDIF}
  finally
    g.Free;
  end;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([MovementCaption, WayComboLabel, RoleComboLabel, ChangeComboLabel, SpeedEditLabel, QuietCaption,
    FollowLabel, OffLabel]);
  ColorCards([CurveCard, TrackCard]);
  CurvePaint.{$IFDEF FMX}Repaint{$ELSE}Invalidate{$ENDIF};
  TrackPaint.{$IFDEF FMX}Repaint{$ELSE}Invalidate{$ENDIF};
end;

end.
