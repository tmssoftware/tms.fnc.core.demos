inherited Form1: TForm1
  Caption = 'TMS FNC Core - PDF Outline'
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Core / Graphics, HTML, PDF and printing'
      end
      inherited DemoTitle: TLabel
        Caption = 'PDF Outline'
      end
      inherited DemoDescription: TLabel
        Caption = 'Bookmarks in a PDF: a tree of titles that jump to a page or to a place on it.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    object BookmarksCaption: TLabel
      Left = 14
      Top = 12
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Bookmarks'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object BookmarkList: TListBox
      Left = 14
      Top = 40
      Width = 232
      Height = 162
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 4
      ItemHeight = 22
      Style = lbOwnerDrawFixed
      OnClick = BookmarkListClick
      TabOrder = 1
    end
    object SubTitlesRow: TPanel
      Left = 14
      Top = 206
      Width = 232
      Height = 28
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object SubTitlesCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 24
        Height = 28
        Align = alLeft
        Checked = True
        State = cbChecked
        OnClick = SettingChange
        TabOrder = 0
      end
      object SubTitlesLabel: TLabel
        FocusControl = SubTitlesCheck
        Left = 24
        Top = 0
        Width = 298
        Height = 28
        Align = alClient
        AutoSize = False
        Caption = 'Add the sub-titles'
        Cursor = crHandPoint
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = CheckLabelClick
      end
    end
    object JumpRow: TPanel
      Left = 14
      Top = 234
      Width = 232
      Height = 28
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object JumpCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 24
        Height = 28
        Align = alLeft
        Checked = True
        State = cbChecked
        OnClick = SettingChange
        TabOrder = 0
      end
      object JumpLabel: TLabel
        FocusControl = JumpCheck
        Left = 24
        Top = 0
        Width = 298
        Height = 28
        Align = alClient
        AutoSize = False
        Caption = 'Jump to the title itself'
        Cursor = crHandPoint
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = CheckLabelClick
      end
    end
    object OpenCaption: TLabel
      Left = 14
      Top = 276
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 14
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'When the PDF opens'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object OutlineRow: TPanel
      Left = 14
      Top = 298
      Width = 232
      Height = 28
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object OutlineCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 24
        Height = 28
        Align = alLeft
        Checked = True
        State = cbChecked
        OnClick = SettingChange
        TabOrder = 0
      end
      object OutlineLabel: TLabel
        FocusControl = OutlineCheck
        Left = 24
        Top = 0
        Width = 298
        Height = 28
        Align = alClient
        AutoSize = False
        Caption = 'Show the bookmarks'
        Cursor = crHandPoint
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = CheckLabelClick
      end
    end
    object CreateButton: TButton
      Left = 14
      Top = 334
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Create the PDF'
      TabOrder = 6
      OnClick = CreateClick
      Default = True
    end
    object ReaderButton: TButton
      Left = 14
      Top = 374
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Open in the PDF reader'
      TabOrder = 7
      OnClick = ReaderClick
    end
  end
  inherited DemoContent: TPanel
    inherited CodeCard: TPanel
      inherited CodeBox: TPanel
        inherited CodeText: TLabel
          Caption = 'Machines := PDF.AddOutline(''2 Machines'', 1);'#13#10'PDF.AddOutline(''2.1 Maintenance'', 2, ''/XYZ 0 786 null'', Machines);'#13#10'PDF.PageMode := ppmUseOutlines;'
        end
      end
    end
    object ViewerCard: TPanel
      Left = 0
      Top = 0
      Width = 804
      Height = 476
      Align = alClient
      ShowCaption = False
      Color = clWhite
      object ViewerHeader: TPanel
        Left = 12
        Top = 1
        Width = 780
        Height = 35
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 1
        Margins.Right = 12
        Margins.Bottom = 0
        ShowCaption = False
        object ViewerNote: TLabel
          Left = 540
          Top = 0
          Width = 240
          Height = 35
          Align = alRight
          AutoSize = False
          Caption = 'Shown in TTMSFNCWebBrowser'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
          Alignment = taRightJustify
        end
        object FileCaption: TLabel
          Left = 0
          Top = 0
          Width = 540
          Height = 35
          Align = alClient
          AutoSize = False
          Caption = 'Handbook.pdf'
          Font.Height = -13
          Font.Name = 'Segoe UI Semibold'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
      end
      object Browser: TTMSFNCWebBrowser
        Left = 1
        Top = 36
        Width = 802
        Height = 439
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 1
        Margins.Top = 0
        Margins.Right = 1
        Margins.Bottom = 1
        TabOrder = 1
        OnInitialized = BrowserInitialized
      end
    end
  end
end
