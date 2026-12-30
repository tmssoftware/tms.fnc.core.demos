unit UDemo;

{ TMS FNC Core - SVG Image Collection

  A TTMSFNCSVGImageCollection holds SVG drawings as a TImageCollection: a TVirtualImageList takes its images from it,
  Draw and GetBitmap give each drawing in any size, sharp. Every drawing has its own tint, grey scale, opacity and
  rotation. VCL only: the class is a TCustomImageCollection, which FMX does not have. }

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes, System.Types, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics,
  Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.BaseImageCollection, System.ImageList, Vcl.ImgList, Vcl.VirtualImageList,
  VCL.TMSFNCThemeStyles, VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCTheme,
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    ImageCaption: TDemoLabel;
    ImageBox: TListBox;
    ColorCaption: TDemoLabel;
    TintComboLabel: TDemoLabel;
    TintCombo: TDemoComboBox;
    GreyRow: TDemoBox;
    GreyCheck: TCheckBox;
    GreyLabel: TDemoLabel;
    OpacityEditLabel: TDemoLabel;
    OpacityEdit: TEdit;
    AngleEditLabel: TDemoLabel;
    AngleEdit: TEdit;
    SizeEditLabel: TDemoLabel;
    SizeEdit: TEdit;
    SizesCard: TDemoCard;
    SizesHeader: TDemoBox;
    SizesName: TDemoLabel;
    SizesCaption: TDemoLabel;
    SizesPaint: TPaintBox;
    RowsCard: TDemoCard;
    RowsHeader: TDemoBox;
    RowsCaption: TDemoLabel;
    RowsPaint: TPaintBox;
    Images: TTMSFNCSVGImageCollection;
    VirtualImageList1: TVirtualImageList;
    procedure FormCreate(Sender: TObject);
    procedure ImageListClick(Sender: TObject);
    procedure ImageBoxDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState);
    procedure SettingChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
    procedure SizesPaintPaint(Sender: TObject);
    procedure RowsPaintPaint(Sender: TObject);
  private
    FUpdating: Boolean;
    function Selected: TTMSFNCSVGImageCollectionItem;
    procedure ShowItem;
    function TextColor: TColor;
    procedure RepaintDrawings;
  protected
    procedure ThemeChanged(Sender: TObject); override;
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

type
  TDrawing = record
    Name: string;
    Paths: string;
  end;

  { a row of the lower card: what it changes on all eight drawings while it is painted }
  TRowKind = (rkAsDrawn, rkRed, rkOpacity, rkTurned);

const
  { TintColor multiplies the colors of a drawing, so the drawings have a light neutral color that takes every tint }
  SVGStart = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="#A8B0BD">';
  Drawings: array[0..7] of TDrawing = (
    (Name: 'Home'; Paths: '<path d="M12 3 L22 12 H19 V21 H14 V15 H10 V21 H5 V12 H2 Z"/>'),
    (Name: 'Folder'; Paths: '<path d="M3 5 H10 L12 7 H21 V19 H3 Z"/>'),
    (Name: 'Printer'; Paths: '<path d="M7 3 H17 V8 H7 Z M4 9 H20 V17 H17 V14 H7 V17 H4 Z M8 15 H16 V21 H8 Z"/>'),
    (Name: 'Calendar'; Paths: '<path d="M4 5 H7 V3 H9 V5 H15 V3 H17 V5 H20 V10 H4 Z M4 11 H20 V21 H4 Z"/>'),
    (Name: 'Person'; Paths: '<circle cx="12" cy="8" r="4.5"/><path d="M3 21 C3 16 7 14 12 14 C17 14 21 16 21 21 Z"/>'),
    (Name: 'Message'; Paths: '<path d="M3 4 H21 V17 H11 L6 21 V17 H3 Z"/>'),
    (Name: 'Settings'; Paths: '<path d="M10 2 H14 L15 5 L18 4 L20 7 L18 10 V14 L20 17 L18 20 L15 19 L14 22 H10 L9 19 ' +
      'L6 20 L4 17 L6 14 V10 L4 7 L6 4 L9 5 Z M12 9 A3 3 0 1 0 12 15 A3 3 0 1 0 12 9 Z" fill-rule="evenodd"/>'),
    (Name: 'Alarm'; Paths: '<path d="M12 3 C8 3 6 6 6 10 V15 L4 18 H20 L18 15 V10 C18 6 16 3 12 3 Z"/>' +
      '<circle cx="12" cy="21" r="2"/>'));
  Sizes: array[0..4] of Integer = (16, 24, 32, 48, 72);
  RowNames: array[TRowKind] of string = ('As drawn', 'Tint: red', 'Opacity: 40 %', 'Turned 45 degrees');
  { the items of TintCombo }
  Tints: array[0..3] of TColor = (-1, clRed, clLime, clBlue);

