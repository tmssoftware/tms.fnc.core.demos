inherited Form1: TForm1
  Caption = 'TMS FNC Core - SVG Image Collection'
  OnCreate = FormCreate
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Core / Graphics, HTML, PDF and printing'
      end
      inherited DemoTitle: TLabel
        Caption = 'SVG Image Collection'
      end
      inherited DemoDescription: TLabel
        Caption = 'One set of SVG drawings for image lists and menus, sharp in every size (VCL only).'
      end
    end
  end
  inherited SettingsPanel: TPanel
    object ImageCaption: TLabel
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
      Caption = 'Image'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object ImageBox: TListBox
      Left = 14
      Top = 32
      Width = 232
      Height = 162
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      ItemHeight = 20
      Style = lbOwnerDrawFixed
      OnClick = ImageListClick
      OnDrawItem = ImageBoxDrawItem
      TabOrder = 1
    end
    object ColorCaption: TLabel
      Left = 14
      Top = 204
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 10
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Change the color'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object TintComboLabel: TLabel
      Left = 14
      Top = 234
      Width = 232
      Height = 18
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Tint'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object TintCombo: TComboBox
      Left = 14
      Top = 252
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
        'None'
        'Red'
        'Green'
        'Blue')
      OnChange = SettingChange
    end
    object GrayRow: TPanel
      Left = 14
      Top = 286
      Width = 232
      Height = 26
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object GrayCheck: TCheckBox
        Left = 0
        Top = 0
        Width = 24
        Height = 26
        Align = alLeft
        OnClick = SettingChange
        TabOrder = 0
      end
      object GrayLabel: TLabel
        FocusControl = GrayCheck
        Left = 24
        Top = 0
        Width = 208
        Height = 26
        Align = alClient
        AutoSize = False
        Caption = 'Gray'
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
    object OpacityEditLabel: TLabel
      Left = 14
      Top = 316
      Width = 232
      Height = 18
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Opacity (0 to 1)'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object OpacityEdit: TEdit
      Left = 14
      Top = 334
      Width = 232
      Height = 30
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = '1'
      OnChange = SettingChange
      TabOrder = 7
    end
    object AngleEditLabel: TLabel
      Left = 14
      Top = 366
      Width = 232
      Height = 18
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Angle in degrees'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object AngleEdit: TEdit
      Left = 14
      Top = 384
      Width = 232
      Height = 30
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = '0'
      OnChange = SettingChange
      TabOrder = 9
    end
    object SizeEditLabel: TLabel
      Left = 14
      Top = 416
      Width = 232
      Height = 18
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Width and height'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object SizeEdit: TEdit
      Left = 14
      Top = 434
      Width = 232
      Height = 30
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = '96'
      OnChange = SettingChange
      TabOrder = 11
    end
  end
  inherited DemoContent: TPanel
    inherited CodeCard: TPanel
      inherited CodeBox: TPanel
        inherited CodeText: TLabel
          Caption = 'Images.Images[2].TintColor := gcRed;   // TTMSFNCSVGImageCollection'#13#10'VirtualImageList1.ImageCollection := Images;'#13#10'Bitmap := Images.GetBitmap(2, 96, 96);'
        end
      end
    end
    object SizesCard: TPanel
      Left = 0
      Top = 0
      Width = 804
      Height = 188
      Align = alTop
      ShowCaption = False
      Color = clWhite
      object SizesHeader: TPanel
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
        object SizesName: TLabel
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
        object SizesCaption: TLabel
          Left = 0
          Top = 0
          Width = 540
          Height = 35
          Align = alClient
          AutoSize = False
          Caption = 'One drawing in every size'
          Font.Height = -13
          Font.Name = 'Segoe UI Semibold'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
      end
      object SizesPaint: TPaintBox
        Left = 1
        Top = 36
        Width = 802
        Height = 151
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 1
        Margins.Top = 0
        Margins.Right = 1
        Margins.Bottom = 1
        OnPaint = SizesPaintPaint
      end
    end
    object RowsCard: TPanel
      Left = 0
      Top = 200
      Width = 804
      Height = 276
      Align = alClient
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 0
      ShowCaption = False
      Color = clWhite
      object RowsHeader: TPanel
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
        object RowsCaption: TLabel
          Left = 0
          Top = 0
          Width = 780
          Height = 35
          Align = alClient
          AutoSize = False
          Caption = 'The same eight images'
          Font.Height = -13
          Font.Name = 'Segoe UI Semibold'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
      end
      object RowsPaint: TPaintBox
        Left = 1
        Top = 36
        Width = 802
        Height = 239
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 1
        Margins.Top = 0
        Margins.Right = 1
        Margins.Bottom = 1
        OnPaint = RowsPaintPaint
      end
    end
  end
  object Images: TTMSFNCSVGImageCollection
    Left = 320
    Top = 640
  end
  object VirtualImageList1: TVirtualImageList
    Height = 16
    Width = 16
    Left = 368
    Top = 640
  end
end
