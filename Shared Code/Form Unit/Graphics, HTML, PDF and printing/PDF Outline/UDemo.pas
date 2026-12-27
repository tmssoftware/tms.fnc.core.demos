unit UDemo;

{ TMS FNC Core - PDF Outline

  Makes a small handbook as a PDF with bookmarks (TTMSFNCPDFLib.AddOutline) and shows it in a TTMSFNCWebBrowser. The
  bookmarks are a tree: a sub-title is added with the index of its chapter. A bookmark jumps to a page, or with /XYZ to
  the place of the title on it. PageMode asks the PDF reader to open with the bookmarks shown; the viewer of the browser
  has a button for them. Every setting makes the file again, in the temp folder.

  The standard controls follow the theme: FMX does so by itself, VCL with VCL.TMSFNCThemeStyles and a VCL style in the
  project options (Application > Appearance). }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Types, Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCWebBrowser, VCL.TMSFNCPDFLib,
  VCL.TMSFNCThemeStyles, VCL.TMSFNCEditorButton,
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.Types, FMX.Types, FMX.Controls, FMX.Forms, FMX.StdCtrls, FMX.Objects,
  FMX.Layouts, FMX.ListBox, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCWebBrowser, FMX.TMSFNCPDFLib,
  FMX.TMSFNCEditorButton,
  {$ENDIF}
  UDemoFrame;

type
  TForm1 = class(TDemoFrameForm)
    BookmarksCaption: TDemoLabel;
    BookmarkList: TListBox;
    SubTitlesRow: TDemoBox;
    SubTitlesCheck: TCheckBox;
    SubTitlesLabel: TDemoLabel;
    JumpRow: TDemoBox;
    JumpCheck: TCheckBox;
    JumpLabel: TDemoLabel;
    OpenCaption: TDemoLabel;
    OutlineRow: TDemoBox;
    OutlineCheck: TCheckBox;
    OutlineLabel: TDemoLabel;
    CreateBox: TDemoBox;
    ReaderBox: TDemoBox;
    ViewerCard: TDemoCard;
    ViewerHeader: TDemoBox;
    ViewerNote: TDemoLabel;
    FileCaption: TDemoLabel;
    Browser: TTMSFNCWebBrowser;
    procedure FormCreate(Sender: TObject);
    procedure BrowserInitialized(Sender: TObject);
    procedure BookmarkListClick(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
    procedure CreateClick(Sender: TObject);
    procedure ReaderClick(Sender: TObject);
  private
    FCreateButton: TTMSFNCEditorButton;
    FReaderButton: TTMSFNCEditorButton;
    FSection: Integer;
    FVersion: Integer;
    FUpdating: Boolean;
    procedure CreateHandbook;
    procedure ListBookmarks;
    procedure ShowSection;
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

uses
  {$IFDEF FMX}
  FMX.TMSFNCUtils, FMX.TMSFNCEditorsTools;
  {$ELSE}
  VCL.TMSFNCUtils, VCL.TMSFNCEditorsTools;
  {$ENDIF}

type
  { a title of the handbook: Page from 0, Top in points from the top of the page, Chapter the index of the title it
    belongs to (-1 for a chapter); on another page than its chapter the title of the chapter stands above it }
  TSection = record
    Title: string;
    Page: Integer;
    Top: Integer;
    Chapter: Integer;
    Body: string;
  end;

const
  PageCount = 6;
  PageMargin = 56;
  Sections: array[0..6] of TSection = (
    (Title: '1 Safety'; Page: 0; Top: PageMargin; Chapter: -1;
      Body: 'Wear gloves and glasses at every machine. Know where the red stop button is before you start.'),
    (Title: '2 Machines'; Page: 1; Top: PageMargin; Chapter: -1;
      Body: 'Every machine has one operator a day. The operator checks it, uses it and leaves it clean.'),
    (Title: '2.1 Maintenance'; Page: 2; Top: PageMargin; Chapter: 1;
      Body: 'Clean the filter every week. Check the belt every month and write down the hours.<br><br>' +
        '<style>td, th { border: 0.5px solid #D5D9DF; padding: 6px; text-align: left } th { background: #F6F7F9 }</style>' +
        '<table width="100%" style="border-collapse: collapse">' +
        '<tr><th>Part</th><th>Every</th><th>Who</th></tr>' +
        '<tr><td>Filter</td><td>Week</td><td>Operator</td></tr><tr><td>Belt</td><td>Month</td><td>Mechanic</td></tr>' +
        '<tr><td>Motor</td><td>Year</td><td>Supplier</td></tr></table>'),
    (Title: '2.2 Faults'; Page: 3; Top: PageMargin; Chapter: 1;
      Body: 'Stop the machine, hang the red card on it and call the mechanic. Only the mechanic takes the card away.'),
    (Title: '3 Forms'; Page: 4; Top: PageMargin; Chapter: -1;
      Body: 'The forms hang next to the door. A full form goes to the office on Friday.'),
    (Title: '3.1 Weekly check'; Page: 4; Top: 420; Chapter: 4;
      Body: 'One line per machine: the date, the hours, your name and what you saw.'),
    (Title: '3.2 Accident'; Page: 5; Top: PageMargin; Chapter: 4;
      Body: 'Fill it in on the same day, also when nobody was hurt.'));

function HandbookFile: string;
begin
  Result := TTMSFNCUtils.AddBackslash(TTMSFNCUtils.GetTempPath) + 'Handbook.pdf';
end;

function IsChecked(ACheck: TCheckBox): Boolean;
begin
  Result := ACheck.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF};
