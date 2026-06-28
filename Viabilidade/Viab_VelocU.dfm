inherited Viab_Veloc: TViab_Veloc
  Caption = 'Viabilidade - Velocidade de Vendas'
  ClientHeight = 247
  ExplicitWidth = 560
  ExplicitHeight = 281
  PixelsPerInch = 96
  TextHeight = 13
  inherited edicao: TPanel
    Height = 227
    ExplicitHeight = 227
    object Panel1: TPanel
      Left = 1
      Top = 1
      Width = 550
      Height = 225
      Align = alClient
      TabOrder = 0
      object Label1: TLabel
        Left = 62
        Top = 87
        Width = 58
        Height = 13
        Caption = 'Percentual :'
      end
      object Label2: TLabel
        Left = 62
        Top = 119
        Width = 63
        Height = 13
        Caption = 'Quantidade :'
      end
      object Label3: TLabel
        Left = 62
        Top = 151
        Width = 72
        Height = 13
        Caption = 'M'#234's de In'#237'cio : '
      end
      object Label4: TLabel
        Left = 61
        Top = 55
        Width = 72
        Height = 13
        Caption = 'Agrupamento :'
      end
      object Label5: TLabel
        Left = 61
        Top = 183
        Width = 85
        Height = 13
        Caption = 'Tabela de Vendas'
      end
      object ed_Perc: TDBEdit
        Left = 194
        Top = 84
        Width = 98
        Height = 21
        DataField = 'veloc_perc'
        DataSource = DS
        TabOrder = 1
      end
      object DBEdit2: TDBEdit
        Left = 193
        Top = 116
        Width = 98
        Height = 21
        DataField = 'veloc_qtde'
        DataSource = DS
        TabOrder = 2
      end
      object DBEdit3: TDBEdit
        Left = 194
        Top = 148
        Width = 98
        Height = 21
        DataField = 'veloc_inicio'
        DataSource = DS
        TabOrder = 3
      end
      object JvDBLookupCombo1: TJvDBLookupCombo
        Left = 194
        Top = 183
        Width = 97
        Height = 21
        DataField = 'id_paramvendas'
        DataSource = DS
        LookupField = 'id_paramvendas'
        LookupDisplay = 'referencia'
        LookupSource = Viab_ParamVendas.DS
        TabOrder = 4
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
  end
  inherited barra: TStatusBar
    Top = 227
    ExplicitTop = 227
  end
  inherited qryCadastro: TZQuery
    SQL.Strings = (
      'SELECT * FROM VIAB_VELOC where id_veloc = :id_veloc')
    Params = <
      item
        DataType = ftUnknown
        Name = 'id_veloc'
        ParamType = ptUnknown
      end>
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'id_veloc'
        ParamType = ptUnknown
      end>
    object qryCadastroid_veloc: TIntegerField
      FieldName = 'id_veloc'
      Required = True
    end
    object qryCadastroveloc_perc: TFloatField
      FieldName = 'veloc_perc'
    end
    object qryCadastroveloc_qtde: TIntegerField
      FieldName = 'veloc_qtde'
    end
    object qryCadastroveloc_inicio: TIntegerField
      FieldName = 'veloc_inicio'
    end
    object qryCadastroid_estudo: TIntegerField
      FieldName = 'id_estudo'
    end
    object qryCadastroid_veloc_etapa: TIntegerField
      FieldName = 'id_veloc_etapa'
    end
    object qryCadastroid_paramvendas: TIntegerField
      FieldName = 'id_paramvendas'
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
    object qryCadastroagrupamento: TIntegerField
      FieldName = 'agrupamento'
    end
    object qryCadastroTABELA: TStringField
      FieldKind = fkLookup
      FieldName = 'TABELA'
      LookupDataSet = Viab_ParamVendas.qryCadastro
      LookupKeyFields = 'id_paramvendas'
      LookupResultField = 'referencia'
      KeyFields = 'id_paramvendas'
      Size = 10
      Lookup = True
    end
  end
end
