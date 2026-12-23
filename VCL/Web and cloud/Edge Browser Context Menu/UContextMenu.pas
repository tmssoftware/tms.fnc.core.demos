unit UContextMenu;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.StdCtrls, VCL.TMSFNCUtils,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes,
  VCL.TMSFNCCustomControl, VCL.TMSFNCWebBrowser.Win, VCL.TMSFNCEdgeWebBrowser, Generics.Collections,
  VCL.TMSFNCWebBrowser, Vcl.ExtCtrls, VCL.TMSFNCTheme,
  UDemoFrame;

type
  TForm2 = class(TDemoFrameForm)
    AddressBar: TPanel;
    NormalRadioRow: TPanel;
    CustomRadioRow: TPanel;
    DefaultRadioRow: TPanel;
    NativeRadioRow: TPanel;
    NormalRadioLabel: TLabel;
    CustomRadioLabel: TLabel;
    DefaultRadioLabel: TLabel;
    NativeRadioLabel: TLabel;
    URLEdit: TEdit;
    NavigationBtn: TButton;
    Label1: TLabel;
    SelectedMemo: TMemo;
    NativeRadio: TRadioButton;
    NormalRadio: TRadioButton;
    DefaultRadio: TRadioButton;
    CustomRadio: TRadioButton;
    ContextMenu: TPopupMenu;
    Youtube1: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    Light1: TMenuItem;
    Light2: TMenuItem;
    TMSFNCEdgeWebBrowser1: TTMSFNCEdgeWebBrowser;
    Label2: TLabel;
    Label3: TLabel;
    procedure Youtube1Click(Sender: TObject);
    procedure DefaultRadioClick(Sender: TObject);
    procedure NativeRadioClick(Sender: TObject);
    procedure NormalRadioClick(Sender: TObject);
    procedure CustomRadioClick(Sender: TObject);
    procedure TMSFNCEdgeWebBrowser1CustomContextMenuItemSelected(Sender: TObject;
      ASelectedItem: TTMSFNCWebBrowserCustomContextMenuItem);
    procedure TMSFNCEdgeWebBrowser1GetContextMenu(Sender: TObject;
      ATarget: TTMSFNCWebBrowserTargetItem;
      AContextMenu: TObjectList<VCL.TMSFNCWebBrowser.TTMSFNCWebBrowserContextMenuItem>);
    procedure TMSFNCEdgeWebBrowser1Initialized(Sender: TObject);
    procedure NavigationBtnClick(Sender: TObject);
    procedure OptionLabelClick(Sender: TObject);
  private
    { Private declarations }
  protected
    procedure ThemeChanged(Sender: TObject); override;
  public
    { Public declarations }
  end;

var
  Form2: TForm2;

implementation

{$R *.dfm}

procedure TForm2.CustomRadioClick(Sender: TObject);
begin
  if CustomRadio.Checked then
  begin
    DefaultRadio.Checked := False;
    NativeRadio.Checked := False;
    NormalRadio.Checked := False;

    TMSFNCEdgeWebBrowser1.PopupMenu := nil;
  end;
end;

procedure TForm2.DefaultRadioClick(Sender: TObject);
begin
  if DefaultRadio.Checked then
  begin
    NativeRadio.Checked := False;
    NormalRadio.Checked := False;
    CustomRadio.Checked := False;

    TMSFNCEdgeWebBrowser1.PopupMenu := ContextMenu;
    TMSFNCEdgeWebBrowser1.Settings.UsePopupMenuAsContextMenu := False;
  end;
end;

procedure TForm2.NativeRadioClick(Sender: TObject);
begin
  if NativeRadio.Checked then
  begin
    DefaultRadio.Checked := False;
    NormalRadio.Checked := False;
    CustomRadio.Checked := False;

    TMSFNCEdgeWebBrowser1.PopupMenu := ContextMenu;
    TMSFNCEdgeWebBrowser1.Settings.UsePopupMenuAsContextMenu := True;
  end;
end;

procedure TForm2.NormalRadioClick(Sender: TObject);
begin
  if NormalRadio.Checked then
  begin
    DefaultRadio.Checked := False;
    NativeRadio.Checked := False;
    CustomRadio.Checked := False;

    TMSFNCEdgeWebBrowser1.PopupMenu := nil;
  end;
end;

procedure TForm2.TMSFNCEdgeWebBrowser1CustomContextMenuItemSelected(Sender: TObject; ASelectedItem: TTMSFNCWebBrowserCustomContextMenuItem);
var
  s: string;
begin
  if (ASelectedItem.DataInteger > 0) or Assigned(TMSFNCEdgeWebBrowser1.PopupMenu) then
  begin
    s := ASelectedItem.Name;
    if Assigned(ASelectedItem.ParentItem) then
      s := s + ' (' + ASelectedItem.ParentItem.AsCustom.Name + ')';
    SelectedMemo.Lines.Add(s);

    if ASelectedItem.AsCustom.Name = 'Go to TMS' then
    begin
      TMSFNCEdgeWebBrowser1.Navigate('https://www.tmssoftware.com');
    end;
  end;
end;

procedure TForm2.TMSFNCEdgeWebBrowser1GetContextMenu(Sender: TObject; ATarget: TTMSFNCWebBrowserTargetItem;
  AContextMenu: TObjectList<VCL.TMSFNCWebBrowser.TTMSFNCWebBrowserContextMenuItem>);
var
  I: Integer;
  mi: TTMSFNCWebBrowserCustomContextMenuItem;
begin
  if ATarget.SelectionText <> '' then
    SelectedMemo.Lines.Add('Selected Text: ' + ATarget.SelectionText);

  if CustomRadio.Checked then
  begin
    I := 0;

    while I < AContextMenu.Count do
    begin
      if AContextMenu[I].AsSystem.Name.ToLower <> 'reload' then
      begin
        AContextMenu.Delete(I);
      end
      else
        Inc(I);
    end;

    mi := TTMSFNCWebBrowserCustomContextMenuItem.Create;
    mi.Name := 'Go to TMS';
    mi.DataInteger := 1;

    AContextMenu.Add(mi);
  end;
end;

procedure TForm2.TMSFNCEdgeWebBrowser1Initialized(Sender: TObject);
begin
  if Pos('http', TMSFNCEdgeWebBrowser1.URL) > 0 then
    URLEdit.Text := TMSFNCEdgeWebBrowser1.URL;
end;

procedure TForm2.Youtube1Click(Sender: TObject);
begin
  TTMSFNCUtils.OpenURL('https://www.youtube.com/@tmssoftwareTV')
end;

procedure TForm2.NavigationBtnClick(Sender: TObject);
begin
  TMSFNCEdgeWebBrowser1.Navigate(URLEdit.Text);
end;

{ Themed VCL radio buttons draw their caption in the system colour, unreadable on a dark form: the
  caption is a label that follows the theme, and clicking it selects its radio button. }
procedure TForm2.OptionLabelClick(Sender: TObject);
begin
  if (Sender as TLabel).FocusControl is TRadioButton then
    TRadioButton(TLabel(Sender).FocusControl).Checked := True;
end;

{ the frame colours its own texts and cards; the demo's texts take the text colours of the theme }
procedure TForm2.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([Label1, Label2, Label3, NormalRadioLabel, CustomRadioLabel, DefaultRadioLabel, NativeRadioLabel]);
end;

end.
