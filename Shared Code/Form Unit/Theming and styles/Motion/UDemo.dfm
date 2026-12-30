inherited Form1: TForm1
  Caption = 'TMS FNC Core - Motion'
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Core / Theming and styles'
      end
      inherited DemoTitle: TLabel
        Caption = 'Motion'
      end
      inherited DemoDescription: TLabel
        Caption = 'The animations of the theme engine, for your own controls: from A to B in four ways.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    object MovementCaption: TLabel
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
      Caption = 'Movement'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object WayComboLabel: TLabel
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
      Caption = 'Way'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object WayCombo: TComboBox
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
        'All together'
        'Eased'
        'Standard spring'
        'Expressive spring'
        'Snappy spring')
      OnChange = SettingChange
    end
    object RoleComboLabel: TLabel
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
      Caption = 'What moves'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object RoleCombo: TComboBox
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
      Style = csDropDownList
      ItemIndex = 0
      TabOrder = 4
      Items.Strings = (
        'Enter'
        'Exit'
        'Expand'
        'Reorder')
      OnChange = SettingChange
    end
    object ChangeComboLabel: TLabel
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
      Caption = 'Changes'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object ChangeCombo: TComboBox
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
      Style = csDropDownList
      ItemIndex = 0
      TabOrder = 6
      Items.Strings = (
        'Place'
        'Color')
      OnChange = SettingChange
    end
    object SpeedEditLabel: TLabel
      Left = 14
      Top = 184
      Width = 232
      Height = 18
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Speed'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object SpeedEdit: TEdit
      Left = 14
      Top = 202
      Width = 232
      Height = 30
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = '1.0'
      OnChange = SettingChange
      TabOrder = 8
    end
    object PlayRow: TPanel
      Left = 14
      Top = 232
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object PlayButton: TButton
        Left = 0
        Top = 0
        Width = 232
        Height = 32
        Align = alClient
        Caption = 'Play'
        TabOrder = 0
        OnClick = PlayClick
      end
    end
    object QuietCaption: TLabel
      Left = 14
      Top = 272
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 16
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'People who want no movement'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object FollowRow: TPanel
      Left = 14
      Top = 298
      Width = 232
      Height = 26
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object FollowCheck: TCheckBox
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
      object FollowLabel: TLabel
        FocusControl = FollowCheck
        Left = 24
        Top = 0
        Width = 208
        Height = 26
        Align = alClient
        AutoSize = False
        Caption = 'Follow the system setting'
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
    object OffRow: TPanel
      Left = 14
      Top = 324
      Width = 232
      Height = 26
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object OffCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 24
        Height = 26
        Align = alLeft
        OnClick = SettingChange
        TabOrder = 0
      end
      object OffLabel: TLabel
        FocusControl = OffCheck
        Left = 24
        Top = 0
        Width = 208
        Height = 26
        Align = alClient
        AutoSize = False
        Caption = 'Turn all movement off'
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
  end
  inherited DemoContent: TPanel
    inherited CodeCard: TPanel
      inherited CodeBox: TPanel
        inherited CodeText: TLabel
          Caption = 'Spec := TTMSFNCMotion.Timing(mosSpringExpressive, morEnter, mokSpatial, TTMSFNCMotion.Instant);'#13#10'TTMSFNCMotion.Animate(Self, 1, Spec, 0, 100, StepBox, BoxDone);'
        end
      end
    end
    object CurveCard: TPanel
      Left = 0
      Top = 0
      Width = 804
      Height = 322
      Align = alClient
      ShowCaption = False
      Color = clWhite
      object CurvePaint: TPaintBox
        Left = 1
        Top = 1
        Width = 802
        Height = 320
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 1
        Margins.Top = 1
        Margins.Right = 1
        Margins.Bottom = 1
        OnPaint = CurvePaintPaint
      end
    end
    object TrackCard: TPanel
      Left = 0
      Top = 334
      Width = 804
      Height = 142
      Align = alBottom
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 0
      ShowCaption = False
      Color = clWhite
      object TrackPaint: TPaintBox
        Left = 1
        Top = 1
        Width = 802
        Height = 140
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 1
        Margins.Top = 1
        Margins.Right = 1
        Margins.Bottom = 1
        OnPaint = TrackPaintPaint
      end
    end
  end
end
