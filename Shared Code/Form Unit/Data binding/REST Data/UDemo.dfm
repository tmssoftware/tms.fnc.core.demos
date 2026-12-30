inherited Form1: TForm1
  Caption = 'TMS FNC Core - REST Data'
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Core / Data binding'
      end
      inherited DemoTitle: TLabel
        Caption = 'REST Data'
      end
      inherited DemoDescription: TLabel
        Caption = 'The answer of a web service as records in a dataset, page after page.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    object AddressEditLabel: TLabel
      Left = 14
      Top = 8
      Width = 232
      Height = 18
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 12
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Address'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object AddressEdit: TEdit
      Left = 14
      Top = 26
      Width = 232
      Height = 30
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text =
        'https://raw.githubusercontent.com/tmssoftware/tms.fnc.core.demos' +
        '/5d0a7afcf35455834b0adfa4282ef86b22611696/Shared%20Code/Business' +
        '%20Logic/REST%20Data'
      TabOrder = 1
    end
    object ResourceEditLabel: TLabel
      Left = 14
      Top = 58
      Width = 232
      Height = 18
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Resource'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object ResourceEdit: TEdit
      Left = 14
      Top = 76
      Width = 232
      Height = 30
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'products.json'
      TabOrder = 3
    end
    object KindComboLabel: TLabel
      Left = 14
      Top = 108
      Width = 232
      Height = 18
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Kind of service'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object KindCombo: TComboBox
      Left = 14
      Top = 126
      Width = 232
      Height = 30
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Style = csDropDownList
      ItemIndex = 0
      TabOrder = 5
      Items.Strings = (
        'REST'
        'XData')
    end
    object AuthComboLabel: TLabel
      Left = 14
      Top = 158
      Width = 232
      Height = 18
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Sign in'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object AuthCombo: TComboBox
      Left = 14
      Top = 176
      Width = 232
      Height = 30
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Style = csDropDownList
      ItemIndex = 0
      TabOrder = 7
      Items.Strings = (
        'None'
        'Bearer token'
        'API key in a header')
      OnChange = AuthChange
    end
    object SecretEditLabel: TLabel
      Left = 14
      Top = 208
      Width = 232
      Height = 18
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Secret name'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object SecretEdit: TEdit
      Left = 14
      Top = 226
      Width = 232
      Height = 30
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Enabled = False
      TabOrder = 9
    end
    object PagingComboLabel: TLabel
      Left = 14
      Top = 258
      Width = 232
      Height = 18
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Pages'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object PagingCombo: TComboBox
      Left = 14
      Top = 276
      Width = 232
      Height = 30
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Style = csDropDownList
      ItemIndex = 0
      TabOrder = 11
      Items.Strings = (
        'All at once'
        'By page'
        'By offset')
    end
    object PageSizeEditLabel: TLabel
      Left = 14
      Top = 308
      Width = 232
      Height = 18
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Page size'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object PageSizeEdit: TEdit
      Left = 14
      Top = 326
      Width = 232
      Height = 30
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = '20'
      TabOrder = 13
    end
    object FilterEditLabel: TLabel
      Left = 14
      Top = 358
      Width = 232
      Height = 18
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Filter'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object FilterEdit: TEdit
      Left = 14
      Top = 376
      Width = 232
      Height = 30
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = ''
      TextHint = 'Optional'
      TabOrder = 15
    end
    object LoadRow: TPanel
      Left = 14
      Top = 408
      Width = 232
      Height = 30
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object LoadButton: TButton
        Left = 0
        Top = 0
        Width = 112
        Height = 30
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Caption = 'Load'
        TabOrder = 0
        OnClick = LoadClick
      end
      object StopButton: TButton
        Left = 120
        Top = 0
        Width = 112
        Height = 30
        Align = alLeft
        Caption = 'Stop'
        TabOrder = 1
        OnClick = StopClick
      end
    end
  end
  inherited DemoContent: TPanel
    inherited CodeCard: TPanel
      inherited CodeBox: TPanel
        inherited CodeText: TLabel
          Caption = 'Link.BaseURL := ''https://api.example.com/v1'';'#13#10'Link.Resource := ''products'';   // Link: TTMSFNCDataLinkREST'#13#10'Link.Load;   // in OnLoaded: DataSet.Active := True;'
        end
      end
    end
    object StatusCard: TPanel
      Left = 0
      Top = 420
      Width = 804
      Height = 56
      Align = alBottom
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 0
      ShowCaption = False
      Color = clWhite
      object StatusCode: TLabel
        Left = 12
        Top = 0
        Width = 52
        Height = 56
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        AutoSize = False
        Caption = '-'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object StatusDuration: TLabel
        Left = 692
        Top = 0
        Width = 100
        Height = 56
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 12
        Margins.Bottom = 0
        AutoSize = False
        Caption = ''
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        Alignment = taRightJustify
      end
      object StatusText: TLabel
        ShowAccelChar = False
        EllipsisPosition = epWordEllipsis
        Left = 64
        Top = 0
        Width = 628
        Height = 56
        Align = alClient
        AutoSize = False
        Caption = 'Press Load to read the service.'
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        WordWrap = True
      end
    end
    object GridCard: TPanel
      Left = 0
      Top = 0
      Width = 804
      Height = 408
      Align = alClient
      ShowCaption = False
      Color = clWhite
      object GridHeader: TPanel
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
        object RecordLabel: TLabel
          Left = 540
          Top = 0
          Width = 240
          Height = 35
          Align = alRight
          AutoSize = False
          Caption = ''
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
          Alignment = taRightJustify
        end
        object GridCaption: TLabel
          Left = 0
          Top = 0
          Width = 540
          Height = 35
          Align = alClient
          AutoSize = False
          Caption = 'TTMSFNCDataSet in a string grid'
          Font.Height = -13
          Font.Name = 'Segoe UI Semibold'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
      end
      object Grid: TStringGrid
        Left = 1
        Top = 36
        Width = 802
        Height = 371
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 1
        Margins.Top = 0
        Margins.Right = 1
        Margins.Bottom = 1
        DefaultRowHeight = 24
        FixedCols = 0
        RowCount = 2
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
        OnSelectCell = GridSelectCell
        TabOrder = 1
      end
    end
  end
  object Link: TTMSFNCDataLinkREST
    OnLoaded = LinkLoaded
    OnError = LinkError
    Left = 320
    Top = 640
  end
  object DataSet: TTMSFNCDataSet
    DataLink = Link
    Left = 368
    Top = 640
  end
end
