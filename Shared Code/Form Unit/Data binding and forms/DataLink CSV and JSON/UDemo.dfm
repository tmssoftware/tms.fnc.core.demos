inherited Form1: TForm1
  Caption = 'TMS FNC Core - DataLink CSV and JSON'
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Core / Data binding and forms'
      end
      inherited DemoTitle: TLabel
        Caption = 'DataLink CSV and JSON'
      end
      inherited DemoDescription: TLabel
        Caption = 'A CSV or JSON file feeds a TTMSFNCDataSet: fields from the file, navigation, editing, saving back'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 300
    object SourceCaption: TLabel
      Left = 14
      Top = 0
      Width = 272
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 14
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Source'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object SourceCombo: TComboBox
      Left = 14
      Top = 0
      Width = 272
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Style = csDropDownList
      ItemIndex = 0
      TabOrder = 1
      Items.Strings = (
        'CSV file (TTMSFNCDataLinkCSV)'
        'JSON file (TTMSFNCDataLinkJSON)')
      OnChange = SourceComboChange
    end
    object FileText: TLabel
      Left = 14
      Top = 0
      Width = 272
      Height = 36
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = ' '
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlTop
      WordWrap = True
    end
    object ChangesCaption: TLabel
      Left = 14
      Top = 0
      Width = 272
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 16
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Changes'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object SaveCombo: TComboBox
      Left = 14
      Top = 0
      Width = 272
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Style = csDropDownList
      ItemIndex = 0
      TabOrder = 4
      Items.Strings = (
        'AutoSaveChanges: every post to the file'
        'Changes stay in the dataset')
      OnChange = SaveComboChange
    end
    object RestockButton: TButton
      Left = 14
      Top = 0
      Width = 272
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Restock the current product (+10)'
      TabOrder = 5
      OnClick = RestockButtonClick
    end
    object AppendButton: TButton
      Left = 14
      Top = 0
      Width = 272
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Append a product'
      TabOrder = 6
      OnClick = AppendButtonClick
    end
    object DeleteButton: TButton
      Left = 14
      Top = 0
      Width = 272
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Delete the current product'
      TabOrder = 7
      OnClick = DeleteButtonClick
    end
    object ReloadButton: TButton
      Left = 14
      Top = 0
      Width = 272
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Reload the file'
      TabOrder = 8
      OnClick = ReloadButtonClick
    end
    object ChangesNote: TLabel
      Left = 14
      Top = 0
      Width = 272
      Height = 52
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Edit, Post, Append and Delete are the TDataSet calls; the link writes the records in the format of the file.'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlTop
      WordWrap = True
    end
    object NavigateCaption: TLabel
      Left = 14
      Top = 0
      Width = 272
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 16
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Navigate'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object NavigateRow: TPanel
      Left = 14
      Top = 0
      Width = 272
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object FirstButton: TButton
        Left = 14
        Top = 0
        Width = 62
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Caption = 'First'
        TabOrder = 0
        OnClick = FirstButtonClick
      end
      object PriorButton: TButton
        Left = 14
        Top = 0
        Width = 62
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Caption = 'Prior'
        TabOrder = 1
        OnClick = PriorButtonClick
      end
      object NextButton: TButton
        Left = 14
        Top = 0
        Width = 62
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Caption = 'Next'
        TabOrder = 2
        OnClick = NextButtonClick
      end
      object LastButton: TButton
        Left = 14
        Top = 0
        Width = 62
        Height = 32
        Align = alLeft
        Caption = 'Last'
        TabOrder = 3
        OnClick = LastButtonClick
      end
    end
  end
  inherited DemoContent: TPanel
    object RecordsBox: TPanel
      Left = 0
      Top = 0
      Width = 360
      Height = 616
      Align = alLeft
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 16
      Margins.Bottom = 0
      ShowCaption = False
      object RecordsCaption: TLabel
        Left = 0
        Top = 0
        Width = 360
        Height = 22
        Align = alTop
        AutoSize = False
        Caption = 'Records of the TTMSFNCDataSet'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object RecordsNote: TLabel
        Left = 0
        Top = 564
        Width = 360
        Height = 52
        Align = alBottom
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'The field types come from the link: a CSV file gives strings, a JSON file numbers and strings. The current record is marked.'
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlTop
        WordWrap = True
      end
      object RecordsMemo: TMemo
        Left = 0
        Top = 30
        Width = 360
        Height = 526
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alClient
        TabOrder = 2
        Font.Height = -13
        Font.Name = 'Consolas'
        ParentFont = False
        ReadOnly = True
        ScrollBars = ssBoth
        WordWrap = False
      end
    end
    object FileCaption: TLabel
      Left = 376
      Top = 0
      Width = 388
      Height = 22
      Align = alTop
      AutoSize = False
      Caption = 'The file'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object FileStatus: TLabel
      Left = 376
      Top = 30
      Width = 388
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      AutoSize = False
      Caption = ' '
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object FileMemo: TMemo
      Left = 376
      Top = 60
      Width = 388
      Height = 556
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      Align = alClient
      TabOrder = 3
      Font.Height = -13
      Font.Name = 'Consolas'
      ParentFont = False
      ReadOnly = True
      ScrollBars = ssBoth
      WordWrap = False
    end
  end
end
