unit UDemoFrame;

{ TMS FNC Core demos - the frame every demo inherits

  A demo form inherits TDemoFrameForm (File > New > Inheritable Items, or "inherited Form1: TForm1" in its form
  file) and sets in the designer: the Caption ("TMS FNC Core - <name>"), the texts of DemoCrumb ("Core / <family>"),
  DemoTitle and DemoDescription, its settings in SettingsPanel, its subject in DemoContent and in CodeText the two or
  three lines of code that matter, as they stand in a unit (lines apart with #13#10, at most 100 characters each): they
  show in the card "The code" (CodeCard) under the subject; without them there is no card. Code calls ShowLastAction for
  the line at the bottom of the settings. The frame gives the rest: the theme family and the
  Light / Dark / Auto mode, "About this demo" with the README of the demo and its family, and the text colors of
  the theme. Core has no FNC label, button or combo box: the frame is made of native controls, the same parts and
  sizes as the UI Pack frame. VCL and WEB share the form file (the WEB classes TPanel, TLabel, TButton and TComboBox
  have the VCL names): it holds only properties both publish, and DoShow sets the rest (bevels, borders). On WEB
  the README is read from next to the page. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCTheme;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCTheme;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, WEBLib.REST,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCTheme;
  {$ENDIF}

type
  {$IFDEF FMX}
  TDemoFrameBase = TForm;
  TDemoBox = TLayout;
  TDemoCard = TRectangle;
  TDemoLabel = TLabel;
  TDemoButton = TButton;
  TDemoComboBox = TComboBox;
  {$ENDIF}
  {$IFNDEF FMX}
  {$IFDEF WEBLIB}
  TDemoFrameBase = TWebForm;
  {$ELSE}
  TDemoFrameBase = TForm;
  {$ENDIF}
  TDemoBox = TPanel;
  TDemoCard = TPanel;
  TDemoLabel = TLabel;
  TDemoButton = TButton;
  TDemoComboBox = TComboBox;
  {$ENDIF}

  TDemoFrameForm = class(TDemoFrameBase)
    ThemeManager: TTMSFNCThemeManager;
    DemoHeader: TDemoBox;
    ThemeModeCombo: TDemoComboBox;
    ThemeFamilyCombo: TDemoComboBox;
    AboutButton: TDemoButton;
    DemoTexts: TDemoBox;
    DemoCrumb: TDemoLabel;
    DemoTitle: TDemoLabel;
    DemoDescription: TDemoLabel;
    SettingsPanel: TDemoCard;
    LastActionPanel: TDemoBox;
    LastActionLine: TDemoCard;
    LastActionCaption: TDemoLabel;
    LastActionText: TDemoLabel;
    DemoContent: TDemoBox;
    CodeCard: TDemoCard;
    CodeCaption: TDemoLabel;
    CodeBox: TDemoCard;
    CodeText: TDemoLabel;
    AboutPane: TDemoCard;
    AboutHeader: TDemoBox;
    AboutCloseButton: TDemoButton;
    AboutTitle: TDemoLabel;
    AboutReadmeButton: TDemoButton;
    AboutText: TDemoLabel;
    procedure AboutButtonClick(Sender: TObject);
    procedure AboutCloseButtonClick(Sender: TObject);
    procedure AboutReadmeButtonClick(Sender: TObject);
    procedure DemoCrumbClick(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
    procedure ThemeFamilyComboChange(Sender: TObject);
    procedure ThemeModeComboChange(Sender: TObject);
  private
    FListening: Boolean;
    FReadmeLoaded: Boolean;
    FSyncing: Boolean;
    procedure LoadReadme;
    procedure ReadmeLoaded(const AText: string);
    function ReadmeText(const AText: string): string;
    procedure ShowAbout(AShow: Boolean);
    procedure ShowCode;
    procedure ShowThemeChoice;
    {$IFDEF FMX}
    procedure ShowThemeFamilyWindow;
    {$ENDIF}
    {$IFNDEF FMX}
    procedure SetPanelLook;
    {$ENDIF}
    {$IFDEF WEBLIB}
    procedure ColorNativeControls(AColor: TTMSFNCGraphicsColor);
    procedure ReadmeResponse(Sender: TObject; AResponse: string);
    {$ENDIF}
  protected
    procedure DoShow; override;
    { the theme in effect changed: the frame colors its own texts and cards; a demo that has texts or cards of its
      own overrides it and colors them with ColorTexts and ColorCards after inherited }
    procedure ThemeChanged(Sender: TObject); virtual;
    { the text color of the theme in effect, or its secondary text color }
    procedure ColorTexts(const ALabels: array of TDemoLabel; ASecondary: Boolean = False);
    { the surface and border colors of the theme in effect }
    procedure ColorCards(const ACards: array of TDemoCard);
    { a color of the theme in effect for what a demo paints itself, ADefault without a theme }
    function ThemeColor(AToken: TTMSFNCThemeToken; ADefault: TTMSFNCGraphicsColor): TTMSFNCGraphicsColor;
  public
    destructor Destroy; override;
    { the line at the bottom of the settings: what the user did last }
    procedure ShowLastAction(const AText: string);
  end;

{ helpers for a control a demo paints itself }

{ the resolved theme in effect for a control: its form scope theme, else the application theme (nil without one) }
function ThemeOf(AControl: TComponent): TTMSFNCResolvedTheme;

{ a font of ASize pixels at 96 DPI for a text a demo draws itself, the same size in every framework: FMX sizes are
  pixels and scale with the form; a VCL or WEB font size is in points (a third larger) and a VCL font does not follow
  a form on another DPI, so there the height is set in pixels of the form that owns AControl }
procedure DemoPixelFont(AFont: TTMSFNCGraphicsFont; ASize: Single; AControl: TControl);

{ the state of a check box, which FMX names IsChecked }
function IsChecked(ACheck: TCheckBox): Boolean;

{ a number with its noun, '1 page' or '3 pages', for a noun whose plural ends on s }
function Counted(ACount: Integer; const ANoun: string): string;

implementation

uses
  {$IFDEF WEBLIB}
  WEBLib.TMSFNCLooks;
  {$ELSE}
  System.IOUtils, {$IFDEF FMX}FMX.TMSFNCUtils, FMX.TMSFNCLooks{$ELSE}VCL.TMSFNCUtils, VCL.TMSFNCLooks{$ENDIF};
  {$ENDIF}

{$IFDEF FMX}
{$R *.fmx}
{$ENDIF}
{$IFNDEF FMX}
{$R *.dfm}
{$ENDIF}

const
  ThemeFamilies: array[0..3] of string = ('Glass', 'Fluent', 'Microsoft 365', 'Material 3');
  {$IFDEF FMX}
  { the index of Glass in ThemeFamilies }
  GlassFamily = 0;
  {$ENDIF}
  { the items of ThemeModeCombo }
  ModeLight = 0;
  ModeDark = 1;
  ModeAuto = 2;
  ReadmeFile = 'README.md';
  {$IFNDEF WEBLIB}
  { the folder of the root README: the one that holds the Shared Code folder }
  RepositoryMarker = 'Shared Code';
  {$ENDIF}
  SiblingSeparator = ', ';

resourcestring
  sNoReadme = 'The README of this demo is not next to it.';
  sFamily = '%s family';
  sThisDemo = '%s (this demo)';

function StartsWith(const AText, APrefix: string): Boolean;
begin
  Result := Copy(AText, 1, Length(APrefix)) = APrefix;
end;

{ a line of the README without its Markdown marks }
function PlainLine(const AText: string): string;
begin
  Result := StringReplace(StringReplace(AText, '`', '', [rfReplaceAll]), '**', '', [rfReplaceAll]);
end;

{$IFNDEF WEBLIB}
{ the folder, from the folder of the executable up, that holds AName }
function FolderWith(const AName: string): string;
var
  dir, up: string;
begin
  dir := ExcludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0)));
  while dir <> '' do
  begin
    if FileExists(TPath.Combine(dir, AName)) or DirectoryExists(TPath.Combine(dir, AName)) then
      Exit(dir);
    up := ExcludeTrailingPathDelimiter(ExtractFilePath(dir));
    if up = dir then
      Break;
    dir := up;
  end;
  Result := '';
