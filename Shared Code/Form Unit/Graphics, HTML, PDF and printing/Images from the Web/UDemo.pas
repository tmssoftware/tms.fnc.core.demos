unit UDemo;

{ TMS FNC Core - Images from the Web

  A TTMSFNCURLBitmapContainer holds pictures by name and loads each of them from its address on a thread of its own,
  so the application goes on meanwhile. OnDownloadProgress tells how far a picture is and OnDownloadComplete that it
  is there; FindBitmap gives the default picture until then. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Types, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.ComCtrls, VCL.TMSFNCThemeStyles, VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCGraphics,
  VCL.TMSFNCURLBitmapContainer,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Types, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls,
  FMX.Objects, FMX.Layouts, FMX.Edit, FMX.ListBox, FMX.Graphics, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCGraphics, FMX.TMSFNCURLBitmapContainer,
  {$ENDIF}
  System.Generics.Collections, UDemoFrame;

type
  { a picture of the demo: the address it comes from and the name it has in the container }
  TPictureItem = record
    Name: string;
    URL: string;
    Loaded: Boolean;
    { the address answered, but with no picture }
    Failed: Boolean;
    Received: Int64;
    { 0 as long as the size of the download is not known }
    Percent: Integer;
  end;

  TForm1 = class(TDemoFrameForm)
    PictureCaption: TDemoLabel;
    AddressEditLabel: TDemoLabel;
    AddressEdit: TEdit;
    NameEditLabel: TDemoLabel;
    NameEdit: TEdit;
    AddRow: TDemoBox;
    LoadingCaption: TDemoLabel;
    DefaultRow: TDemoBox;
    DefaultCheck: TCheckBox;
    DefaultLabel: TDemoLabel;
    ProgressRow: TDemoBox;
    ProgressCheck: TCheckBox;
    ProgressLabel: TDemoLabel;
    ReloadRow: TDemoBox;
    ReloadButton: TDemoButton;
    ClearButton: TDemoButton;
    Card1: TDemoCard;
    Picture1: TImage;
    Footer1: TDemoBox;
    Name1: TDemoLabel;
    StateRow1: TDemoBox;
    State1: TDemoLabel;
    Bar1: TProgressBar;
    Card2: TDemoCard;
    Picture2: TImage;
    Footer2: TDemoBox;
    Name2: TDemoLabel;
    StateRow2: TDemoBox;
    State2: TDemoLabel;
    Bar2: TProgressBar;
    Card3: TDemoCard;
    Picture3: TImage;
    Footer3: TDemoBox;
    Name3: TDemoLabel;
    StateRow3: TDemoBox;
    State3: TDemoLabel;
    Bar3: TProgressBar;
    Card4: TDemoCard;
    Picture4: TImage;
    Footer4: TDemoBox;
    Name4: TDemoLabel;
    StateRow4: TDemoBox;
    State4: TDemoLabel;
    Bar4: TProgressBar;
    Card5: TDemoCard;
    Picture5: TImage;
    Footer5: TDemoBox;
    Name5: TDemoLabel;
    StateRow5: TDemoBox;
    State5: TDemoLabel;
    Bar5: TProgressBar;
    Card6: TDemoCard;
    Picture6: TImage;
    Footer6: TDemoBox;
    Name6: TDemoLabel;
    StateRow6: TDemoBox;
    State6: TDemoLabel;
    Bar6: TProgressBar;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure AddClick(Sender: TObject);
    procedure ReloadClick(Sender: TObject);
    procedure ClearClick(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
  private
    FImages: TTMSFNCURLBitmapContainer;
    FItems: TList<TPictureItem>;
    procedure LoadPictures;
    procedure ShowSlot(AIndex: Integer);
    procedure ShowSlots;
    procedure DownloadProgress(Sender: TObject; ItemIndex: Integer; Position, TotalSize: Int64);
    procedure DownloadComplete(Sender: TObject; ItemIndex: Integer);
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
  SlotCount = 6;
  { the pictures of these demos in their repository, at an address that never changes }
  PictureServer = 'https://raw.githubusercontent.com/tmssoftware/tms.fnc.core.demos/' +
    '5d0a7afcf35455834b0adfa4282ef86b22611696/Shared%20Code/Business%20Logic/Images%20from%20the%20Web/';
  StartPictures: array[0..4] of string = ('Lake', 'Desert', 'Snow', 'Forest', 'Coast');

resourcestring
  sWaiting = 'Waiting';
  sLoaded = 'Loaded, %d x %d';
  sReceived = '%d KB received';
  sNoPicture = 'No picture found';

function IsChecked(ACheck: TCheckBox): Boolean;
begin
  Result := ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF};
end;

function Item(const AName, AURL: string): TPictureItem;
begin
  Result := Default(TPictureItem);
  Result.Name := AName;
  Result.URL := AURL;
end;

{ the picture that waits until the real one is there }
procedure DrawDefaultPicture(ABitmap: TTMSFNCBitmap);
var
  g: TTMSFNCGraphics;
begin
  g := TTMSFNCGraphics.CreateBitmapCanvas(258, 178);
  try
    g.BeginScene;
    g.Fill.Color := gcLightgray;
    g.DrawRectangle(RectF(0, 0, 258, 178));
    g.Font.Color := gcDimgray;
    g.Font.Size := 14;
    g.DrawText(RectF(0, 0, 258, 178), 'Picture', False, gtaCenter, gtaCenter);
    g.EndScene;
    ABitmap.Assign(g.Bitmap);
  finally
    g.Free;
  end;
end;

procedure TForm1.FormCreate(Sender: TObject);
var
  I: Integer;
  add: TDemoButton;
begin
  FItems := TList<TPictureItem>.Create;
  for I := Low(StartPictures) to High(StartPictures) do
    FItems.Add(Item(StartPictures[I], PictureServer + LowerCase(StartPictures[I]) + '.jpg'));
  add := TDemoButton.Create(Self);
  add.Parent := AddRow;
  add.Align := {$IFDEF FMX}TAlignLayout.Client{$ELSE}alClient{$ENDIF};
  add.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := 'Add';
  add.OnClick := AddClick;
  LoadPictures;
  ShowLastAction('Loading ' + Counted(FItems.Count, 'picture'));
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  FreeAndNil(FImages);
  FItems.Free;
end;

{ a new container for the list of pictures: each one loads again }
procedure TForm1.LoadPictures;
var
  I: Integer;
  p: TPictureItem;
begin
  FreeAndNil(FImages);
  FImages := TTMSFNCURLBitmapContainer.Create(Self);
  DrawDefaultPicture(FImages.DefaultBitmap);
  FImages.OnDownloadProgress := DownloadProgress;
  FImages.OnDownloadComplete := DownloadComplete;
  for I := 0 to FItems.Count - 1 do
  begin
    p := FItems[I];
    p.Loaded := False;
    p.Failed := False;
    p.Received := 0;
    p.Percent := 0;
    FItems[I] := p;
    FImages.AddFromURL(p.URL, p.Name);
  end;
  ShowSlots;
end;

procedure TForm1.ShowSlots;
var
  I: Integer;
begin
  for I := 0 to SlotCount - 1 do
    ShowSlot(I);
end;

{ the picture, the name and the state of a place; an empty place shows nothing }
procedure TForm1.ShowSlot(AIndex: Integer);
var
  picture: TImage;
  bar: TProgressBar;
  name, state: TDemoLabel;
  p: TPictureItem;
  s, n: string;
  used, shown, loading: Boolean;
begin
  n := IntToStr(AIndex + 1);
  picture := FindComponent('Picture' + n) as TImage;
  bar := FindComponent('Bar' + n) as TProgressBar;
  name := FindComponent('Name' + n) as TDemoLabel;
  state := FindComponent('State' + n) as TDemoLabel;

  used := AIndex < FItems.Count;
  p := Default(TPictureItem);
  if used then
    p := FItems[AIndex];
  shown := used and ((p.Loaded and not p.Failed) or IsChecked(DefaultCheck));
  loading := used and not p.Loaded and (p.Received > 0);

  if shown then
    picture.{$IFDEF FMX}Bitmap{$ELSE}Picture{$ENDIF}.Assign(FImages.FindBitmap(p.Name))
  else
    picture.{$IFDEF FMX}Bitmap.Assign(nil){$ELSE}Picture.Assign(nil){$ENDIF};

  s := '';
  if used then
    if p.Failed then
      s := sNoPicture
    else if p.Loaded then
      s := Format(sLoaded, [FImages.FindBitmap(p.Name).Width, FImages.FindBitmap(p.Name).Height])
    else if not (loading and IsChecked(ProgressCheck)) then
      s := sWaiting
    else if p.Percent > 0 then
      s := Format('%d %%', [p.Percent])
    else
      s := Format(sReceived, [p.Received div 1024]);
  bar.Visible := loading and (p.Percent > 0) and IsChecked(ProgressCheck);
  bar.{$IFDEF FMX}Value{$ELSE}Position{$ENDIF} := p.Percent;
  {$IFDEF FMX}
  { a typed name can hold '&', which a label takes as an accelerator }
  name.PrefixStyle := TPrefixStyle.NoPrefix;
  {$ENDIF}
  name.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := p.Name;
  state.{$IFDEF FMX}Text{$ELSE}Caption{$ENDIF} := s;
end;

procedure TForm1.DownloadProgress(Sender: TObject; ItemIndex: Integer; Position, TotalSize: Int64);
var
  p: TPictureItem;
begin
  if ItemIndex >= FItems.Count then
    Exit;
  p := FItems[ItemIndex];
  p.Received := Position;
  if TotalSize > 0 then
    p.Percent := Round(100 * Position / TotalSize);
  FItems[ItemIndex] := p;
  ShowSlot(ItemIndex);
end;

procedure TForm1.DownloadComplete(Sender: TObject; ItemIndex: Integer);
var
  p: TPictureItem;
begin
  if ItemIndex >= FItems.Count then
    Exit;
  p := FItems[ItemIndex];
  p.Loaded := True;
  { an answer that is no picture, such as a 404, completes with an empty bitmap }
  p.Failed := IsBitmapEmpty(FImages.Items[ItemIndex].Bitmap);
  FItems[ItemIndex] := p;
  ShowSlot(ItemIndex);
  if p.Failed then
    ShowLastAction(p.Name + ': no picture at this address')
  else
    ShowLastAction(p.Name + ' loaded');
end;

procedure TForm1.AddClick(Sender: TObject);
var
  p: TPictureItem;
  I: Integer;
begin
  if FItems.Count >= SlotCount then
  begin
    ShowLastAction('All places are taken: clear them first');
    Exit;
  end;
  if (Trim(AddressEdit.Text) = '') or (Trim(NameEdit.Text) = '') then
  begin
    ShowLastAction('Type an address and a name');
    Exit;
  end;
  for I := 0 to FItems.Count - 1 do
    if SameText(FItems[I].Name, Trim(NameEdit.Text)) then
    begin
      ShowLastAction('There is a picture with that name');
      Exit;
    end;
  p := Item(Trim(NameEdit.Text), Trim(AddressEdit.Text));
  FItems.Add(p);
  FImages.AddFromURL(p.URL, p.Name);
  ShowSlot(FItems.Count - 1);
  ShowLastAction('Added ' + p.Name);
end;

{ a server that cannot be reached ends the downloads of a container: loading again starts with a new one }
procedure TForm1.ReloadClick(Sender: TObject);
begin
  LoadPictures;
  ShowLastAction('Loading ' + Counted(FItems.Count, 'picture') + ' again');
end;

procedure TForm1.ClearClick(Sender: TObject);
begin
  FItems.Clear;
  LoadPictures;
  ShowLastAction('All pictures removed');
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if Assigned(FImages) and not (csLoading in ComponentState) then
    ShowSlots;
end;

{ the text of a check box is a label, which takes the text colour of the theme: a click on it is a click on the box }
procedure TForm1.CheckLabelClick(Sender: TObject);
var
  check: TCheckBox;
begin
  check := (Sender as TLabel).FocusControl as TCheckBox;
  check.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF} := not IsChecked(check);
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([PictureCaption, AddressEditLabel, NameEditLabel, LoadingCaption, DefaultLabel, ProgressLabel, Name1,
    Name2, Name3, Name4, Name5, Name6]);
  ColorTexts([State1, State2, State3, State4, State5, State6], True);
  ColorCards([Card1, Card2, Card3, Card4, Card5, Card6]);
end;

end.
