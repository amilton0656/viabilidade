inherited Viab_Constru: TViab_Constru
  Caption = 'Viabilidade - Constru'#231#227'o'
  ClientHeight = 263
  ExplicitWidth = 560
  ExplicitHeight = 297
  PixelsPerInch = 96
  TextHeight = 13
  inherited edicao: TPanel
    Height = 243
    ExplicitHeight = 243
    object Panel1: TPanel
      Left = 1
      Top = 1
      Width = 550
      Height = 241
      Align = alClient
      TabOrder = 0
      ExplicitLeft = 2
      ExplicitTop = -4
      object Label1: TLabel
        Left = 50
        Top = 54
        Width = 58
        Height = 13
        Caption = 'Percentual :'
      end
      object Label2: TLabel
        Left = 50
        Top = 119
        Width = 69
        Height = 13
        Caption = 'M'#234's de In'#237'cio :'
      end
      object Label4: TLabel
        Left = 50
        Top = 153
        Width = 36
        Height = 13
        Caption = 'Curva :'
      end
      object InicioConstrucao: TLabel
        Left = 51
        Top = 208
        Width = 235
        Height = 13
        Caption = 'In'#237'cio da Constru'#231#227'o no m'#234's 1 - JUN/2010'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label3: TLabel
        Left = 50
        Top = 86
        Width = 67
        Height = 13
        Caption = 'Custo do m2 :'
      end
      object Look03: TJvDBLookupCombo
        Left = 183
        Top = 149
        Width = 145
        Height = 21
        DataField = 'id_curva'
        DataSource = DS
        LookupField = 'id_curva'
        LookupDisplay = 'descricao'
        LookupSource = Viab_Curvas.DS
        TabOrder = 3
      end
      object DBEdit1: TDBEdit
        Left = 183
        Top = 51
        Width = 98
        Height = 21
        DataField = 'constru_perc'
        DataSource = DS
        TabOrder = 0
      end
      object DBEdit2: TDBEdit
        Left = 183
        Top = 116
        Width = 98
        Height = 21
        DataField = 'constru_inicio'
        DataSource = DS
        TabOrder = 2
      end
      object DBEdit3: TDBEdit
        Left = 183
        Top = 83
        Width = 98
        Height = 21
        DataField = 'custo_m2'
        DataSource = DS
        TabOrder = 1
      end
    end
  end
  inherited barra: TStatusBar
    Top = 243
    ExplicitTop = 243
  end
  inherited qryCadastro: TZQuery
    SQL.Strings = (
      'SELECT * FROM VIAB_constru where id_constru = :id_constru')
    Params = <
      item
        DataType = ftUnknown
        Name = 'id_constru'
        ParamType = ptUnknown
      end>
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'id_constru'
        ParamType = ptUnknown
      end>
    object qryCadastroid_constru: TIntegerField
      FieldName = 'id_constru'
      Required = True
    end
    object qryCadastroconstru_perc: TFloatField
      FieldName = 'constru_perc'
    end
    object qryCadastroconstru_inicio: TIntegerField
      FieldName = 'constru_inicio'
    end
    object qryCadastroid_estudo: TIntegerField
      FieldName = 'id_estudo'
    end
    object qryCadastroid_curva: TIntegerField
      FieldName = 'id_curva'
    end
    object qryCadastroCURVA: TStringField
      FieldKind = fkLookup
      FieldName = 'CURVA'
      LookupDataSet = Viab_Curvas.qryCadastro
      LookupKeyFields = 'id_curva'
      LookupResultField = 'descricao'
      KeyFields = 'id_curva'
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
    object qryCadastrocusto_m2: TFloatField
      FieldName = 'custo_m2'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
  end
end