end;

{ opens the README of the folder, from the folder of the executable up, that holds AMarker }
procedure OpenReadmeIn(const AMarker: string);
var
  dir: string;
begin
  dir := FolderWith(AMarker);
  if dir <> '' then
    TTMSFNCUtils.OpenFile(TPath.Combine(dir, ReadmeFile));
end;
{$ENDIF}

procedure SetTextColor(ALabel: TDemoLabel; AColor: TTMSFNCGraphicsColor);
begin
  {$IFDEF FMX}
  ALabel.TextSettings.FontColor := AColor;
  {$ELSE}
  { a VCL project with a style keeps the color of the theme }
  {$IFDEF VCL}
  ALabel.StyleElements := ALabel.StyleElements - [seFont];
  {$ENDIF}
  ALabel.Font.Color := AColor;
  {$ENDIF}
end;

procedure SetCardColor(ACard: TDemoCard; AFill, ABorder: TTMSFNCGraphicsColor);
begin
  {$IFDEF FMX}
  ACard.Fill.Color := AFill;
  ACard.Stroke.Color := ABorder;
  {$ELSE}
  ACard.Color := AFill;
  {$ENDIF}
end;

function CurrentThemeFamily: Integer;
var
  I: Integer;
  family: string;
begin
  Result := -1;
  family := TTMSFNCTheme.ThemeFamily(TTMSFNCTheme.Current);
  for I := Low(ThemeFamilies) to High(ThemeFamilies) do
    if SameText(family, ThemeFamilies[I]) then
      Exit(I);