end;

{ a section on the page: its title, under the title of its chapter when that is on another page, and its text }
function SectionHTML(const ASection: TSection): string;
const
  ChapterTitle = '<font size="20"><b>%s</b></font><br><br>';
  SubTitle = '<font size="15"><b>%s</b></font><br><br>';
begin
  if ASection.Chapter < 0 then
    Result := Format(ChapterTitle, [ASection.Title])
  else
  begin
    Result := Format(SubTitle, [ASection.Title]);
    if Sections[ASection.Chapter].Page <> ASection.Page then
      Result := Format(ChapterTitle, [Sections[ASection.Chapter].Title]) + Result;
  end;
  Result := Result + '<font size="12">' + ASection.Body + '</font>';
end;

{ the text of a section in the list: a sub-title is indented }
function BookmarkText(ASection: Integer): string;
begin
  Result := Format('%s, page %d', [Sections[ASection].Title, Sections[ASection].Page + 1]);
  if Sections[ASection].Chapter >= 0 then
    Result := '    ' + Result;
end;

{ the buttons of Core: the main one has the accent colour of the theme, which a standard button does not have }
function AddButton(AParent: TDemoBox; const AText: string; AClick: TNotifyEvent): TTMSFNCEditorButton;
begin
  Result := TTMSFNCEditorButton.Create(AParent);
  Result.Parent := AParent;
  Result.Align := {$IFDEF FMX}TAlignLayout.Client{$ELSE}alClient{$ENDIF};
  Result.Text := AText;
  Result.TabStop := True;
  Result.OnClick := AClick;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FCreateButton := AddButton(CreateBox, 'Create the PDF', CreateClick);
  FReaderButton := AddButton(ReaderBox, 'Open in the PDF reader', ReaderClick);
end;

procedure TForm1.BrowserInitialized(Sender: TObject);
begin
  FSection := 1;
  CreateHandbook;
end;

procedure TForm1.CreateHandbook;
var
  pdf: TTMSFNCPDFLib;
  I, page: Integer;
  dest: string;
  bookmarks: array[Low(Sections)..High(Sections)] of Integer;
