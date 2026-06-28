inherited Viab_Distribuicao: TViab_Distribuicao
  Caption = 'Viabilidade - Distribui'#231#227'o dos Custos'
  ClientHeight = 256
  ExplicitWidth = 560
  ExplicitHeight = 290
  PixelsPerInch = 96
  TextHeight = 13
  inherited edicao: TPanel
    Height = 236
    ExplicitHeight = 236
    object Panel1: TPanel
      Left = 1
      Top = 1
      Width = 550
      Height = 234
      Align = alClient
      TabOrder = 0
      object Label1: TLabel
        Left = 52
        Top = 88
        Width = 58
        Height = 13
        Caption = 'Percentual :'
      end
      object Label2: TLabel
        Left = 52
        Top = 120
        Width = 63
        Height = 13
        Caption = 'Quantidade :'
      end
      object Label3: TLabel
        Left = 52
        Top = 152
        Width = 59
        Height = 13
        Caption = 'M'#234's Inicial : '
      end
      object Label6: TLabel
        Left = 52
        Top = 56
        Width = 35
        Height = 13
        Caption = 'Custo :'
      end
      object Look01: TJvDBLookupCombo
        Left = 185
        Top = 52
        Width = 216
        Height = 21
        DataField = 'id_custo'
        DataSource = DS
        LookupField = 'id_custo'
        LookupDisplay = 'descricao'
        LookupSource = dsCustos
        TabOrder = 0
        OnChange = Look01Change
      end
      object DBEdit6: TDBEdit
        Left = 185
        Top = 84
        Width = 98
        Height = 21
        DataField = 'CUSTO_PERC'
        DataSource = DS
        TabOrder = 1
      end
      object DBEdit1: TDBEdit
        Left = 185
        Top = 116
        Width = 98
        Height = 21
        DataField = 'CUSTO_QTDE'
        DataSource = DS
        TabOrder = 2
      end
      object DBEdit2: TDBEdit
        Left = 185
        Top = 149
        Width = 98
        Height = 21
        DataField = 'CUSTO_INICIO'
        DataSource = DS
        TabOrder = 3
      end
    end
  end
  inherited barra: TStatusBar
    Top = 236
    ExplicitTop = 236
  end
  inherited qryCadastro: TZQuery
    SQL.Strings = (
      
        'select * from viab_distribuicao where id_viab_custo = :id_viab_c' +
        'usto')
    Params = <
      item
        DataType = ftUnknown
        Name = 'id_viab_custo'
        ParamType = ptUnknown
      end>
    Left = 440
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'id_viab_custo'
        ParamType = ptUnknown
      end>
    object qryCadastroid_viab_custo: TIntegerField
      FieldName = 'id_viab_custo'
      Required = True
    end
    object qryCadastrocusto_perc: TFloatField
      FieldName = 'custo_perc'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastrocusto_qtde: TIntegerField
      FieldName = 'custo_qtde'
    end
    object qryCadastrocusto_inicio: TIntegerField
      FieldName = 'custo_inicio'
    end
    object qryCadastroid_estudo: TIntegerField
      FieldName = 'id_estudo'
    end
    object qryCadastroid_custo: TIntegerField
      FieldName = 'id_custo'
    end
    object qryCadastroCUSTO: TStringField
      FieldKind = fkLookup
      FieldName = 'CUSTO'
      LookupDataSet = qryCustos
      LookupKeyFields = 'id_custo'
      LookupResultField = 'descricao'
      KeyFields = 'id_custo'
      Size = 40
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
  end
  inherited DS: TDataSource
    Left = 472
  end
  inherited qryAuxiliar: TZQuery
    SQL.Strings = (
      '')
    Left = 512
  end
  object dsCustos: TDataSource
    DataSet = qryCustos
    Left = 352
    Top = 48
  end
  object qryCustos: TZQuery
    Connection = DM.ZConnection
    SQL.Strings = (
      'select * from viab_custos where distrib = 1 order by descricao')
    Params = <>
    Left = 512
    Top = 80
  end
end
