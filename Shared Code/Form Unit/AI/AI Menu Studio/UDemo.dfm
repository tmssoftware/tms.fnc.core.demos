inherited Form1: TForm1
  Caption = 'TMS FNC Core - AI Menu Studio'
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Core / AI'
      end
      inherited DemoTitle: TLabel
        Caption = 'AI Menu Studio'
      end
      inherited DemoDescription: TLabel
        Caption = 'Ask for a change, review the plan, hold to preview, apply or undo; promptable fields and a drop zone'
      end
    end
  end
  inherited SettingsPanel: TPanel
    Width = 300
    inherited LastActionPanel: TPanel
      Visible = False
    end
    object GoalCaption: TLabel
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
      Caption = 'Ask for a change'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object GoalEdit: TEdit
      Left = 14
      Top = 0
      Width = 272
      Height = 30
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      TabOrder = 1
      TextHint = 'a brunch menu, make it vegan, ...'
      OnKeyPress = GoalEditKeyPress
    end
    object PlanRow: TPanel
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
      object PlanButton: TButton
        Left = 0
        Top = 0
        Width = 128
        Height = 32
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 0
        Caption = 'Plan'
        TabOrder = 0
        OnClick = PlanButtonClick
      end
      object CancelButton: TButton
        Left = 136
        Top = 0
        Width = 128
        Height = 32
        Align = alLeft
        Caption = 'Cancel'
        TabOrder = 1
        OnClick = CancelButtonClick
      end
    end
    object StatusText: TLabel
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
      Caption = 'Type what the menu should become and choose Plan. Nothing changes before you accept the plan.'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlTop
      WordWrap = True
    end
    object StyleCaption: TLabel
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
      Caption = 'Style: a value or a phrase'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object AccentRow: TPanel
      Left = 14
      Top = 0
      Width = 272
      Height = 58
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object AccentLabel: TLabel
        Left = 0
        Top = 0
        Width = 64
        Height = 30
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 28
        AutoSize = False
        Caption = 'Accent'
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object AccentEdit: TTMSFNCAIPromptEdit
        Left = 72
        Top = 0
        Width = 200
        Height = 58
        Align = alClient
        TabOrder = 1
        ValueKind = aivkColor
        Context = 'the accent colour of the menu card'
        OnAfterApply = FieldApplied
      end
    end
    object SizeRow: TPanel
      Left = 14
      Top = 0
      Width = 272
      Height = 58
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object SizeLabel: TLabel
        Left = 0
        Top = 0
        Width = 64
        Height = 30
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 28
        AutoSize = False
        Caption = 'Title size'
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object SizeEdit: TTMSFNCAIPromptEdit
        Left = 72
        Top = 0
        Width = 200
        Height = 58
        Align = alClient
        TabOrder = 1
        ValueKind = aivkSize
        Context = 'the font size of the menu title, in points'
        OnAfterApply = FieldApplied
      end
    end
    object TaglineRow: TPanel
      Left = 14
      Top = 0
      Width = 272
      Height = 58
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 4
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object TaglineLabel: TLabel
        Left = 0
        Top = 0
        Width = 64
        Height = 30
        Align = alLeft
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 8
        Margins.Bottom = 28
        AutoSize = False
        Caption = 'Tagline'
        Font.Height = -12
        Font.Name = 'Segoe UI'
        ParentFont = False
        Transparent = True
        Layout = tlCenter
        EllipsisPosition = epEndEllipsis
      end
      object TaglineEdit: TTMSFNCAIPromptEdit
        Left = 72
        Top = 0
        Width = 200
        Height = 58
        Align = alClient
        TabOrder = 1
        ValueKind = aivkText
        Context = 'the tagline under the name of the menu'
        OnAfterApply = FieldApplied
      end
    end
    object DropCaption: TLabel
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
      Caption = 'Drop a file'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object DropZone: TTMSFNCAIDropZone
      Left = 14
      Top = 0
      Width = 272
      Height = 92
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Align = alTop
      TabOrder = 9
      Kinds = [adkCSV, adkImage, adkText]
      OnGetActions = DropZoneGetActions
      OnActionSelected = DropZoneActionSelected
    end
    object SampleButton: TButton
      Left = 14
      Top = 0
      Width = 272
      Height = 30
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      Caption = 'Try the sample CSV'
      TabOrder = 10
      OnClick = SampleButtonClick
    end
  end
  inherited DemoContent: TPanel
    object SideBox: TPanel
      Left = 404
      Top = 0
      Width = 360
      Height = 616
      Align = alRight
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      ShowCaption = False
      object ChoiceCards: TTMSFNCAIChoiceCards
        Left = 0
        Top = 0
        Width = 360
        Height = 250
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 8
        Align = alTop
        TabOrder = 0
        Visible = False
        OnChoice = ChoiceCardsChoice
        OnNoneOfThese = ChoiceCardsNoneOfThese
      end
      object LensBar: TPanel
        Left = 0
        Top = 580
        Width = 360
        Height = 36
        Align = alBottom
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        ShowCaption = False
        object PreviewLens: TTMSFNCAIPreviewLens
          Left = 0
          Top = 4
          Width = 150
          Height = 28
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 8
          Margins.Bottom = 4
          Align = alLeft
          TabOrder = 0
          OnBeginPreview = PreviewLensBeginPreview
          OnEndPreview = PreviewLensEndPreview
        end
        object UndoButton: TButton
          Left = 270
          Top = 2
          Width = 90
          Height = 32
          Align = alRight
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 2
          Margins.Right = 0
          Margins.Bottom = 2
          Caption = 'Undo'
          TabOrder = 1
          OnClick = UndoButtonClick
        end
        object ApplyButton: TButton
          Left = 162
          Top = 2
          Width = 100
          Height = 32
          Align = alRight
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 2
          Margins.Right = 8
          Margins.Bottom = 2
          Caption = 'Apply all'
          TabOrder = 2
          OnClick = ApplyButtonClick
        end
      end
      object PlanView: TTMSFNCAIPlanView
        Left = 0
        Top = 258
        Width = 360
        Height = 314
        Align = alClient
        TabOrder = 2
        Actions = [apvaAccept, apvaSkip, apvaUndo, apvaPreview, apvaDetails]
        OnStepAction = PlanViewStepAction
        OnStepChanged = PlanViewStepChanged
      end
    end
  end
end
