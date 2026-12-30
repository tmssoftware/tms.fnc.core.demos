inherited Form1: TForm1
  Caption = 'TMS FNC Core - Images from the Web'
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 15
  inherited DemoHeader: TPanel
    inherited DemoTexts: TPanel
      inherited DemoCrumb: TLabel
        Caption = 'Core / Graphics, HTML, PDF and printing'
      end
      inherited DemoTitle: TLabel
        Caption = 'Images from the Web'
      end
      inherited DemoDescription: TLabel
        Caption = 'Pictures are loaded by their address while the application goes on; a default picture waits.'
      end
    end
  end
  inherited SettingsPanel: TPanel
    object PictureCaption: TLabel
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
      Caption = 'Picture'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object AddressEditLabel: TLabel
      Left = 14
      Top = 42
      Width = 232
      Height = 18
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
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
      Top = 60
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
        '/e1940a1af64a42f9b7a9cf6c1052cd1a4bf6b9ec/Shared%20Code/Business' +
        '%20Logic/Images%20from%20the%20Web/mountain.jpg'
      TabOrder = 2
    end
    object NameEditLabel: TLabel
      Left = 14
      Top = 92
      Width = 232
      Height = 18
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 2
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'Name'
      Font.Height = -12
      Font.Name = 'Segoe UI'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object NameEdit: TEdit
      Left = 14
      Top = 110
      Width = 232
      Height = 30
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      Text = 'Mountain'
      TabOrder = 4
    end
    object AddRow: TPanel
      Left = 14
      Top = 140
      Width = 232
      Height = 32
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object AddButton: TButton
        Left = 0
        Top = 0
        Width = 232
        Height = 32
        Align = alClient
        Caption = 'Add'
        TabOrder = 0
        OnClick = AddClick
      end
    end
    object LoadingCaption: TLabel
      Left = 14
      Top = 188
      Width = 232
      Height = 22
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 16
      Margins.Right = 14
      Margins.Bottom = 0
      AutoSize = False
      Caption = 'While loading'
      Font.Height = -13
      Font.Name = 'Segoe UI Semibold'
      ParentFont = False
      Transparent = True
      Layout = tlCenter
      EllipsisPosition = epEndEllipsis
    end
    object DefaultRow: TPanel
      Left = 14
      Top = 218
      Width = 232
      Height = 26
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object DefaultCheck: TCheckBox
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
      object DefaultLabel: TLabel
        FocusControl = DefaultCheck
        Left = 24
        Top = 0
        Width = 208
        Height = 26
        Align = alClient
        AutoSize = False
        Caption = 'Show the default picture'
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
    object ProgressRow: TPanel
      Left = 14
      Top = 244
      Width = 232
      Height = 26
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 0
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object ProgressCheck: TCheckBox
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
      object ProgressLabel: TLabel
        FocusControl = ProgressCheck
        Left = 24
        Top = 0
        Width = 208
        Height = 26
        Align = alClient
        AutoSize = False
        Caption = 'Show the progress'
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
    object ReloadRow: TPanel
      Left = 14
      Top = 278
      Width = 232
      Height = 30
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 14
      Margins.Top = 8
      Margins.Right = 14
      Margins.Bottom = 0
      ShowCaption = False
      object ReloadButton: TButton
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
        Caption = 'Load again'
        TabOrder = 0
        OnClick = ReloadClick
      end
      object ClearButton: TButton
        Left = 120
        Top = 0
        Width = 112
        Height = 30
        Align = alLeft
        Caption = 'Clear'
        TabOrder = 1
        OnClick = ClearClick
      end
    end
  end
  inherited DemoContent: TPanel
    inherited CodeCard: TPanel
      inherited CodeBox: TPanel
        inherited CodeText: TLabel
          Caption = 'Images.AddFromURL(''https://www.example.com/lake.jpg'', ''Lake'');'#13#10'Images.OnDownloadProgress := ShowProgress;'#13#10'Picture1.Picture.Assign(Images.FindBitmap(''Lake''));   // in OnDownloadComplete'
        end
      end
    end
    object Card1: TPanel
      Left = 0
      Top = 0
      Width = 260
      Height = 232
      ShowCaption = False
      Color = clWhite
      object Picture1: TImage
        Left = 1
        Top = 1
        Width = 258
        Height = 178
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 1
        Margins.Top = 1
        Margins.Right = 1
        Margins.Bottom = 0
        Center = True
        Proportional = True
        Stretch = True
      end
      object Footer1: TPanel
        Left = 10
        Top = 178
        Width = 240
        Height = 52
        Align = alBottom
        AlignWithMargins = True
        Margins.Left = 10
        Margins.Top = 0
        Margins.Right = 10
        Margins.Bottom = 2
        ShowCaption = False
        object Name1: TLabel
          ShowAccelChar = False
          Left = 0
          Top = 4
          Width = 240
          Height = 20
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          AutoSize = False
          Caption = ''
          Font.Height = -13
          Font.Name = 'Segoe UI Semibold'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object StateRow1: TPanel
          Left = 0
          Top = 24
          Width = 240
          Height = 28
          Align = alClient
          ShowCaption = False
          object State1: TLabel
            Left = 0
            Top = 0
            Width = 110
            Height = 28
            Align = alLeft
            AutoSize = False
            Caption = ''
            Font.Height = -12
            Font.Name = 'Segoe UI'
            ParentFont = False
            Transparent = True
            Layout = tlCenter
            EllipsisPosition = epEndEllipsis
          end
          object Bar1: TProgressBar
            Left = 116
            Top = 8
            Width = 124
            Height = 10
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 6
            Margins.Top = 9
            Margins.Right = 0
            Margins.Bottom = 9
            Visible = False
          end
        end
      end
    end
    object Card2: TPanel
      Left = 272
      Top = 0
      Width = 260
      Height = 232
      ShowCaption = False
      Color = clWhite
      object Picture2: TImage
        Left = 1
        Top = 1
        Width = 258
        Height = 178
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 1
        Margins.Top = 1
        Margins.Right = 1
        Margins.Bottom = 0
        Center = True
        Proportional = True
        Stretch = True
      end
      object Footer2: TPanel
        Left = 10
        Top = 178
        Width = 240
        Height = 52
        Align = alBottom
        AlignWithMargins = True
        Margins.Left = 10
        Margins.Top = 0
        Margins.Right = 10
        Margins.Bottom = 2
        ShowCaption = False
        object Name2: TLabel
          ShowAccelChar = False
          Left = 0
          Top = 4
          Width = 240
          Height = 20
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          AutoSize = False
          Caption = ''
          Font.Height = -13
          Font.Name = 'Segoe UI Semibold'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object StateRow2: TPanel
          Left = 0
          Top = 24
          Width = 240
          Height = 28
          Align = alClient
          ShowCaption = False
          object State2: TLabel
            Left = 0
            Top = 0
            Width = 110
            Height = 28
            Align = alLeft
            AutoSize = False
            Caption = ''
            Font.Height = -12
            Font.Name = 'Segoe UI'
            ParentFont = False
            Transparent = True
            Layout = tlCenter
            EllipsisPosition = epEndEllipsis
          end
          object Bar2: TProgressBar
            Left = 116
            Top = 8
            Width = 124
            Height = 10
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 6
            Margins.Top = 9
            Margins.Right = 0
            Margins.Bottom = 9
            Visible = False
          end
        end
      end
    end
    object Card3: TPanel
      Left = 544
      Top = 0
      Width = 260
      Height = 232
      ShowCaption = False
      Color = clWhite
      object Picture3: TImage
        Left = 1
        Top = 1
        Width = 258
        Height = 178
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 1
        Margins.Top = 1
        Margins.Right = 1
        Margins.Bottom = 0
        Center = True
        Proportional = True
        Stretch = True
      end
      object Footer3: TPanel
        Left = 10
        Top = 178
        Width = 240
        Height = 52
        Align = alBottom
        AlignWithMargins = True
        Margins.Left = 10
        Margins.Top = 0
        Margins.Right = 10
        Margins.Bottom = 2
        ShowCaption = False
        object Name3: TLabel
          ShowAccelChar = False
          Left = 0
          Top = 4
          Width = 240
          Height = 20
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          AutoSize = False
          Caption = ''
          Font.Height = -13
          Font.Name = 'Segoe UI Semibold'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object StateRow3: TPanel
          Left = 0
          Top = 24
          Width = 240
          Height = 28
          Align = alClient
          ShowCaption = False
          object State3: TLabel
            Left = 0
            Top = 0
            Width = 110
            Height = 28
            Align = alLeft
            AutoSize = False
            Caption = ''
            Font.Height = -12
            Font.Name = 'Segoe UI'
            ParentFont = False
            Transparent = True
            Layout = tlCenter
            EllipsisPosition = epEndEllipsis
          end
          object Bar3: TProgressBar
            Left = 116
            Top = 8
            Width = 124
            Height = 10
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 6
            Margins.Top = 9
            Margins.Right = 0
            Margins.Bottom = 9
            Visible = False
          end
        end
      end
    end
    object Card4: TPanel
      Left = 0
      Top = 238
      Width = 260
      Height = 232
      ShowCaption = False
      Color = clWhite
      object Picture4: TImage
        Left = 1
        Top = 1
        Width = 258
        Height = 178
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 1
        Margins.Top = 1
        Margins.Right = 1
        Margins.Bottom = 0
        Center = True
        Proportional = True
        Stretch = True
      end
      object Footer4: TPanel
        Left = 10
        Top = 178
        Width = 240
        Height = 52
        Align = alBottom
        AlignWithMargins = True
        Margins.Left = 10
        Margins.Top = 0
        Margins.Right = 10
        Margins.Bottom = 2
        ShowCaption = False
        object Name4: TLabel
          ShowAccelChar = False
          Left = 0
          Top = 4
          Width = 240
          Height = 20
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          AutoSize = False
          Caption = ''
          Font.Height = -13
          Font.Name = 'Segoe UI Semibold'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object StateRow4: TPanel
          Left = 0
          Top = 24
          Width = 240
          Height = 28
          Align = alClient
          ShowCaption = False
          object State4: TLabel
            Left = 0
            Top = 0
            Width = 110
            Height = 28
            Align = alLeft
            AutoSize = False
            Caption = ''
            Font.Height = -12
            Font.Name = 'Segoe UI'
            ParentFont = False
            Transparent = True
            Layout = tlCenter
            EllipsisPosition = epEndEllipsis
          end
          object Bar4: TProgressBar
            Left = 116
            Top = 8
            Width = 124
            Height = 10
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 6
            Margins.Top = 9
            Margins.Right = 0
            Margins.Bottom = 9
            Visible = False
          end
        end
      end
    end
    object Card5: TPanel
      Left = 272
      Top = 238
      Width = 260
      Height = 232
      ShowCaption = False
      Color = clWhite
      object Picture5: TImage
        Left = 1
        Top = 1
        Width = 258
        Height = 178
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 1
        Margins.Top = 1
        Margins.Right = 1
        Margins.Bottom = 0
        Center = True
        Proportional = True
        Stretch = True
      end
      object Footer5: TPanel
        Left = 10
        Top = 178
        Width = 240
        Height = 52
        Align = alBottom
        AlignWithMargins = True
        Margins.Left = 10
        Margins.Top = 0
        Margins.Right = 10
        Margins.Bottom = 2
        ShowCaption = False
        object Name5: TLabel
          ShowAccelChar = False
          Left = 0
          Top = 4
          Width = 240
          Height = 20
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          AutoSize = False
          Caption = ''
          Font.Height = -13
          Font.Name = 'Segoe UI Semibold'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object StateRow5: TPanel
          Left = 0
          Top = 24
          Width = 240
          Height = 28
          Align = alClient
          ShowCaption = False
          object State5: TLabel
            Left = 0
            Top = 0
            Width = 110
            Height = 28
            Align = alLeft
            AutoSize = False
            Caption = ''
            Font.Height = -12
            Font.Name = 'Segoe UI'
            ParentFont = False
            Transparent = True
            Layout = tlCenter
            EllipsisPosition = epEndEllipsis
          end
          object Bar5: TProgressBar
            Left = 116
            Top = 8
            Width = 124
            Height = 10
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 6
            Margins.Top = 9
            Margins.Right = 0
            Margins.Bottom = 9
            Visible = False
          end
        end
      end
    end
    object Card6: TPanel
      Left = 544
      Top = 238
      Width = 260
      Height = 232
      ShowCaption = False
      Color = clWhite
      object Picture6: TImage
        Left = 1
        Top = 1
        Width = 258
        Height = 178
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 1
        Margins.Top = 1
        Margins.Right = 1
        Margins.Bottom = 0
        Center = True
        Proportional = True
        Stretch = True
      end
      object Footer6: TPanel
        Left = 10
        Top = 178
        Width = 240
        Height = 52
        Align = alBottom
        AlignWithMargins = True
        Margins.Left = 10
        Margins.Top = 0
        Margins.Right = 10
        Margins.Bottom = 2
        ShowCaption = False
        object Name6: TLabel
          ShowAccelChar = False
          Left = 0
          Top = 4
          Width = 240
          Height = 20
          Align = alTop
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          AutoSize = False
          Caption = ''
          Font.Height = -13
          Font.Name = 'Segoe UI Semibold'
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          EllipsisPosition = epEndEllipsis
        end
        object StateRow6: TPanel
          Left = 0
          Top = 24
          Width = 240
          Height = 28
          Align = alClient
          ShowCaption = False
          object State6: TLabel
            Left = 0
            Top = 0
            Width = 110
            Height = 28
            Align = alLeft
            AutoSize = False
            Caption = ''
            Font.Height = -12
            Font.Name = 'Segoe UI'
            ParentFont = False
            Transparent = True
            Layout = tlCenter
            EllipsisPosition = epEndEllipsis
          end
          object Bar6: TProgressBar
            Left = 116
            Top = 8
            Width = 124
            Height = 10
            Align = alClient
            AlignWithMargins = True
            Margins.Left = 6
            Margins.Top = 9
            Margins.Right = 0
            Margins.Bottom = 9
            Visible = False
          end
        end
      end
    end
  end
end
