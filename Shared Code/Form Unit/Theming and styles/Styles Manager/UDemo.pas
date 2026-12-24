unit UDemo;

{ TMS FNC Core - Styles Manager

  TTMSFNCStylesManager and the theme engine side by side. Style can name a theme: the form then follows that theme
  (a form scope on top of the application theme of the ThemeManager). StyleResource loads one of the legacy FNC
  style files that ship with Core: its values become the developer's values of the controls, so a theme leaves them
  alone from then on. TTMSFNCTheme.ThemeFromStyleText turns such a style file into a theme instead, which is
  registered and switched like any other. AdaptToStyle makes a control read the colours of the framework style. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCTheme, VCL.TMSFNCStyles, VCL.TMSFNCScrollBar,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Forms, FMX.Controls, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCTheme, FMX.TMSFNCStyles, FMX.TMSFNCScrollBar,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    SourceCaption: TDemoLabel;
    SourceCombo: TDemoComboBox;
    SourceNote: TDemoLabel;
    FrameworkCaption: TDemoLabel;
    AdaptCombo: TDemoComboBox;
    AdaptNote: TDemoLabel;
    VertScrollBar: TTMSFNCScrollBar;
    HorzScrollBar: TTMSFNCScrollBar;
    CardRow: TDemoBox;
    Card1: TDemoCard;
    Card1Title: TDemoLabel;
    Card1Text: TDemoLabel;
    Card2: TDemoCard;
    Card2Title: TDemoLabel;
    Card2Text: TDemoLabel;
    Card3: TDemoCard;
    Card3Title: TDemoLabel;
    Card3Text: TDemoLabel;
    StateCaption: TDemoLabel;
    StateText: TDemoLabel;
    procedure FormCreate(Sender: TObject);
    procedure SourceComboChange(Sender: TObject);
    procedure AdaptComboChange(Sender: TObject);
  private
    FStyles: TTMSFNCStylesManager;
    FStyleThemeName: string;
    procedure ApplySource;
    procedure ShowState;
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
  LegacyStyle = 'FNC_OFFICE2019BLACK';
  StyleTheme = 'Office 2019 Black';
  { the items of SourceCombo }
  SourceTheme = 0;
  SourceStyleName = 1;
  SourceStyleFile = 2;
  SourceStyleTheme = 3;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FStyles := TTMSFNCStylesManager.Create(Self);
  { the form keeps the colour of its theme, so the header stays readable on it }
  FStyles.Options.AdaptFormColor := False;
end;

procedure TForm1.ApplySource;
var
  def: TTMSFNCThemeDefinition;
begin
  case SourceCombo.ItemIndex of
    SourceTheme:
      begin
        FStyles.Style := '';
        if FStyleThemeName <> '' then
          ThemeManager.Theme := 'Fluent Light';
      end;
    SourceStyleName: FStyles.Style := StyleTheme;
    SourceStyleFile:
      begin
        FStyles.Style := '';
        FStyles.StyleResource := LegacyStyle;
      end;
    SourceStyleTheme:
      begin
        FStyles.Style := '';
        if FStyleThemeName = '' then
        begin
          def := TTMSFNCTheme.ThemeFromStyleText(FStyles.GetStyleFromResource('TTMSFNCSTYLE_' + LegacyStyle),
            StyleTheme + ' (style file)');
          FStyleThemeName := def.Name;
          TTMSFNCTheme.RegisterTheme(def);
        end;
        ThemeManager.Theme := FStyleThemeName;
      end;
  end;
  ShowState;
end;

procedure TForm1.SourceComboChange(Sender: TObject);
begin
  if not Assigned(FStyles) then
    Exit;
  ApplySource;
  ShowLastAction('Source: ' + SourceCombo.Items[SourceCombo.ItemIndex]);
end;

procedure TForm1.AdaptComboChange(Sender: TObject);
begin
  VertScrollBar.AdaptToStyle := AdaptCombo.ItemIndex = 1;
  HorzScrollBar.AdaptToStyle := VertScrollBar.AdaptToStyle;
  ShowLastAction(AdaptCombo.Items[AdaptCombo.ItemIndex]);
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([SourceCaption, FrameworkCaption, Card1Title, Card2Title, Card3Title, StateCaption, StateText]);
  ColorTexts([SourceNote, AdaptNote, Card1Text, Card2Text, Card3Text], True);
  ColorCards([Card1, Card2, Card3]);
  ShowState;
end;

procedure TForm1.ShowState;
var
  s: string;
begin
  if not Assigned(FStyles) then
    Exit;
  s := 'Application theme: ' + TTMSFNCTheme.Current + '. Theme of the form: ' +
    TTMSFNCTheme.EffectiveThemeName(Self) + '.';
  if FStyles.Style <> '' then
    s := s + ' StylesManager.Style = ''' + FStyles.Style + '''.';
  if FStyles.StyleResource <> '' then
    s := s + ' StylesManager.StyleResource = ''' + FStyles.StyleResource + ''' was loaded.';
  StateText.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := s;
end;

end.
