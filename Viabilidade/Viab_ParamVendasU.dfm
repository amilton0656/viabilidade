inherited Viab_ParamVendas: TViab_ParamVendas
  Caption = 'Par'#226'metros da Tabela de Vendas'
  ClientHeight = 624
  ClientWidth = 674
  ExplicitTop = -80
  ExplicitWidth = 682
  ExplicitHeight = 658
  PixelsPerInch = 96
  TextHeight = 13
  inherited edicao: TPanel
    Width = 674
    Height = 604
    ExplicitWidth = 674
    ExplicitHeight = 604
    object Label1: TLabel
      Left = 25
      Top = 45
      Width = 62
      Height = 13
      Caption = 'Refer'#234'ncia : '
    end
    object Label3: TLabel
      Left = 25
      Top = 81
      Width = 24
      Height = 13
      Caption = 'Ato :'
    end
    object Label7: TLabel
      Left = 25
      Top = 141
      Width = 47
      Height = 13
      Caption = 'Parcelas :'
    end
    object Label11: TLabel
      Left = 25
      Top = 200
      Width = 50
      Height = 13
      Caption = 'Refor'#231'os :'
    end
    object Label15: TLabel
      Left = 25
      Top = 259
      Width = 43
      Height = 13
      Caption = 'Chaves :'
    end
    object Label17: TLabel
      Left = 25
      Top = 318
      Width = 69
      Height = 13
      Caption = 'Financiamento'
    end
    object Label21: TLabel
      Left = 25
      Top = 335
      Width = 55
      Height = 13
      Caption = '(Parcelas) :'
    end
    object Label25: TLabel
      Left = 25
      Top = 377
      Width = 69
      Height = 13
      Caption = 'Financiamento'
    end
    object Label26: TLabel
      Left = 25
      Top = 396
      Width = 58
      Height = 13
      Caption = '(Refor'#231'os) :'
    end
    object Label33: TLabel
      Left = 25
      Top = 437
      Width = 63
      Height = 13
      Caption = 'Percentuais :'
    end
    object Label6: TLabel
      Left = 24
      Top = 532
      Width = 64
      Height = 13
      Caption = 'Simulador da '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label24: TLabel
      Left = 24
      Top = 551
      Width = 47
      Height = 13
      Caption = 'Tabela de'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label30: TLabel
      Left = 24
      Top = 570
      Width = 42
      Height = 13
      Caption = 'Vendas :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label35: TLabel
      Left = 480
      Top = 487
      Width = 42
      Height = 13
      Caption = 'Pre'#231'o de'
    end
    object Label36: TLabel
      Left = 480
      Top = 501
      Width = 37
      Height = 13
      Caption = 'Venda :'
    end
    object Label2: TLabel
      Left = 329
      Top = 45
      Width = 53
      Height = 13
      Caption = 'Descricao :'
    end
    object Label32: TLabel
      Left = 24
      Top = 486
      Width = 35
      Height = 13
      Caption = 'Tipo de'
    end
    object Label34: TLabel
      Left = 24
      Top = 500
      Width = 79
      Height = 13
      Caption = 'Financiamento : '
    end
    object DBEdit1: TDBEdit
      Left = 110
      Top = 44
      Width = 70
      Height = 21
      CharCase = ecUpperCase
      Color = clSilver
      DataField = 'referencia'
      DataSource = DS
      TabOrder = 0
    end
    object GroupBox1: TGroupBox
      Left = 110
      Top = 71
      Width = 550
      Height = 60
      TabOrder = 2
      object Label4: TLabel
        Left = 26
        Top = 10
        Width = 61
        Height = 13
        Caption = 'Percentual  :'
        FocusControl = ato_perc
      end
      object Label5: TLabel
        Left = 219
        Top = 10
        Width = 124
        Height = 13
        Caption = 'Quantidade de Parcelas : '
        FocusControl = DBEdit4
      end
      object ato_perc: TDBEdit
        Left = 23
        Top = 29
        Width = 134
        Height = 21
        DataField = 'ato_perc'
        DataSource = DS
        TabOrder = 0
        OnKeyUp = ato_percKeyUp
      end
      object DBEdit4: TDBEdit
        Left = 219
        Top = 29
        Width = 134
        Height = 21
        DataField = 'ato_qtde'
        DataSource = DS
        TabOrder = 1
      end
    end
    object GroupBox2: TGroupBox
      Left = 110
      Top = 130
      Width = 550
      Height = 60
      TabOrder = 3
      object Label8: TLabel
        Left = 26
        Top = 9
        Width = 61
        Height = 13
        Caption = 'Percentual  :'
      end
      object Label9: TLabel
        Left = 219
        Top = 9
        Width = 124
        Height = 13
        Caption = 'Quantidade de Parcelas : '
      end
      object Label10: TLabel
        Left = 403
        Top = 9
        Width = 83
        Height = 13
        Caption = 'Meses ap'#243's Ato :'
        FocusControl = DBEdit7
      end
      object parc_perc: TDBEdit
        Left = 23
        Top = 28
        Width = 134
        Height = 21
        DataField = 'parc_perc'
        DataSource = DS
        TabOrder = 0
        OnKeyUp = parc_percKeyUp
      end
      object DBEdit6: TDBEdit
        Left = 219
        Top = 28
        Width = 134
        Height = 21
        DataField = 'parc_qtde'
        DataSource = DS
        TabOrder = 1
      end
      object DBEdit7: TDBEdit
        Left = 403
        Top = 28
        Width = 134
        Height = 21
        DataField = 'parc_apos'
        DataSource = DS
        TabOrder = 2
      end
    end
    object GroupBox3: TGroupBox
      Left = 110
      Top = 189
      Width = 550
      Height = 60
      TabOrder = 4
      object Label12: TLabel
        Left = 26
        Top = 9
        Width = 61
        Height = 13
        Caption = 'Percentual  :'
      end
      object Label13: TLabel
        Left = 219
        Top = 9
        Width = 124
        Height = 13
        Caption = 'Quantidade de Parcelas : '
      end
      object Label14: TLabel
        Left = 403
        Top = 9
        Width = 120
        Height = 13
        Caption = 'Periodicidade em meses :'
        FocusControl = DBEdit10
      end
      object ref_perc: TDBEdit
        Left = 23
        Top = 28
        Width = 134
        Height = 21
        DataField = 'ref_perc'
        DataSource = DS
        TabOrder = 0
        OnKeyUp = ref_percKeyUp
      end
      object DBEdit9: TDBEdit
        Left = 219
        Top = 28
        Width = 134
        Height = 21
        DataField = 'ref_qtde'
        DataSource = DS
        TabOrder = 1
      end
      object DBEdit10: TDBEdit
        Left = 403
        Top = 28
        Width = 134
        Height = 21
        DataField = 'ref_interv'
        DataSource = DS
        TabOrder = 2
      end
    end
    object GroupBox4: TGroupBox
      Left = 110
      Top = 248
      Width = 550
      Height = 60
      TabOrder = 5
      object Label16: TLabel
        Left = 26
        Top = 9
        Width = 61
        Height = 13
        Caption = 'Percentual  :'
      end
      object cha_perc: TDBEdit
        Left = 23
        Top = 28
        Width = 134
        Height = 21
        DataField = 'cha_perc'
        DataSource = DS
        TabOrder = 0
        OnKeyUp = cha_percKeyUp
      end
    end
    object GroupBox5: TGroupBox
      Left = 110
      Top = 307
      Width = 550
      Height = 60
      TabOrder = 6
      object Label18: TLabel
        Left = 26
        Top = 9
        Width = 61
        Height = 13
        Caption = 'Percentual  :'
      end
      object Label19: TLabel
        Left = 219
        Top = 9
        Width = 124
        Height = 13
        Caption = 'Quantidade de Parcelas : '
      end
      object Label20: TLabel
        Left = 403
        Top = 9
        Width = 102
        Height = 13
        Caption = 'Meses ap'#243's Chaves :'
        FocusControl = DBEdit14
      end
      object fin1_perc: TDBEdit
        Left = 23
        Top = 28
        Width = 134
        Height = 21
        DataField = 'fin_parc_perc'
        DataSource = DS
        TabOrder = 0
        OnKeyUp = fin1_percKeyUp
      end
      object DBEdit13: TDBEdit
        Left = 219
        Top = 28
        Width = 134
        Height = 21
        DataField = 'fin_parc_qtde'
        DataSource = DS
        TabOrder = 1
      end
      object DBEdit14: TDBEdit
        Left = 403
        Top = 28
        Width = 134
        Height = 21
        DataField = 'fin_parc_apos'
        DataSource = DS
        TabOrder = 2
      end
    end
    object GroupBox6: TGroupBox
      Left = 110
      Top = 366
      Width = 550
      Height = 60
      TabOrder = 7
      object Label22: TLabel
        Left = 26
        Top = 9
        Width = 61
        Height = 13
        Caption = 'Percentual  :'
      end
      object Label23: TLabel
        Left = 219
        Top = 9
        Width = 124
        Height = 13
        Caption = 'Quantidade de Parcelas : '
      end
      object Label27: TLabel
        Left = 403
        Top = 9
        Width = 73
        Height = 13
        Caption = 'Periodicidade : '
        FocusControl = DBEdit14
      end
      object fin2_perc: TDBEdit
        Left = 23
        Top = 28
        Width = 134
        Height = 21
        DataField = 'fin_ref_perc'
        DataSource = DS
        TabOrder = 0
        OnKeyUp = fin2_percKeyUp
      end
      object DBEdit16: TDBEdit
        Left = 219
        Top = 28
        Width = 134
        Height = 21
        DataField = 'fin_ref_qtde'
        DataSource = DS
        TabOrder = 1
      end
      object DBEdit17: TDBEdit
        Left = 403
        Top = 28
        Width = 134
        Height = 21
        DataField = 'fin_ref_interv'
        DataSource = DS
        TabOrder = 2
      end
    end
    object GroupBox7: TGroupBox
      Left = 110
      Top = 425
      Width = 550
      Height = 56
      TabOrder = 8
      object totalx: TLabel
        Left = 480
        Top = 20
        Width = 60
        Height = 16
        Alignment = taRightJustify
        Caption = '000,0000'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label28: TLabel
        Left = 13
        Top = 20
        Width = 57
        Height = 13
        Caption = 'Poupan'#231'a : '
      end
      object Label29: TLabel
        Left = 193
        Top = 21
        Width = 79
        Height = 13
        Caption = 'Financiamento : '
      end
      object financiamentox: TLabel
        Left = 304
        Top = 19
        Width = 60
        Height = 16
        Alignment = taRightJustify
        Caption = '000,0000'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label31: TLabel
        Left = 412
        Top = 22
        Width = 31
        Height = 13
        Caption = 'Total :'
      end
      object poupancax: TLabel
        Left = 76
        Top = 20
        Width = 60
        Height = 16
        Alignment = taRightJustify
        Caption = '000,0000'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object GroupBox8: TGroupBox
      Left = 109
      Top = 521
      Width = 550
      Height = 70
      TabOrder = 11
      object btn_exportar: TButton
        Left = 23
        Top = 23
        Width = 134
        Height = 24
        Caption = 'Exportar'
        TabOrder = 0
        OnClick = btn_exportarClick
      end
      object btn_importar: TButton
        Left = 210
        Top = 23
        Width = 134
        Height = 24
        Caption = 'Importar'
        TabOrder = 1
        OnClick = btn_importarClick
      end
      object btn_Tab_Vendas: TButton
        Left = 390
        Top = 23
        Width = 134
        Height = 24
        Caption = 'Tabela de Vendas'
        TabOrder = 2
        OnClick = btn_Tab_VendasClick
      end
    end
    object DBRadioGroup1: TDBRadioGroup
      Left = 109
      Top = 480
      Width = 218
      Height = 42
      Columns = 3
      DataField = 'tipo_financiamento'
      DataSource = DS
      Items.Strings = (
        'Banc'#225'rio'
        'Direto'
        'Curta')
      ParentBackground = True
      TabOrder = 9
      Values.Strings = (
        '1'
        '2'
        '3')
    end
    object DBRadioGroup2: TDBRadioGroup
      Left = 539
      Top = 480
      Width = 121
      Height = 42
      Columns = 2
      DataField = 'preco_venda'
      DataSource = DS
      Items.Strings = (
        ' (1)'
        ' (2)')
      ParentBackground = True
      TabOrder = 10
      Values.Strings = (
        '1'
        '2')
    end
    object DBEdit2: TDBEdit
      Left = 420
      Top = 42
      Width = 239
      Height = 21
      CharCase = ecUpperCase
      DataField = 'descricao'
      DataSource = DS
      TabOrder = 1
    end
  end
  inherited CoolBar1: TCoolBar
    Left = -1
    Width = 599
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        Width = 595
      end>
    ExplicitLeft = -1
    ExplicitWidth = 599
    inherited ToolBar1: TToolBar
      Width = 582
      ExplicitWidth = 582
    end
  end
  inherited barra: TStatusBar
    Top = 604
    Width = 674
    ExplicitTop = 604
    ExplicitWidth = 674
  end
  inherited GroupBox20: TGroupBox
    Left = 596
    ExplicitLeft = 596
    inherited Operacaox: TLabel
      Top = 13
      ExplicitTop = 13
    end
  end
  inherited qryCadastro: TZQuery
    SQL.Strings = (
      
        'SELECT * FROM VIAB_paramvendas where id_paramvendas = :id_paramv' +
        'endas order by id_paramvendas')
    Params = <
      item
        DataType = ftUnknown
        Name = 'id_paramvendas'
        ParamType = ptUnknown
      end>
    Left = 480
    Top = 0
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'id_paramvendas'
        ParamType = ptUnknown
      end>
    object qryCadastroid_paramvendas: TIntegerField
      FieldName = 'id_paramvendas'
      Required = True
    end
    object qryCadastroato_perc: TFloatField
      FieldName = 'ato_perc'
    end
    object qryCadastroato_qtde: TIntegerField
      FieldName = 'ato_qtde'
    end
    object qryCadastroparc_perc: TFloatField
      FieldName = 'parc_perc'
    end
    object qryCadastroparc_qtde: TIntegerField
      FieldName = 'parc_qtde'
    end
    object qryCadastroparc_apos: TIntegerField
      FieldName = 'parc_apos'
    end
    object qryCadastroref_perc: TFloatField
      FieldName = 'ref_perc'
    end
    object qryCadastroref_qtde: TIntegerField
      FieldName = 'ref_qtde'
    end
    object qryCadastroref_interv: TIntegerField
      FieldName = 'ref_interv'
    end
    object qryCadastrocha_perc: TFloatField
      FieldName = 'cha_perc'
    end
    object qryCadastrocha_apos: TIntegerField
      FieldName = 'cha_apos'
    end
    object qryCadastrofin_parc_perc: TFloatField
      FieldName = 'fin_parc_perc'
    end
    object qryCadastrofin_parc_qtde: TIntegerField
      FieldName = 'fin_parc_qtde'
    end
    object qryCadastrofin_parc_apos: TIntegerField
      FieldName = 'fin_parc_apos'
    end
    object qryCadastrofin_ref_perc: TFloatField
      FieldName = 'fin_ref_perc'
    end
    object qryCadastrofin_ref_qtde: TIntegerField
      FieldName = 'fin_ref_qtde'
    end
    object qryCadastrofin_ref_interv: TIntegerField
      FieldName = 'fin_ref_interv'
    end
    object qryCadastroid_estudo: TIntegerField
      FieldName = 'id_estudo'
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
    object qryCadastroreferencia: TIntegerField
      FieldName = 'referencia'
    end
    object qryCadastropreco_venda: TIntegerField
      FieldName = 'preco_venda'
    end
    object qryCadastrotipo_financiamento: TIntegerField
      FieldName = 'tipo_financiamento'
    end
    object qryCadastrodescricao: TStringField
      FieldName = 'descricao'
    end
  end
  inherited DS: TDataSource
    Left = 512
    Top = 0
  end
  inherited qryAuxiliar: TZQuery
    Left = 544
    Top = 0
  end
end