begin
  pdf := TTMSFNCPDFLib.Create;
  try
    pdf.PageSize := psA4;
    pdf.BeginDocument(HandbookFile);
    pdf.Header := '';
    page := -1;
    for I := Low(Sections) to High(Sections) do
    begin
      if Sections[I].Page <> page then
      begin
        page := Sections[I].Page;
        pdf.Footer := Format('Page %d of %d', [page + 1, PageCount]);
        pdf.NewPage;
      end;
      pdf.Graphics.DrawHTMLText(SectionHTML(Sections[I]), RectF(PageMargin, Sections[I].Top,
        pdf.PageWidth - PageMargin, pdf.PageHeight - PageMargin));

      if (Sections[I].Chapter >= 0) and not IsChecked(SubTitlesCheck) then
        Continue;
      { a place on the page is in points from its bottom; without one the bookmark shows the whole page }
      dest := '';
      if IsChecked(JumpCheck) then
        dest := Format('/XYZ 0 %d null', [Round(pdf.PageHeight) - Sections[I].Top]);
      if Sections[I].Chapter < 0 then
        bookmarks[I] := pdf.AddOutline(Sections[I].Title, page, dest)
      else
        bookmarks[I] := pdf.AddOutline(Sections[I].Title, page, dest, bookmarks[Sections[I].Chapter]);
    end;
    if IsChecked(OutlineCheck) then
      pdf.PageMode := ppmUseOutlines;
    pdf.EndDocument;
  finally
    pdf.Free;
  end;
  ListBookmarks;
  ShowSection;
  ShowLastAction(Format('Handbook.pdf created, %d pages', [PageCount]));
end;

{ the bookmarks that are in the PDF }
procedure TForm1.ListBookmarks;
var
  I: Integer;
begin
  if not IsChecked(SubTitlesCheck) and (Sections[FSection].Chapter >= 0) then
    FSection := Sections[FSection].Chapter;
  FUpdating := True;
  BookmarkList.Items.Clear;
  for I := Low(Sections) to High(Sections) do
    if (Sections[I].Chapter < 0) or IsChecked(SubTitlesCheck) then
      BookmarkList.Items.Add(BookmarkText(I));
  BookmarkList.ItemIndex := BookmarkList.Items.IndexOf(BookmarkText(FSection));
  FUpdating := False;
end;

{ the PDF at the place of the chosen bookmark; the version in the address makes the browser read the file again }
procedure TForm1.ShowSection;
var
  url: string;
begin
  Inc(FVersion);
  url := Format('file:///%s?%d#page=%d', [StringReplace(HandbookFile, '\', '/', [rfReplaceAll]), FVersion,
    Sections[FSection].Page + 1]);
  if IsChecked(JumpCheck) then
    url := url + Format('&zoom=90,0,%d', [Sections[FSection].Top]);
  Browser.Navigate(url);
end;

procedure TForm1.BookmarkListClick(Sender: TObject);
var
  I: Integer;
begin
  if FUpdating or (BookmarkList.ItemIndex < 0) then
    Exit;
  for I := Low(Sections) to High(Sections) do
    if BookmarkText(I) = BookmarkList.Items[BookmarkList.ItemIndex] then
      FSection := I;
  ShowSection;
  ShowLastAction('Shown: ' + Trim(BookmarkText(FSection)));
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if not (csLoading in ComponentState) then
    CreateHandbook;
end;

{ the text of a check box is a label, which takes the text colour of the theme: a click on it is a click on the box }
procedure TForm1.CheckLabelClick(Sender: TObject);
var
  check: TCheckBox;
begin
  check := (Sender as TLabel).FocusControl as TCheckBox;
  check.{$IFDEF FMX}IsChecked{$ELSE}Checked{$ENDIF} := not IsChecked(check);
end;

procedure TForm1.CreateClick(Sender: TObject);
begin
  CreateHandbook;
end;

procedure TForm1.ReaderClick(Sender: TObject);
begin
  TTMSFNCUtils.OpenFile(HandbookFile);
  ShowLastAction('Handbook.pdf opened in the PDF reader');
end;

procedure TForm1.ThemeChanged(Sender: TObject);
begin
  inherited;
  ColorTexts([BookmarksCaption, SubTitlesLabel, JumpLabel, OpenCaption, OutlineLabel, FileCaption]);
  ColorTexts([ViewerNote], True);
  ColorCards([ViewerCard]);
  TTMSFNCEditorTools.SetEditorPrimaryButtonAppearance(FCreateButton);
  TTMSFNCEditorTools.SetEditorSecondaryButtonAppearance(FReaderButton);
end;

end.
