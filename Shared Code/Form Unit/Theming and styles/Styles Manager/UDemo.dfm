inherited Form1: TForm1
  Caption = 'TMS FNC Core - Styles Manager'
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Core / Theming and styles'
      end
      inherited DemoTitle: TLabel
        Caption = 'Styles Manager'
      end
      inherited DemoDescription: TLabel
        Caption = 'A theme name in Style, a legacy style file, a theme made from it and AdaptToStyle'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 300
    object SourceCaption: TLabel
      Left = 14
      Top = 14
      Width = 272
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 14
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Where the look comes from'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object SourceCombo: TComboBox
      Left = 14
      Top = 44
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
        'The application theme'
        'Style = a theme name'
        'StyleResource = a style file'
        'A theme made from the style file')
      OnChange = SourceComboChange
    end
    object SourceNote: TLabel
      Left = 14
      Top = 84
      Width = 272
      Height = 170
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'A theme name in Style gives the form its own theme over the application theme: the header still changes the theme behind it. A style file (Office 2019 Black) sets the colours of the controls it knows (the form keeps its theme: Options.AdaptFormColor is off), as the developer''s values that stay under every theme until the demo restarts. ThemeFromStyleText reads the same file into a theme.'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlTop
      WordWrap = True
    end
    object FrameworkCaption: TLabel
      Left = 14
      Top = 270
      Width = 272
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 16
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Framework style'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object AdaptCombo: TComboBox
      Left = 14
      Top = 300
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
        'Scroll bars: their own look'
        'Scroll bars: AdaptToStyle')
      OnChange = AdaptComboChange
    end
    object AdaptNote: TLabel
      Left = 14
      Top = 340
      Width = 272
      Height = 54
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'AdaptToStyle reads the fill, stroke and font colours of the active FMX or VCL style instead of the control''s own appearance.'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlTop
      WordWrap = True
    end
  end
  inherited DemoContent: TPanel
    object VertScrollBar: TTMSFNCScrollBar
      Left = 786
      Top = 0
      Width = 18
      Height = 598
      AlignWithMargins = True
      Margins.Left = 8
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 18
      Align = alRight
      TabOrder = 0
      Kind = sbkVertical
      Max = 100.000000000000000000
      PageSize = 25.000000000000000000
      Value = 20.000000000000000000
    end
    object HorzScrollBar: TTMSFNCScrollBar
      Left = 0
      Top = 598
      Width = 804
      Height = 18
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      Align = alBottom
      TabOrder = 1
      Kind = sbkHorizontal
      Max = 100.000000000000000000
      PageSize = 25.000000000000000000
      Value = 60.000000000000000000
    end
    object CardRow: TPanel
      Left = 0
      Top = 0
      Width = 778
      Height = 168
      Align = alTop
      BevelOuter = bvNone
      ShowCaption = False
      ParentColor = True
      object Card1: TPanel
        Left = 0
        Top = 0
        Width = 240
        Height = 168
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        BevelOuter = bvNone
        ShowCaption = False
        Color = clWhite
        ParentBackground = False
        object Card1Title: TLabel
          Left = 16
          Top = 14
          Width = 208
          Height = 22
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 14
          Margins.Right = 16
          Margins.Bottom = 0
          AutoSize = False
          Caption = 'Surface'
          Font.Height = -13
          Font.Name = 'Segoe UI Semibold'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object Card1Text: TLabel
          Left = 16
          Top = 44
          Width = 208
          Height = 110
          Align = alClient
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 8
          Margins.Right = 16
          Margins.Bottom = 14
          AutoSize = False
          Caption = 'Cards and texts of this demo take the surface, border and text colours of the theme in effect.'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlTop
          WordWrap = True
        end
      end
      object Card2: TPanel
        Left = 256
        Top = 0
        Width = 240
        Height = 168
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        BevelOuter = bvNone
        ShowCaption = False
        Color = clWhite
        ParentBackground = False
        object Card2Title: TLabel
          Left = 16
          Top = 14
          Width = 208
          Height = 22
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 14
          Margins.Right = 16
          Margins.Bottom = 0
          AutoSize = False
          Caption = 'Border'
          Font.Height = -13
          Font.Name = 'Segoe UI Semibold'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object Card2Text: TLabel
          Left = 16
          Top = 44
          Width = 208
          Height = 110
          Align = alClient
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 8
          Margins.Right = 16
          Margins.Bottom = 14
          AutoSize = False
          Caption = 'A style file knows the released FNC controls, such as the scroll bars, and the form: a theme colours everything.'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlTop
          WordWrap = True
        end
      end
      object Card3: TPanel
        Left = 512
        Top = 0
        Width = 240
        Height = 168
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        BevelOuter = bvNone
        ShowCaption = False
        Color = clWhite
        ParentBackground = False
        object Card3Title: TLabel
          Left = 16
          Top = 14
          Width = 208
          Height = 22
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 14
          Margins.Right = 16
          Margins.Bottom = 0
          AutoSize = False
          Caption = 'Text'
          Font.Height = -13
          Font.Name = 'Segoe UI Semibold'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object Card3Text: TLabel
          Left = 16
          Top = 44
          Width = 208
          Height = 110
          Align = alClient
          AlignWithMargins = True
          Margins.Left = 16
          Margins.Top = 8
          Margins.Right = 16
          Margins.Bottom = 14
          AutoSize = False
          Caption = 'While Style names a theme, switch the theme in the header: the form keeps its own theme, the application theme changes behind it.'
          Font.Height = -12
          Font.Name = 'Segoe UI'
          ParentFont = False
          Transparent = True
          Layout = tlTop
          WordWrap = True
        end
      end
    end
    object StateCaption: TLabel
      Left = 0
      Top = 192
      Width = 778
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 24
      Margins.Right = 0
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'In effect'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object StateText: TLabel
      Left = 0
      Top = 222
      Width = 778
      Height = 80
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      AutoSize = False
      Caption = ' '
      Font.Height = -13
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlTop
      WordWrap = True
    end
  end
end
