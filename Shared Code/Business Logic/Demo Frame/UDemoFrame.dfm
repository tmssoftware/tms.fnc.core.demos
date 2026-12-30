object DemoFrameForm: TDemoFrameForm
  Left = 0
  Top = 0
  Caption = 'TMS FNC Core'
  ClientHeight = 720
  ClientWidth = 1100
  Color = clBtnFace
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  ShowHint = True
  PixelsPerInch = 96
  TextHeight = 15
  object DemoHeader: TPanel
    Left = 0
    Top = 0
    Width = 1100
    Height = 92
    Align = alTop
    ShowCaption = False
    object ThemeModeCombo: TComboBox
      Left = 824
      Top = 35
      Width = 112
      Height = 23
      Align = alRight
      AlignWithMargins = True
      Margins.Left = 8
      Margins.Top = 35
      Margins.Right = 0
      Margins.Bottom = 34
      Hint = 'Light, dark or the mode of the system'
      ParentShowHint = False
      ShowHint = True
      Style = csDropDownList
      ItemIndex = 2
      TabOrder = 0
      Items.Strings = (
        'Light'
        'Dark'
        'Auto')
      OnChange = ThemeModeComboChange
    end
    object ThemeFamilyCombo: TComboBox
      Left = 944
      Top = 35
      Width = 140
      Height = 23
      Align = alRight
      AlignWithMargins = True
      Margins.Left = 8
      Margins.Top = 35
      Margins.Right = 16
      Margins.Bottom = 34
      Hint = 'Theme family'
      ParentShowHint = False
      ShowHint = True
      Style = csDropDownList
      ItemIndex = 1
      TabOrder = 1
      Items.Strings = (
        'Glass'
        'Fluent'
        'Microsoft 365'
        'Material 3')
      OnChange = ThemeFamilyComboChange
    end
    object AboutButton: TButton
      Left = 680
      Top = 30
      Width = 136
      Height = 32
      Align = alRight
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 30
      Margins.Right = 0
      Margins.Bottom = 30
      Caption = 'About this demo'
      TabOrder = 2
      OnClick = AboutButtonClick
    end
    object DemoTexts: TPanel
      Left = 24
      Top = 0
      Width = 640
      Height = 92
      Align = alClient
      AlignWithMargins = True
      Margins.Left = 24
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      ShowCaption = False
      object DemoCrumb: TLabel
        Left = 0
        Top = 12
        Width = 640
        Height = 18
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 0
        Hint = 'The index of the demos'
        ParentShowHint = False
        ShowHint = True
        AutoSize = False
        Caption = 'Core'
        Cursor = crHandPoint
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
        OnClick = DemoCrumbClick
      end
      object DemoTitle: TLabel
        Left = 0
        Top = 32
        Width = 640
        Height = 27
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 2
        Margins.Right = 0
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Demo'
        Font.Height = -20
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object DemoDescription: TLabel
        Left = 0
        Top = 62
        Width = 640
        Height = 20
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 3
        Margins.Right = 0
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'What the demo shows, in one line'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
    end
  end
  object SettingsPanel: TPanel
    Left = 12
    Top = 92
    Width = 260
    Height = 616
    Align = alLeft
    AlignWithMargins = True
    Margins.Left = 12
    Margins.Top = 0
    Margins.Right = 0
    Margins.Bottom = 12
    ShowCaption = False
    Color = clWhite
    object LastActionPanel: TPanel
      Left = 14
      Top = 542
      Width = 232
      Height = 64
      Align = alBottom
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 10
      ShowCaption = False
      object LastActionLine: TPanel
        Left = 0
        Top = 0
        Width = 232
        Height = 1
        Align = alTop
        ShowCaption = False
        Color = clSilver
      end
      object LastActionCaption: TLabel
        Left = 0
        Top = 9
        Width = 232
        Height = 22
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'Last action'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object LastActionText: TLabel
        ShowAccelChar = False
        Left = 0
        Top = 31
        Width = 232
        Height = 33
        Align = alClient
        AutoSize = False
        Caption = 'Nothing yet'
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        WordWrap = True
      end
    end
  end
  object DemoContent: TPanel
    Left = 284
    Top = 92
    Width = 804
    Height = 616
    Align = alClient
    AlignWithMargins = True
    Margins.Left = 12
    Margins.Top = 0
    Margins.Right = 12
    Margins.Bottom = 12
    ShowCaption = False
    object CodeCard: TPanel
      Left = 0
      Top = 488
      Width = 804
      Height = 128
      Align = alBottom
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 0
      ShowCaption = False
      Color = clWhite
      Visible = False
      object CodeCaption: TLabel
        Left = 12
        Top = 8
        Width = 780
        Height = 20
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 8
        Margins.Right = 12
        Margins.Bottom = 0
        AutoSize = False
        Caption = 'The code'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object CodeBox: TPanel
        Left = 12
        Top = 32
        Width = 780
        Height = 84
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 4
        Margins.Right = 12
        Margins.Bottom = 12
        ShowCaption = False
        Color = clWhite
        object CodeText: TLabel
          Left = 12
          Top = 6
          Width = 756
          Height = 72
          Align = alClient
          AlignWithMargins = True
          Margins.Left = 12
          Margins.Top = 6
          Margins.Right = 12
          Margins.Bottom = 6
          AutoSize = False
          Caption = ''
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          ShowAccelChar = False
        end
      end
    end
  end
  object AboutPane: TPanel
    Left = 748
    Top = 92
    Width = 340
    Height = 616
    Anchors = [akTop, akRight, akBottom]
    ShowCaption = False
    Color = clWhite
    Visible = False
    object AboutHeader: TPanel
      Left = 14
      Top = 10
      Width = 312
      Height = 44
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 10
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object AboutCloseButton: TButton
        Left = 240
        Top = 6
        Width = 72
        Height = 32
        Align = alRight
        AlignWithMargins = True
        Margins.Left = 8
        Margins.Top = 6
        Margins.Right = 0
        Margins.Bottom = 6
        Caption = 'Close'
        TabOrder = 0
        OnClick = AboutCloseButtonClick
      end
      object AboutTitle: TLabel
        Left = 0
        Top = 0
        Width = 232
        Height = 44
        Align = alClient
        AutoSize = False
        Caption = 'About this demo'
        Font.Height = -16
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
    end
    object AboutReadmeButton: TButton
      Left = 14
      Top = 574
      Width = 160
      Height = 32
      Align = alBottom
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 166
      Margins.Bottom = 10
      Caption = 'Open the README'
      TabOrder = 1
      OnClick = AboutReadmeButtonClick
    end
    object AboutText: TLabel
      Left = 14
      Top = 62
      Width = 312
      Height = 500
      Align = alClient
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 12
      AutoSize = False
      Caption = ''
      Font.Height = -13
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlTop
      WordWrap = True
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    FollowSystem = True
    Left = 40
    Top = 640
  end
end
