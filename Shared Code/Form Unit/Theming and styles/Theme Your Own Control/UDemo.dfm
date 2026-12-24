inherited Form1: TForm1
  Caption = 'TMS FNC Core - Theme Your Own Control'
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Core / Theming and styles'
      end
      inherited DemoTitle: TLabel
        Caption = 'Theme Your Own Control'
      end
      inherited DemoDescription: TLabel
        Caption = 'A custom control that follows the theme: bindings, shape, text roles, status colours and theme icons'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 300
    object RoleCaption: TLabel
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
      Caption = 'Text role of the cards'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object RoleCombo: TComboBox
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
      ItemIndex = 1
      TabOrder = 1
      Items.Strings = (
        'Primary'
        'Secondary'
        'Tertiary'
        'Accent')
      OnChange = SettingChange
    end
    object IconCaption: TLabel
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
      Caption = 'Icon state'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object IconCombo: TComboBox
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
      TabOrder = 3
      Items.Strings = (
        'Normal'
        'Hover'
        'Selected'
        'Disabled')
      OnChange = SettingChange
    end
    object ThemeCaption: TLabel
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
      Caption = 'Theme'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object ThirdCombo: TComboBox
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
      TabOrder = 5
      Items.Strings = (
        'Third card: themed'
        'Third card: as dropped')
      OnChange = SettingChange
    end
    object ScrollCombo: TComboBox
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
      TabOrder = 6
      Items.Strings = (
        'Scroll bar: themed'
        'Scroll bar: classic')
      OnChange = SettingChange
    end
    object KeepFillButton: TButton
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
      Caption = 'Keep my fill on the first card'
      TabOrder = 7
      OnClick = KeepFillButtonClick
    end
    object ThemeNote: TLabel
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
      Caption = 'As dropped: ThemingEnabled = False. KeepValues: the developer''s fill stays under every theme.'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlTop
      WordWrap = True
    end
    object HintCaption: TLabel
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
      Caption = 'Hint and popup'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object HintButton: TButton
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
      Caption = 'Show a hint at the first card'
      TabOrder = 10
      OnClick = HintButtonClick
    end
    object PopupButton: TButton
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
      Caption = 'Open a popup'
      TabOrder = 11
      OnClick = PopupButtonClick
    end
    object HintNote: TLabel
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
      Caption = 'The hint window and the popup frame take the colours of the theme.'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlTop
      WordWrap = True
    end
  end
  inherited DemoContent: TPanel
    object CardRow: TPanel
      Left = 0
      Top = 0
      Width = 764
      Height = 190
      Align = alTop
      ShowCaption = False
    end
    object ScrollCaption: TLabel
      Left = 0
      Top = 214
      Width = 764
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 24
      Margins.Right = 0
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Scroll bar'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object ScrollBar: TTMSFNCScrollBar
      Left = 0
      Top = 244
      Width = 748
      Height = 18
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      Align = alTop
      TabOrder = 2
      Kind = sbkHorizontal
      Max = 100.000000000000000000
      PageSize = 20.000000000000000000
      Value = 30.000000000000000000
      OnValueChanged = ScrollBarValueChanged
    end
    object ScrollText: TLabel
      Left = 0
      Top = 270
      Width = 748
      Height = 40
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 16
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Under a theme the scroll bar takes the Modern look: a slim thumb on the surface, chevrons on hover; without a theme the classic one.'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlTop
      WordWrap = True
    end
    object TokensCaption: TLabel
      Left = 0
      Top = 334
      Width = 764
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 24
      Margins.Right = 0
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'What the control gets from the theme'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object TokensText: TLabel
      Left = 0
      Top = 364
      Width = 748
      Height = 100
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 16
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
    object PopupContent: TPanel
      Left = 0
      Top = 490
      Width = 280
      Height = 112
      ShowCaption = False
      Color = clWhite
      object PopupTitle: TLabel
        Left = 16
        Top = 12
        Width = 248
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 12
        Margins.Right = 16
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Themed popup'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object PopupText: TLabel
        Left = 16
        Top = 42
        Width = 248
        Height = 58
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 16
        Margins.Top = 8
        Margins.Right = 16
        Margins.Bottom = 12
        AutoSize = False
        Caption = 'Any control can be the content; the frame, its shadow and the rounded corners follow the theme.'
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlTop
        WordWrap = True
      end
    end
  end
  object Popup: TTMSFNCPopup
    ContentControl = PopupContent
    Placement = ppBottom
    Left = 40
    Top = 600
  end
end
