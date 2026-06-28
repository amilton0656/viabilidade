inherited Viab_Config: TViab_Config
  Caption = 'Viabilidade - Configura'#231#227'o'
  ClientHeight = 398
  ClientWidth = 436
  ExplicitWidth = 444
  ExplicitHeight = 432
  PixelsPerInch = 96
  TextHeight = 13
  inherited edicao: TPanel
    Width = 436
    Height = 378
    ExplicitWidth = 436
    ExplicitHeight = 378
    object Label1: TLabel
      Left = 52
      Top = 115
      Width = 34
      Height = 13
      Caption = 'Total : '
    end
    object Label2: TLabel
      Left = 52
      Top = 145
      Width = 64
      Height = 13
      Caption = 'Permutadas :'
    end
    object Label3: TLabel
      Left = 52
      Top = 175
      Width = 68
      Height = 13
      Caption = 'Imobilizadas : '
    end
    object Label4: TLabel
      Left = 52
      Top = 205
      Width = 57
      Height = 13
      Caption = #193'rea Real : '
    end
    object Label5: TLabel
      Left = 52
      Top = 235
      Width = 78
      Height = 13
      Caption = #192'rea Privativa : '
    end
    object Label7: TLabel
      Left = 52
      Top = 85
      Width = 27
      Height = 13
      Caption = 'Tipo :'
    end
    object Label8: TLabel
      Left = 52
      Top = 327
      Width = 90
      Height = 13
      Caption = 'Garagens Extras : '
    end
    object Label9: TLabel
      Left = 52
      Top = 294
      Width = 78
      Height = 13
      Caption = 'Pre'#231'o Fechado :'
    end
    object Label10: TLabel
      Left = 52
      Top = 55
      Width = 72
      Height = 13
      Caption = 'Agrupamento :'
    end
    object Label11: TLabel
      Left = 52
      Top = 265
      Width = 66
      Height = 13
      Caption = 'Valor do m2 : '
    end
    object ck01: TDBCheckBox
      Left = 193
      Top = 294
      Width = 18
      Height = 15
      DataField = 'config_fechado'
      DataSource = DS
      TabOrder = 8
      ValueChecked = '1'
      ValueUnchecked = '0'
    end
    object ck02: TDBCheckBox
      Left = 193
      Top = 325
      Width = 18
      Height = 15
      DataField = 'config_ge'
      DataSource = DS
      TabOrder = 9
      ValueChecked = '1'
      ValueUnchecked = '0'
    end
    object Look03: TJvDBLookupCombo
      Left = 193
      Top = 82
      Width = 145
      Height = 20
      DataField = 'id_tipo'
      DataSource = DS
      LookupField = 'id_tipo'
      LookupDisplay = 'descricao'
      LookupSource = Viab_Tipos.DS
      TabOrder = 1
    end
    object Total: TDBEdit
      Left = 193
      Top = 112
      Width = 98
      Height = 21
      DataField = 'config_qtde_total'
      DataSource = DS
      TabOrder = 2
    end
    object DBEdit2: TDBEdit
      Left = 193
      Top = 142
      Width = 98
      Height = 21
      DataField = 'config_qtde_permu'
      DataSource = DS
      TabOrder = 3
    end
    object DBEdit3: TDBEdit
      Left = 193
      Top = 172
      Width = 98
      Height = 21
      DataField = 'config_qtde_imob'
      DataSource = DS
      TabOrder = 4
    end
    object DBEdit4: TDBEdit
      Left = 193
      Top = 202
      Width = 98
      Height = 21
      DataField = 'config_area_real'
      DataSource = DS
      TabOrder = 5
    end
    object DBEdit5: TDBEdit
      Left = 193
      Top = 232
      Width = 98
      Height = 21
      DataField = 'config_area_priv'
      DataSource = DS
      TabOrder = 6
    end
    object DBEdit6: TDBEdit
      Left = 193
      Top = 262
      Width = 98
      Height = 21
      DataField = 'config_valor_m2'
      DataSource = DS
      TabOrder = 7
    end
    object DBEdit1: TDBEdit
      Left = 193
      Top = 52
      Width = 98
      Height = 21
      DataField = 'agrupamento'
      DataSource = DS
      TabOrder = 0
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
    Top = 378
    Width = 436
    ExplicitTop = 378
    ExplicitWidth = 436
  end
  inherited GroupBox20: TGroupBox
    Left = 356
    ExplicitLeft = 356
  end
  inherited Timer1: TTimer
    Left = 8
    Top = 24
  end
  inherited ImageList1: TImageList
    Left = 56
    Top = 24
  end
  inherited qryCadastro: TZQuery
    SQL.Strings = (
      'select * from viab_config where id_config = :id_config')
    Params = <
      item
        DataType = ftUnknown
        Name = 'id_config'
        ParamType = ptUnknown
      end>
    Left = 120
    Top = 24
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'id_config'
        ParamType = ptUnknown
      end>
    object qryCadastroid_config: TIntegerField
      FieldName = 'id_config'
      Required = True
    end
    object qryCadastroconfig_qtde_total: TFloatField
      FieldName = 'config_qtde_total'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastroconfig_qtde_permu: TFloatField
      FieldName = 'config_qtde_permu'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastroconfig_qtde_imob: TFloatField
      FieldName = 'config_qtde_imob'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastroconfig_area_real: TFloatField
      FieldName = 'config_area_real'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastroconfig_area_priv: TFloatField
      FieldName = 'config_area_priv'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastroconfig_valor_m2: TFloatField
      FieldName = 'config_valor_m2'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastroconfig_fechado: TIntegerField
      FieldName = 'config_fechado'
    end
    object qryCadastroconfig_ge: TIntegerField
      FieldName = 'config_ge'
    end
    object qryCadastroid_estudo: TIntegerField
      FieldName = 'id_estudo'
    end
    object qryCadastroid_tipo: TIntegerField
      FieldName = 'id_tipo'
    end
    object qryCadastroTIPO: TStringField
      FieldKind = fkLookup
      FieldName = 'TIPO'
      LookupDataSet = Viab_Tipos.qryCadastro
      LookupKeyFields = 'id_tipo'
      LookupResultField = 'descricao'
      KeyFields = 'id_tipo'
      Lookup = True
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
    object qryCadastroid_config_etapa: TIntegerField
      FieldName = 'id_config_etapa'
    end
    object qryCadastroagrupamento: TIntegerField
      FieldName = 'agrupamento'
    end
  end
  inherited DS: TDataSource
    Left = 176
    Top = 24
  end
  inherited qryAuxiliar: TZQuery
    Left = 224
    Top = 24
  end
end