procedure TForm1.FormCreate(Sender: TObject);
var
  I: Integer;
  drawing: TDrawing;
  item: TTMSFNCSVGImageCollectionItem;
  stream: TStringStream;
begin
  for drawing in Drawings do
  begin
    stream := TStringStream.Create(SVGStart + drawing.Paths + '</svg>', TEncoding.UTF8);
    try
      item := Images.Images.Add;
      item.Name := drawing.Name;
      item.Data.LoadFromStream(stream);
    finally
      stream.Free;
    end;
  end;
  VirtualImageList1.ImageCollection := Images;
  VirtualImageList1.AutoFill := True;

  ImageBox.Items.Clear;
  for I := Low(Drawings) to High(Drawings) do
    ImageBox.Items.Add(Drawings[I].Name);
  ImageBox.OnDrawItem := ImageBoxDrawItem;
  ImageBox.ItemIndex := 2;
  ShowItem;
  ShowLastAction('Eight drawings loaded');
end;

function TForm1.Selected: TTMSFNCSVGImageCollectionItem;
begin
  Result := Images.Images[Max(0, ImageBox.ItemIndex)];
end;

{ the settings of the chosen drawing in the controls }
procedure TForm1.ShowItem;
var
  I: Integer;
  item: TTMSFNCSVGImageCollectionItem;
begin
  item := Selected;
  FUpdating := True;
  TintCombo.ItemIndex := 0;
  for I := Low(Tints) to High(Tints) do
    if item.TintColor = Tints[I] then
      TintCombo.ItemIndex := I;
  GreyCheck.Checked := item.GrayScale;
  if item.CustomOpacity < 0 then
    OpacityEdit.Text := '1'
  else
    OpacityEdit.Text := FloatToStr(item.CustomOpacity, TFormatSettings.Invariant);
  AngleEdit.Text := FloatToStr(item.RotationAngle, TFormatSettings.Invariant);
  FUpdating := False;
  SizesName.Caption := item.Name;
  RepaintDrawings;
end;

procedure TForm1.ImageListClick(Sender: TObject);
begin
  ShowItem;
  ShowLastAction(Selected.Name + ' chosen');
end;

procedure TForm1.ImageBoxDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState);
var
  box: TListBox;
begin
  box := Control as TListBox;
  box.Canvas.FillRect(Rect);
  VirtualImageList1.Draw(box.Canvas, Rect.Left + 4, Rect.Top + (Rect.Height - VirtualImageList1.Height) div 2, Index);
  box.Canvas.TextOut(Rect.Left + VirtualImageList1.Width + 12,
    Rect.Top + (Rect.Height - box.Canvas.TextHeight(box.Items[Index])) div 2, box.Items[Index]);
end;

procedure TForm1.SettingChange(Sender: TObject);
var
  item: TTMSFNCSVGImageCollectionItem;
  opacity: Double;
begin
  if (csLoading in ComponentState) or FUpdating or (Images.Images.Count = 0) then
    Exit;
  item := Selected;
  item.TintColor := Tints[TintCombo.ItemIndex];
  item.GrayScale := GreyCheck.Checked;
  opacity := StrToFloatDef(OpacityEdit.Text, 1, TFormatSettings.Invariant);
  if opacity >= 1 then
    item.CustomOpacity := -1
  else
    item.CustomOpacity := Max(0, opacity);
  item.RotationAngle := StrToFloatDef(AngleEdit.Text, 0, TFormatSettings.Invariant);
  RepaintDrawings;
  ShowLastAction(Format('%s drawn with the settings', [item.Name]));
end;

{ the text of a check box is a label, which takes the text colour of the theme: a click on it is a click on the box }
procedure TForm1.CheckLabelClick(Sender: TObject);
begin
  GreyCheck.Checked := not GreyCheck.Checked;
end;

function TForm1.TextColor: TColor;
var
  t: TTMSFNCResolvedTheme;
begin
  Result := clWindowText;
  t := ThemeOf(Self);
  if Assigned(t) then
    Result := t[ttText];
end;

procedure TForm1.RepaintDrawings;
begin
  SizesPaint.Invalidate;
  RowsPaint.Invalidate;
  ImageBox.Invalidate;
end;

