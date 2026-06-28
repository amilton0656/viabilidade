inherited Viab_Curvas_Meses: TViab_Curvas_Meses
  Caption = 'Curva - Meses'
  ClientWidth = 436
  ExplicitWidth = 444
  PixelsPerInch = 96
  TextHeight = 13
  inherited edicao: TPanel
    Width = 436
    ExplicitWidth = 436
    object Label1: TLabel
      Left = 15
      Top = 160
      Width = 26
      Height = 13
      Caption = 'M'#234's :'
      FocusControl = ed_Mes
    end
    object Label2: TLabel
      Left = 15
      Top = 208
      Width = 58
      Height = 13
      Caption = 'Percentual :'
      FocusControl = DBEdit2
    end
    object totalx: TLabel
      Left = 103
      Top = 313
      Width = 7
      Height = 25
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -21
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object GRID: TDBGrid
      Left = 242
      Top = 35
      Width = 175
      Height = 417
      DataSource = DS
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Tahoma'
      TitleFont.Style = []
      OnDrawColumnCell = GRIDDrawColumnCell
      Columns = <
        item
          Expanded = False
          FieldName = 'id_curva_mes'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'curva_mes'
          Title.Caption = 'M'#234's'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'curva_perc'
          Title.Caption = 'Percentual'
          Width = 74
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'id_curva'
          Visible = False
        end>
    end
    object GroupBox1: TGroupBox
      Left = 15
      Top = 35
      Width = 213
      Height = 86
      Caption = ' Curva '
      TabOrder = 1
      object DBText1: TDBText
        Left = 15
        Top = 40
        Width = 154
        Height = 17
        DataField = 'DESCRICAO'
        DataSource = Viab_Curvas.DS
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object ed_Mes: TDBEdit
      Left = 103
      Top = 157
      Width = 125
      Height = 21
      DataField = 'curva_mes'
      DataSource = DS
      TabOrder = 2
      OnKeyPress = ed_MesKeyPress
    end
    object DBEdit2: TDBEdit
      Left = 103
      Top = 205
      Width = 125
      Height = 21
      DataField = 'curva_perc'
      DataSource = DS
      TabOrder = 3
      OnKeyPress = DBEdit2KeyPress
    end
    object Button1: TButton
      Left = 103
      Top = 256
      Width = 75
      Height = 25
      Caption = 'Salvar'
      TabOrder = 4
      OnClick = Button1Click
    end
  end
  inherited CoolBar1: TCoolBar
    Width = 358
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        Width = 354
      end>
    ExplicitWidth = 358
    inherited ToolBar1: TToolBar
      Width = 341
      ExplicitWidth = 341
    end
  end
  inherited barra: TStatusBar
    Width = 436
    ExplicitWidth = 436
  end
  inherited GroupBox20: TGroupBox
    Left = 356
    ExplicitLeft = 356
  end
  inherited Timer1: TTimer
    Left = 88
    Top = 368
  end
  inherited ImageList1: TImageList
    Left = 136
    Top = 368
  end
  inherited qryCadastro: TZQuery
    SQL.Strings = (
      'select * from viab_curvas_meses where id_curva = :id_curva')
    Params = <
      item
        DataType = ftUnknown
        Name = 'id_curva'
        ParamType = ptUnknown
      end>
    Left = 88
    Top = 416
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'id_curva'
        ParamType = ptUnknown
      end>
    object qryCadastroid_curva_mes: TIntegerField
      FieldName = 'id_curva_mes'
      Required = True
    end
    object qryCadastrocurva_mes: TIntegerField
      FieldName = 'curva_mes'
    end
    object qryCadastrocurva_perc: TFloatField
      FieldName = 'curva_perc'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastroid_curva: TIntegerField
      FieldName = 'id_curva'
    end
    object qryCadastrousu_inc_usuario: TIntegerField
      FieldName = 'usu_inc_usuario'
    end
    object qryCadastrousu_inc_data: TDateField
      FieldName = 'usu_inc_data'
    end
    object qryCadastrousu_inc_hora: TTimeField
      FieldName = 'usu_inc_hora'
    end
    object qryCadastrousu_alt_usuario: TIntegerField
      FieldName = 'usu_alt_usuario'
    end
    object qryCadastrousu_alt_data: TDateField
      FieldName = 'usu_alt_data'
    end
    object qryCadastrousu_alt_hora: TTimeField
      FieldName = 'usu_alt_hora'
    end
  end
  inherited DS: TDataSource
    Left = 144
    Top = 416
  end
  inherited qryAuxiliar: TZQuery
    Left = 192
    Top = 416
  end
end