end;

function CurrentIsDark: Boolean;
var
  d: TTMSFNCThemeDefinition;
begin
  d := TTMSFNCTheme.FindTheme(TTMSFNCTheme.Current);
  Result := Assigned(d) and (d.Mode = tmDark);
end;

function ThemeOf(AControl: TComponent): TTMSFNCResolvedTheme;
var
  n: string;
begin
  n := TTMSFNCTheme.EffectiveThemeName(AControl);
  if n = '' then
    n := TTMSFNCTheme.Current;
  if n <> '' then
    Result := TTMSFNCTheme.Resolve(n)
  else
    Result := nil;
end;

function IsChecked(ACheck: TCheckBox): Boolean;
begin
  Result := ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF};
end;

function Counted(ACount: Integer; const ANoun: string): string;
begin
  Result := Format('%d %s', [ACount, ANoun]);
  if ACount <> 1 then
    Result := Result + 's';
end;

procedure DemoPixelFont(AFont: TTMSFNCGraphicsFont; ASize: Single; AControl: TControl);
{$IFDEF VCL}
var
  ppi: Integer;
{$ENDIF}
begin
  {$IFDEF FMX}
  AFont.Size := ASize;
  {$ENDIF}
  {$IFDEF VCL}
  if Assigned(AControl) and (AControl.Owner is TCustomForm) then
    ppi := TCustomForm(AControl.Owner).CurrentPPI
  else if Assigned(AControl) then
    ppi := AControl.CurrentPPI
  else
    ppi := 96;
  AFont.Height := -Round(ASize * ppi / 96);
  {$ENDIF}
  {$IFDEF WEBLIB}
  AFont.Height := -Round(ASize);
  {$ENDIF}
end;

{ TDemoFrameForm }

destructor TDemoFrameForm.Destroy;
begin
  if FListening then
    TTMSFNCTheme.RemoveChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
  inherited;
end;

procedure TDemoFrameForm.DoShow;
begin
  inherited;
  if not FListening then
  begin
    {$IFNDEF FMX}
    SetPanelLook;
    {$ENDIF}
    ShowCode;
    TTMSFNCTheme.AddChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
    FListening := True;
  end;
  ThemeChanged(nil);
end;

{$IFNDEF FMX}
{ the look of the panels that only one of VCL and WEB publishes, so the form file they share leaves it out: no
  bevel or border, and the color of the parent until ThemeChanged gives the cards theirs }
procedure TDemoFrameForm.SetPanelLook;
var
  I: Integer;
  p: TPanel;
begin
  for I := 0 to ComponentCount - 1 do
    if Components[I] is TPanel then
    begin
      p := TPanel(Components[I]);
      {$IFDEF WEBLIB}
      p.BorderStyle := bsNone;
      p.Color := clNone;
      {$ELSE}
      p.StyleElements := [];
      p.BevelOuter := bvNone;
      p.ParentBackground := False;
      p.ParentColor := True;
      {$ENDIF}
    end;
  {$IFDEF WEBLIB}
  { a page opens no file: the README is in the About pane, and the crumb is a text }
  AboutReadmeButton.Visible := False;
  DemoCrumb.Cursor := crDefault;
  DemoCrumb.Hint := '';
  { the anchors of a page move the pane by the whole size of the page: ShowAbout places it }
  AboutPane.Anchors := [];
  {$ENDIF}