{ the chosen drawing in fixed sizes, and in the size of the edit as a bitmap of GetBitmap }
procedure TForm1.SizesPaintPaint(Sender: TObject);
const
  Slot = 130;
var
  I, size, pixels, x, base: Integer;
  bitmap: TBitmap;

  procedure SizeText(ASize, ALeft: Integer);
  var
    s: string;
  begin
    s := Format('%d px', [ASize]);
    SizesPaint.Canvas.TextOut(ALeft + (MulDiv(Slot, CurrentPPI, 96) - SizesPaint.Canvas.TextWidth(s)) div 2,
      base + 4, s);
  end;

begin
  if Images.Images.Count = 0 then
    Exit;
  SizesPaint.Canvas.Brush.Style := bsClear;
  SizesPaint.Canvas.Font.Color := TextColor;
  base := SizesPaint.Height - MulDiv(24, CurrentPPI, 96);
  for I := Low(Sizes) to High(Sizes) do
  begin
    size := MulDiv(Sizes[I], CurrentPPI, 96);
    x := MulDiv(I * Slot, CurrentPPI, 96);
    Images.Draw(SizesPaint.Canvas, Rect(x + (MulDiv(Slot, CurrentPPI, 96) - size) div 2, base - size,
      x + (MulDiv(Slot, CurrentPPI, 96) + size) div 2, base), ImageBox.ItemIndex);
    SizeText(Sizes[I], x);
  end;

  size := EnsureRange(StrToIntDef(SizeEdit.Text, 96), 16, 128);
  x := MulDiv(5 * Slot, CurrentPPI, 96);
  pixels := MulDiv(size, CurrentPPI, 96);
  bitmap := Images.GetBitmap(ImageBox.ItemIndex, pixels, pixels);
  try
    bitmap.AlphaFormat := afDefined;
    SizesPaint.Canvas.Draw(x + (MulDiv(Slot, CurrentPPI, 96) - pixels) div 2, base - pixels, bitmap);
  finally
    bitmap.Free;
  end;
  SizeText(size, x);
end;

{ the eight drawings per row, each row with one setting; the items get their own settings back afterwards }
procedure TForm1.RowsPaintPaint(Sender: TObject);
var
  row: TRowKind;
  I, size, x, y, rowHeight, first, step: Integer;
  item, kept: TTMSFNCSVGImageCollectionItem;
  keep: TCollection;
begin
  if Images.Images.Count = 0 then
    Exit;
  rowHeight := RowsPaint.Height div 4;
  size := Min(rowHeight - 12, MulDiv(32, CurrentPPI, 96));
  first := MulDiv(170, CurrentPPI, 96);
  step := (RowsPaint.Width - first) div Images.Images.Count;
  RowsPaint.Canvas.Brush.Style := bsClear;
  RowsPaint.Canvas.Font.Color := TextColor;

  keep := TCollection.Create(TTMSFNCSVGImageCollectionItem);
  try
    for I := 0 to Images.Images.Count - 1 do
      keep.Add.Assign(Images.Images[I]);
    for row := Low(TRowKind) to High(TRowKind) do
    begin
      y := Ord(row) * rowHeight;
      RowsPaint.Canvas.TextOut(MulDiv(12, CurrentPPI, 96),
        y + (rowHeight - RowsPaint.Canvas.TextHeight(RowNames[row])) div 2, RowNames[row]);
      for I := 0 to Images.Images.Count - 1 do
      begin
        item := Images.Images[I];
        item.GrayScale := False;
        item.TintColor := IfThen(row = rkRed, clRed, -1);
        item.CustomOpacity := IfThen(row = rkOpacity, 0.4, -1);
        item.RotationAngle := IfThen(row = rkTurned, 45, 0);
        x := first + I * step;
        Images.Draw(RowsPaint.Canvas, Rect(x, y + (rowHeight - size) div 2, x + size, y + (rowHeight + size) div 2), I);
      end;
    end;
  finally
    for I := 0 to Images.Images.Count - 1 do
    begin
      kept := TTMSFNCSVGImageCollectionItem(keep.Items[I]);
      Images.Images[I].Assign(kept);
    end;
    keep.Free;
  end;
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([ImageCaption, ColorCaption, TintComboLabel, GreyLabel, OpacityEditLabel, AngleEditLabel,
    SizeEditLabel, SizesCaption, RowsCaption]);
  ColorTexts([SizesName], True);
  ColorCards([SizesCard, RowsCard]);
  if Images.Images.Count > 0 then
    RepaintDrawings;
end;

end.
