unit UDemoFrame;

{ TMS FNC Core demos - the frame every demo inherits

  A demo form inherits TDemoFrameForm (File > New > Inheritable Items, or "inherited Form1: TForm1" in its form
  file) and sets in the designer: the Caption ("TMS FNC Core - <name>"), the texts of DemoCrumb ("Core / <family>"),
  DemoTitle and DemoDescription, its settings in SettingsPanel and its subject in DemoContent. Code calls
  ShowLastAction for the line at the bottom of the settings. The frame gives the rest: the theme family and the
  Light / Dark / Auto mode, "About this demo" with the README of the demo and its family, and the text colours of
  the theme. Core has no FNC label, button or combo box: the frame is made of native controls, the same parts and
  sizes as the UI Pack frame. FMX and VCL: a WEB form file needs the TWeb* classes, which publish other properties
  than the VCL controls, so a WEB demo cannot share this form file. }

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

type
  {$IFDEF FMX}
  TDemoFrameBase = TForm;
  TDemoBox = TLayout;
  TDemoCard = TRectangle;
  TDemoLabel = TLabel;
  TDemoButton = TButton;
  TDemoComboBox = TComboBox;
  {$ENDIF}
  {$IFDEF VCL}
  TDemoFrameBase = TForm;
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
    procedure ShowThemeChoice;
    procedure ThemeChanged(Sender: TObject);
  protected
    procedure DoShow; override;
  public
    destructor Destroy; override;
    { the line at the bottom of the settings: what the user did last }
    procedure ShowLastAction(const AText: string);
  end;

implementation

uses
  System.IOUtils, {$IFDEF FMX}FMX.TMSFNCUtils{$ELSE}VCL.TMSFNCUtils{$ENDIF};

{$IFDEF FMX}
{$R *.fmx}
{$ENDIF}
{$IFDEF VCL}
{$R *.dfm}
{$ENDIF}

const
  ThemeFamilies: array[0..3] of string = ('Glass', 'Fluent', 'Microsoft 365', 'Material 3');
  { the items of ThemeModeCombo }
  ModeLight = 0;
  ModeDark = 1;
  ModeAuto = 2;
  ReadmeFile = 'README.md';
  { the folder of the root README: the one that holds the Shared Code folder }
  RepositoryMarker = 'Shared Code';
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

procedure SetTextColor(ALabel: TDemoLabel; AColor: TTMSFNCGraphicsColor);
begin
  {$IFDEF FMX}
  ALabel.TextSettings.FontColor := AColor;
  {$ELSE}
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

{ TDemoFrameForm }

destructor TDemoFrameForm.Destroy;
begin
  if FListening then
    TTMSFNCTheme.RemoveChangeListener(ThemeChanged);
  inherited;
end;

procedure TDemoFrameForm.DoShow;
begin
  inherited;
  if not FListening then
  begin
    TTMSFNCTheme.AddChangeListener(ThemeChanged);
    FListening := True;
  end;
  ThemeChanged(nil);
end;

procedure TDemoFrameForm.ShowLastAction(const AText: string);
begin
  {$IFDEF FMX}
  LastActionText.Text := AText;
  {$ELSE}
  LastActionText.Caption := AText;
  {$ENDIF}
end;

{ the theme in effect: the text colours of the native labels, the cards and the theme choice }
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
    SetTextColor(DemoCrumb, sec);
    SetTextColor(DemoDescription, sec);
    SetTextColor(LastActionText, sec);
    SetCardColor(SettingsPanel, t[ttSurface], t[ttBorder]);
    SetCardColor(AboutPane, t[ttSurface], t[ttBorder]);
    SetCardColor(LastActionLine, t[ttDivider], t[ttDivider]);
  end;
  ShowThemeChoice;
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

{ the behaviour of the Light / Dark / Auto selector of the UI Pack: Light and Dark are a fixed choice }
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
    AboutPane.BringToFront;
    LoadReadme;
  end;
end;

{ the crumb opens the index of the demos: the README at the root of the repository }
procedure TDemoFrameForm.DemoCrumbClick(Sender: TObject);
begin
  OpenReadmeIn(RepositoryMarker);
end;

procedure TDemoFrameForm.AboutReadmeButtonClick(Sender: TObject);
begin
  OpenReadmeIn(ReadmeFile);
end;

procedure TDemoFrameForm.LoadReadme;
var
  dir: string;
begin
  if FReadmeLoaded then
    Exit;
  FReadmeLoaded := True;
  dir := FolderWith(ReadmeFile);
  if dir <> '' then
    ReadmeLoaded(TFile.ReadAllText(TPath.Combine(dir, ReadmeFile), TEncoding.UTF8))
  else
    ReadmeLoaded('');
end;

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
      Add(PlainLine(line));
    end;
    EndFamily;
  finally
    lines.Free;
  end;
  Result := res;
end;

end.
