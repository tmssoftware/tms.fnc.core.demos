inherited Form1: TForm1
  Caption = 'TMS FNC Core - Hints and Popups'
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Core / Navigation and layout'
      end
      inherited DemoTitle: TLabel
        Caption = 'Hints and Popups'
      end
      inherited DemoDescription: TLabel
        Caption = 'A hint at any place, and any control in a small window beside a button.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    object PopupCaption: TLabel
      Left = 14
      Top = 8
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 10
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Popup'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object PlaceComboLabel: TLabel
      Left = 14
      Top = 34
      Width = 232
      Height = 18
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Place'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object PlaceCombo: TComboBox
      Left = 14
      Top = 52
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
      TabOrder = 2
      Items.Strings = (
        'Under the button'
        'Above the button'
        'Left of the button'
        'Right of the button')
      OnChange = SettingChange
    end
    object WidthEditLabel: TLabel
      Left = 14
      Top = 84
      Width = 232
      Height = 18
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Width'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object WidthEdit: TEdit
      Left = 14
      Top = 102
      Width = 232
      Height = 30
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = '270'
      OnChange = SettingChange
      TabOrder = 4
    end
    object HeightEditLabel: TLabel
      Left = 14
      Top = 134
      Width = 232
      Height = 18
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Height'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object HeightEdit: TEdit
      Left = 14
      Top = 152
      Width = 232
      Height = 30
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = '268'
      OnChange = SettingChange
      TabOrder = 6
    end
    object StayRow: TPanel
      Left = 14
      Top = 184
      Width = 232
      Height = 26
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object StayCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 24
        Height = 26
        Align = alLeft
        OnClick = SettingChange
        TabOrder = 0
      end
      object StayLabel: TLabel
        FocusControl = StayCheck
        Left = 24
        Top = 0
        Width = 208
        Height = 26
        Align = alClient
        AutoSize = False
        Caption = 'Stay open on a click outside'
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
    object OpenRow: TPanel
      Left = 14
      Top = 212
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 6
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object OpenButton: TButton
        Left = 0
        Top = 0
        Width = 232
        Height = 32
        Align = alClient
        Caption = 'Open the popup'
        TabOrder = 0
        OnClick = OpenClick
      end
    end
    object HintCaption: TLabel
      Left = 14
      Top = 248
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 14
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Hint'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object TextEditLabel: TLabel
      Left = 14
      Top = 276
      Width = 232
      Height = 18
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Text'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object TextEdit: TEdit
      Left = 14
      Top = 294
      Width = 232
      Height = 30
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Print the page'
      TabOrder = 11
    end
    object PictureRow: TPanel
      Left = 14
      Top = 326
      Width = 232
      Height = 26
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object PictureCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 24
        Height = 26
        Align = alLeft
        Checked = True
        State = cbChecked
        OnClick = SettingChange
        TabOrder = 0
      end
      object PictureLabel: TLabel
        FocusControl = PictureCheck
        Left = 24
        Top = 0
        Width = 208
        Height = 26
        Align = alClient
        AutoSize = False
        Caption = 'Picture'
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
    object ShadowRow: TPanel
      Left = 14
      Top = 352
      Width = 232
      Height = 26
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object ShadowCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 24
        Height = 26
        Align = alLeft
        Checked = True
        State = cbChecked
        OnClick = SettingChange
        TabOrder = 0
      end
      object ShadowLabel: TLabel
        FocusControl = ShadowCheck
        Left = 24
        Top = 0
        Width = 208
        Height = 26
        Align = alClient
        AutoSize = False
        Caption = 'Shadow'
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
    object HintRow: TPanel
      Left = 14
      Top = 384
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object HintButton: TButton
        Left = 0
        Top = 0
        Width = 232
        Height = 32
        Align = alClient
        Caption = 'Show the hint'
        TabOrder = 0
        OnClick = HintClick
      end
    end
  end
  inherited DemoContent: TPanel
    inherited CodeCard: TPanel
      inherited CodeBox: TPanel
        inherited CodeText: TLabel
          Caption = 'Popup.PlacementControl := DateButton;  Popup.Placement := ppBottom;'#13#10'Popup.ContentControl := CalendarPanel;  Popup.Popup;'#13#10'Hint.ShowHintAt(''Print the page'', X, Y);'
        end
      end
    end
    object SubjectCard: TPanel
      Left = 0
      Top = 0
      Width = 804
      Height = 476
      Align = alClient
      ShowCaption = False
      Color = clWhite
      object DateBox: TPanel
        Left = 40
        Top = 52
        Width = 160
        Height = 36
        ShowCaption = False
        object DateButton: TButton
          Left = 0
          Top = 0
          Width = 160
          Height = 36
          Align = alClient
          Caption = 'Pick a date'
          TabOrder = 0
          OnClick = OpenClick
        end
      end
      object PrintBox: TPanel
        Left = 400
        Top = 52
        Width = 160
        Height = 36
        ShowCaption = False
        object PrintButton: TButton
          Left = 0
          Top = 0
          Width = 160
          Height = 36
          Align = alClient
          Caption = 'Print'
          TabOrder = 0
          OnClick = PrintClick
        end
      end
      object PopupHeading: TLabel
        Left = 400
        Top = 180
        Width = 360
        Height = 20
        AutoSize = False
        Caption = 'Popup'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object PopupNote: TLabel
        Left = 400
        Top = 200
        Width = 360
        Height = 60
        AutoSize = False
        Caption = 'Any control in a window under, above or beside another one: here a panel with a calendar and two buttons.'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        WordWrap = True
      end
      object HintHeading: TLabel
        Left = 400
        Top = 272
        Width = 360
        Height = 20
        AutoSize = False
        Caption = 'Hint'
        Font.Height = -13
        Font.Name = 'Segoe UI Semibold'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object HintNote: TLabel
        Left = 400
        Top = 292
        Width = 360
        Height = 60
        AutoSize = False
        Caption = 'A small text at any place you choose, with a picture and a shadow. It goes when you say so.'
        Font.Height = -13
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        WordWrap = True
      end
      object CalendarPanel: TPanel
        Left = 40
        Top = 100
        Width = 270
        Height = 268
        ShowCaption = False
        object TodayBox: TPanel
          Left = 60
          Top = 228
          Width = 90
          Height = 30
          ShowCaption = False
          object TodayButton: TButton
            Left = 0
            Top = 0
            Width = 90
            Height = 30
            Align = alClient
            Caption = 'Today'
            TabOrder = 0
            OnClick = TodayClick
          end
        end
        object CloseBox: TPanel
          Left = 162
          Top = 228
          Width = 90
          Height = 30
          ShowCaption = False
          object CloseButton: TButton
            Left = 0
            Top = 0
            Width = 90
            Height = 30
            Align = alClient
            Caption = 'Close'
            TabOrder = 0
            OnClick = CloseClick
          end
        end
      end
    end
  end
  object Popup: TTMSFNCPopup
    OnClosePopup = PopupClosed
    OnPopup = PopupOpened
    Left = 320
    Top = 640
  end
end