end;
{$ENDIF}

{$IFDEF WEBLIB}
{ a page paints a combo box and a button in the color of the browser: the text color of the theme keeps their text
  readable on a dark surface }
procedure TDemoFrameForm.ColorNativeControls(AColor: TTMSFNCGraphicsColor);
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
    if Components[I] is TDemoComboBox then
      TDemoComboBox(Components[I]).Font.Color := AColor
    else if Components[I] is TDemoButton then
      TDemoButton(Components[I]).Font.Color := AColor;
end;
{$ENDIF}

procedure TDemoFrameForm.ShowLastAction(const AText: string);
begin
  {$IFDEF FMX}
  { the text can hold a typed '&', which a label takes as an accelerator }
  LastActionText.PrefixStyle := TPrefixStyle.NoPrefix;
  LastActionText.Text := AText;
  {$ELSE}
  LastActionText.Caption := AText;
  {$ENDIF}
end;

{ the card "The code" with the lines of CodeText, under everything else in DemoContent }
procedure TDemoFrameForm.ShowCode;
begin
  if CodeText.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} = '' then
    Exit;
  {$IFDEF FMX}
  CodeText.TextSettings.Font.Family := TTMSFNCThemeDefaults.CodeFontFamily;
  CodeCard.Position.Y := DemoContent.Height;
  {$ELSE}
  {$IFDEF WEBLIB}
  { a page shows a run of spaces as one: the indent of a line keeps its width }
  CodeText.Caption := StringReplace(CodeText.Caption, ' ', #160, [rfReplaceAll]);
  {$ENDIF}
  CodeText.Font.Name := TTMSFNCThemeDefaults.CodeFontFamily;
  CodeCard.Top := DemoContent.Height;
  {$ENDIF}
  CodeCard.Visible := True;
end;

{ the theme in effect: the text colors of the native labels, the cards and the theme choice }
procedure TDemoFrameForm.ThemeChanged(Sender: TObject);
var
  t: TTMSFNCResolvedTheme;
  txt, sec: TTMSFNCGraphicsColor;
begin
  t := TTMSFNCTheme.Resolve(TTMSFNCTheme.Current);
  if Assigned(t) then
  begin
    txt := t[ttText];
    sec := t[ttTextSecondary];
    SetTextColor(DemoTitle, txt);
    SetTextColor(LastActionCaption, txt);
    SetTextColor(AboutTitle, txt);
    SetTextColor(AboutText, txt);
    SetTextColor(CodeCaption, txt);
    SetTextColor(CodeText, txt);
    SetTextColor(DemoCrumb, sec);
    SetTextColor(DemoDescription, sec);
    SetTextColor(LastActionText, sec);
    SetCardColor(SettingsPanel, t[ttSurface], t[ttBorder]);
    SetCardColor(AboutPane, t[ttSurface], t[ttBorder]);
    SetCardColor(CodeCard, t[ttSurface], t[ttBorder]);
    SetCardColor(CodeBox, t[ttSurfaceAlt], t[ttDivider]);
    SetCardColor(LastActionLine, t[ttDivider], t[ttDivider]);
    {$IFDEF WEBLIB}
    ColorNativeControls(txt);
    {$ENDIF}
  end;
  ShowThemeChoice;
  {$IFDEF FMX}
  ShowThemeFamilyWindow;
  {$ENDIF}
end;

{$IFDEF FMX}
{ the Glass family shows its glass in the window too (the backdrop of the theme, wbdAuto); the other families keep the
  window as it is. FMX only: the standard VCL controls of these demos lose their text on a glass client }
procedure TDemoFrameForm.ShowThemeFamilyWindow;
begin
  if CurrentThemeFamily = GlassFamily then
    ThemeManager.WindowBackdrop := wbdAuto
  else
    ThemeManager.WindowBackdrop := wbdNone;
end;
{$ENDIF}

procedure TDemoFrameForm.ColorTexts(const ALabels: array of TDemoLabel; ASecondary: Boolean);
var
  t: TTMSFNCResolvedTheme;
  c: TTMSFNCGraphicsColor;
  I: Integer;
begin
  t := TTMSFNCTheme.Resolve(TTMSFNCTheme.Current);
  if not Assigned(t) then
    Exit;
  if ASecondary then
    c := t[ttTextSecondary]
  else
    c := t[ttText];
  for I := Low(ALabels) to High(ALabels) do
    SetTextColor(ALabels[I], c);
end;

function TDemoFrameForm.ThemeColor(AToken: TTMSFNCThemeToken; ADefault: TTMSFNCGraphicsColor): TTMSFNCGraphicsColor;
var
  t: TTMSFNCResolvedTheme;
begin
  Result := ADefault;
  t := ThemeOf(Self);
  if Assigned(t) then
    Result := t[AToken];
end;

procedure TDemoFrameForm.ColorCards(const ACards: array of TDemoCard);
var
  t: TTMSFNCResolvedTheme;
  I: Integer;
begin
  t := TTMSFNCTheme.Resolve(TTMSFNCTheme.Current);
  if not Assigned(t) then
    Exit;
  for I := Low(ACards) to High(ACards) do
    SetCardColor(ACards[I], t[ttSurface], t[ttBorder]);
end;

procedure TDemoFrameForm.ShowThemeChoice;
begin
  FSyncing := True;
  try
    ThemeFamilyCombo.ItemIndex := CurrentThemeFamily;
    if ThemeManager.FollowSystem then
      ThemeModeCombo.ItemIndex := ModeAuto
    else if CurrentIsDark then
      ThemeModeCombo.ItemIndex := ModeDark
    else
      ThemeModeCombo.ItemIndex := ModeLight;
  finally
    FSyncing := False;
  end;
end;

{ the family in the mode in effect; with Auto the system keeps choosing the mode }
procedure TDemoFrameForm.ThemeFamilyComboChange(Sender: TObject);
begin
  if FSyncing or (ThemeFamilyCombo.ItemIndex < 0) then
    Exit;
  ThemeManager.Theme := TTMSFNCTheme.ThemeForMode(ThemeFamilies[ThemeFamilyCombo.ItemIndex] + ' Light', CurrentIsDark);
end;

{ the behavior of the Light / Dark / Auto selector of the UI Pack: Light and Dark are a fixed choice }
procedure TDemoFrameForm.ThemeModeComboChange(Sender: TObject);
begin
  if FSyncing or (ThemeModeCombo.ItemIndex < 0) then
    Exit;
  if ThemeModeCombo.ItemIndex = ModeAuto then
    ThemeManager.FollowSystem := True
  else
  begin
    ThemeManager.FollowSystem := False;
    ThemeManager.Theme := TTMSFNCTheme.ThemeForMode(TTMSFNCTheme.Current, ThemeModeCombo.ItemIndex = ModeDark);
  end;
end;

procedure TDemoFrameForm.AboutButtonClick(Sender: TObject);
begin
  ShowAbout(not AboutPane.Visible);
end;

procedure TDemoFrameForm.AboutCloseButtonClick(Sender: TObject);
begin
  ShowAbout(False);
end;

procedure TDemoFrameForm.ShowAbout(AShow: Boolean);
begin
  AboutPane.Visible := AShow;
  if AShow then
  begin
    {$IFDEF WEBLIB}
    AboutPane.SetBounds(DemoContent.Left + DemoContent.Width - AboutPane.Width, DemoContent.Top, AboutPane.Width,
      DemoContent.Height);
    {$ENDIF}
    AboutPane.BringToFront;
    LoadReadme;
  end;
end;

{ the crumb opens the index of the demos: the README at the root of the repository }
procedure TDemoFrameForm.DemoCrumbClick(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  OpenReadmeIn(RepositoryMarker);
  {$ENDIF}
end;

{ the text of a check box in a demo is a label, which takes the text color of the theme: a click on it is a click on
  the box, the FocusControl of the label }
procedure TDemoFrameForm.CheckLabelClick(Sender: TObject);
var
  check: TCheckBox;
begin
  check := (Sender as TLabel).FocusControl as TCheckBox;
  check.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF} := not IsChecked(check);
end;

procedure TDemoFrameForm.AboutReadmeButtonClick(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  OpenReadmeIn(ReadmeFile);
  {$ENDIF}
end;

procedure TDemoFrameForm.LoadReadme;
{$IFDEF WEBLIB}
var
  r: TWebHttpRequest;
{$ELSE}
var
  dir: string;
{$ENDIF}
begin
  if FReadmeLoaded then
    Exit;
  FReadmeLoaded := True;
  {$IFDEF WEBLIB}
  { the README is deployed next to the page }
  r := TWebHttpRequest.Create(Self);
  r.URL := ReadmeFile;
  r.OnResponse := ReadmeResponse;
  r.Execute;
  {$ELSE}
  dir := FolderWith(ReadmeFile);
  if dir <> '' then
    ReadmeLoaded(TFile.ReadAllText(TPath.Combine(dir, ReadmeFile), TEncoding.UTF8))
  else
    ReadmeLoaded('');
  {$ENDIF}
end;

{$IFDEF WEBLIB}
procedure TDemoFrameForm.ReadmeResponse(Sender: TObject; AResponse: string);
begin
  ReadmeLoaded(AResponse);
end;
{$ENDIF}

procedure TDemoFrameForm.ReadmeLoaded(const AText: string);
var
  s: string;
begin
  if Trim(AText) = '' then
    s := sNoReadme
  else
    s := ReadmeText(AText);
  {$IFDEF FMX}
  AboutText.Text := s;
  {$ELSE}
  AboutText.Caption := s;
  {$ENDIF}
end;

{ the README as plain text: without the title and the crumb (both in the header), the family on a few lines with
  this demo in its place }
function TDemoFrameForm.ReadmeText(const AText: string): string;
var
  lines: TStringList;
  I, p: Integer;
  line, name, title, res, gap: string;
  inFamily, shown, listed: Boolean;

  procedure Add(const AText: string);
  begin
    if res <> '' then
      res := res + gap;
    res := res + AText;
    gap := sLineBreak;
  end;

  procedure AddSibling(const AName: string);
  begin
    if listed then
      gap := SiblingSeparator;
    Add(AName);
    listed := True;
  end;

  procedure AddThis;
  begin
    AddSibling(Format(sThisDemo, [title]));
    shown := True;
  end;

  procedure EndFamily;
  begin
    if inFamily and not shown then
      AddThis;
    inFamily := False;
    listed := False;
  end;

  { a line with its markdown links as their text, so no link target shows (a path does not wrap) }
  function LinkedLine(const ALine: string): string;
  var
    rest, tail: string;
    s, m, e: Integer;
  begin
    Result := '';
    rest := ALine;
    s := Pos('[', rest);
    m := Pos('](', rest);
    while (s > 0) and (m > s) do
    begin
      tail := Copy(rest, m + 2, MaxInt);
      e := Pos(')', tail);
      if e = 0 then
        Break;
      Result := Result + PlainLine(Copy(rest, 1, s - 1)) + Copy(rest, s + 1, m - s - 1);
      rest := Copy(tail, e + 1, MaxInt);
      s := Pos('[', rest);
      m := Pos('](', rest);
    end;
    Result := Result + PlainLine(rest);
  end;

begin
  title := DemoTitle.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF};
  res := '';
  gap := '';
  inFamily := False;
  shown := False;
  listed := False;
  lines := TStringList.Create;
  try
    lines.Text := AText;
    for I := 0 to lines.Count - 1 do
    begin
      line := Trim(lines[I]);
      if StartsWith(line, '# ') or ((res = '') and StartsWith(line, '[')) then
        Continue;
      if line = '' then
      begin
        gap := sLineBreak + sLineBreak;
        Continue;
      end;
      { "- [Name](path)", or "- Name (other repository)" without a link }
      if inFamily and StartsWith(line, '- ') then
      begin
        p := Pos('](', line);
        if StartsWith(line, '- [') and (p > 0) then
          name := Copy(line, 4, p - 4)
        else
          name := PlainLine(Copy(line, 3, MaxInt));
        if not shown and (CompareText(name, title) > 0) then
          AddThis;
        AddSibling(name);
        Continue;
      end;
      EndFamily;
      if StartsWith(line, '## ') then
      begin
        line := Copy(line, 4, MaxInt);
        { "## Same family: <family>" }
        p := Pos(':', line);
        inFamily := p > 0;
        if inFamily then
          line := Format(sFamily, [Trim(Copy(line, p + 1, MaxInt))]);
        gap := sLineBreak + sLineBreak;
        Add(PlainLine(line));
        Continue;
      end;
      { a list item of another section ("Also see") is a line of its own }
      if StartsWith(line, '- ') then
        line := Copy(line, 3, MaxInt);
      Add(LinkedLine(line));
    end;
    EndFamily;
  finally
    lines.Free;
  end;
  Result := res;
end;

end.
