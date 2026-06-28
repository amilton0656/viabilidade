object Viab_Estudo_Exportar: TViab_Estudo_Exportar
  Left = 0
  Top = 0
  Caption = 'Exportar Estudo para Acompanhamento Financeiro'
  ClientHeight = 312
  ClientWidth = 439
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label3: TLabel
    Left = 28
    Top = 18
    Width = 205
    Height = 13
    Caption = 'Exportar Estudo para o Empreendimento : '
  end
  object btn_MostrarUsuarios: TSpeedButton
    Left = 382
    Top = 37
    Width = 21
    Height = 21
    Hint = 'Escolher Empreendimento'
    Flat = True
    Glyph.Data = {
      36030000424D3603000000000000360000002800000010000000100000000100
      18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFEFBFAF4ECEAFFFBF9FFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB7D9E5
      5C8C9C6C848DA0A1A1C6C0BEEBE1DEFFF8F6FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFF8BCEE585D8F742B7E3359FC63789A5487E9165
      838E95999BBCB7B6E3D9D6FCF6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF88CCE7
      9BDCF58BE8FF7BE4FF74E3FF62D9FF52C4EA3CABCE3791AD417F94667F87E0DC
      DAFFFFFFFFFFFFFFFFFFFFFFFF7ACAE875CAECA8F1FF7DE7FF83E9FF85EAFF87
      EDFF89F0FF83F0FF70EAFF319BBB929393FFFFFFFFFFFFFFFFFFFFFFFF91D3EF
      53BDECB2F0F989F5FF8DF3FF8DF3FF8DF3FF8CF3FF8EF4FF8CF1FF79E4FA527A
      83E9E1DFFFFFFFFFFFFFFFFFFF84D0EE4FBFF5A7E4F4A2FFFF92FEFF94FDFF95
      FDFF96FDFF96FDFF8BF5FFAAFDFF5DA4B2A2A1A2FFFFFFFFFFFFFFFFFF94D8F2
      66CEFF72CBEEC8F4F8BAF9FBC1FFFFB6FFFFA8FFFFABFFFF9CF7FFB8F6FFA9E9
      F0597781F4EFEDFFFFFFF4F8F88ED5EF7FE2FF6AD9FB6BD1F27CD5F188D7F0BF
      EAF5E3FFFFDAFFFFBEF9FFC2F2FFF7FFFF5F95A4B8B5B3FFFFFFE7F0F59CDDF1
      8EF4FF8DF3FF8FF4FF89F3FF7CEFFE75E0F39BDEEFAEE4F2BAE9F6CBEFFCE6F4
      FA9FD0DE859DA5FFFFFDE6F1F7ACE5F39BFFFF95FFFF96FFFF9FFFFFA7FFFF9B
      FFFF8AFDFE8FFCFE72EEF94492A9C0DAE3B9E4F2D9EAEFFFFFFFFBFDFEA6DBED
      B3FEFFA1FFFFA5FFFFACE5EF9AD1E2A3E5F3A5E9F4A5EFF67CEAF871A2AFFFF5
      F1FFFFFFFFFFFFFFFFFFFFFFFFD4EDF69DD7EBA5E0F0B0E6F2A0C9D8EFEEEEFB
      FCFEDEEEF6CCE6F1C6E6F2E7F3F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFCFCFEEBF5F9FDFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    ParentShowHint = False
    ShowHint = True
    OnClick = btn_MostrarUsuariosClick
  end
  object DBEdit4: TDBEdit
    Left = 28
    Top = 37
    Width = 354
    Height = 21
    TabStop = False
    Color = clSilver
    DataField = 'nome'
    DataSource = dsEmpreendimentos
    ReadOnly = True
    TabOrder = 0
  end
  object Button1: TButton
    Left = 28
    Top = 80
    Width = 75
    Height = 25
    Caption = 'Exportar'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 307
    Top = 80
    Width = 75
    Height = 25
    Caption = 'Sair'
    TabOrder = 2
  end
  object Resultado: TMemo
    Left = 28
    Top = 120
    Width = 354
    Height = 169
    Lines.Strings = (
      '')
    TabOrder = 3
  end
  object qryEmpreendimentos: TZQuery
    Connection = DM.ZConnection
    SQL.Strings = (
      'select id_empreendimento,nome from empreendimentos')
    Params = <>
    Left = 248
    Top = 32
    object qryEmpreendimentosid_empreendimento: TIntegerField
      FieldName = 'id_empreendimento'
      Required = True
    end
    object qryEmpreendimentosnome: TStringField
      FieldName = 'nome'
      Size = 50
    end
  end
  object dsEmpreendimentos: TDataSource
    DataSet = qryEmpreendimentos
    Left = 296
    Top = 32
  end
  object qryEstudo: TZQuery
    Connection = DM.ZConnection
    SQL.Strings = (
      'select * from aco_empreendimentos where id_estudo = :id_estudo')
    Params = <
      item
        DataType = ftUnknown
        Name = 'id_estudo'
        ParamType = ptUnknown
      end>
    Left = 120
    Top = 80
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'id_estudo'
        ParamType = ptUnknown
      end>
    object qryEstudoid_empreendimento: TIntegerField
      FieldName = 'id_empreendimento'
      Required = True
    end
    object qryEstudodt_base: TStringField
      FieldName = 'dt_base'
      Size = 7
    end
    object qryEstudoinicio_construcao: TIntegerField
      FieldName = 'inicio_construcao'
    end
    object qryEstudotempo_construcao: TIntegerField
      FieldName = 'tempo_construcao'
    end
    object qryEstudocusto_m2_valor: TFloatField
      FieldName = 'custo_m2_valor'
    end
    object qryEstudoato_perc: TFloatField
      FieldName = 'ato_perc'
    end
    object qryEstudoato_qtde: TIntegerField
      FieldName = 'ato_qtde'
    end
    object qryEstudoparc_perc: TFloatField
      FieldName = 'parc_perc'
    end
    object qryEstudoparc_qtde: TIntegerField
      FieldName = 'parc_qtde'
    end
    object qryEstudoparc_apos: TIntegerField
      FieldName = 'parc_apos'
    end
    object qryEstudoref_perc: TFloatField
      FieldName = 'ref_perc'
    end
    object qryEstudoref_qtde: TIntegerField
      FieldName = 'ref_qtde'
    end
    object qryEstudoref_interv: TIntegerField
      FieldName = 'ref_interv'
    end
    object qryEstudocha_perc: TFloatField
      FieldName = 'cha_perc'
    end
    object qryEstudocha_apos: TIntegerField
      FieldName = 'cha_apos'
    end
    object qryEstudofin_parc_perc: TFloatField
      FieldName = 'fin_parc_perc'
    end
    object qryEstudofin_parc_qtde: TIntegerField
      FieldName = 'fin_parc_qtde'
    end
    object qryEstudofin_parc_apos: TIntegerField
      FieldName = 'fin_parc_apos'
    end
    object qryEstudofin_ref_perc: TFloatField
      FieldName = 'fin_ref_perc'
    end
    object qryEstudofin_ref_qtde: TIntegerField
      FieldName = 'fin_ref_qtde'
    end
    object qryEstudofin_ref_interv: TIntegerField
      FieldName = 'fin_ref_interv'
    end
    object qryEstudofin_inicio_ck: TIntegerField
      FieldName = 'fin_inicio_ck'
    end
    object qryEstudocu_projetos: TFloatField
      FieldName = 'cu_projetos'
    end
    object qryEstudocu_projetos_ck: TIntegerField
      FieldName = 'cu_projetos_ck'
    end
    object qryEstudocu_terreno_valor: TFloatField
      FieldName = 'cu_terreno_valor'
    end
    object qryEstudocu_terreno_desemb: TFloatField
      FieldName = 'cu_terreno_desemb'
    end
    object qryEstudocu_terreno_desemb_ck: TIntegerField
      FieldName = 'cu_terreno_desemb_ck'
    end
    object qryEstudocu_terreno_cor: TFloatField
      FieldName = 'cu_terreno_cor'
    end
    object qryEstudocu_terreno_cor_ck: TIntegerField
      FieldName = 'cu_terreno_cor_ck'
    end
    object qryEstudocu_indice: TFloatField
      FieldName = 'cu_indice'
    end
    object qryEstudocu_indice_ck: TIntegerField
      FieldName = 'cu_indice_ck'
    end
    object qryEstudoperc_itbi: TFloatField
      FieldName = 'perc_itbi'
    end
    object qryEstudoperc_itbi_ck: TIntegerField
      FieldName = 'perc_itbi_ck'
    end
    object qryEstudoperc_despesas: TFloatField
      FieldName = 'perc_despesas'
    end
    object qryEstudoperc_despesas_ck: TIntegerField
      FieldName = 'perc_despesas_ck'
    end
    object qryEstudoperc_marketing: TFloatField
      FieldName = 'perc_marketing'
    end
    object qryEstudoperc_marketing_ck: TIntegerField
      FieldName = 'perc_marketing_ck'
    end
    object qryEstudoperc_corretagem: TFloatField
      FieldName = 'perc_corretagem'
    end
    object qryEstudoperc_corretagem_ck: TIntegerField
      FieldName = 'perc_corretagem_ck'
    end
    object qryEstudoperc_impostos: TFloatField
      FieldName = 'perc_impostos'
    end
    object qryEstudoperc_impostos_ck: TIntegerField
      FieldName = 'perc_impostos_ck'
    end
    object qryEstudoperc_tx_adm: TFloatField
      FieldName = 'perc_tx_adm'
    end
    object qryEstudoperc_tx_adm_ck: TIntegerField
      FieldName = 'perc_tx_adm_ck'
    end
    object qryEstudoperc_assistencia: TFloatField
      FieldName = 'perc_assistencia'
    end
    object qryEstudoperc_assistencia_ck: TIntegerField
      FieldName = 'perc_assistencia_ck'
    end
    object qryEstudoterreno_valor_itbi: TFloatField
      FieldName = 'terreno_valor_itbi'
    end
    object qryEstudotx_vp: TFloatField
      FieldName = 'tx_vp'
    end
    object qryEstudotx_vp_ck: TIntegerField
      FieldName = 'tx_vp_ck'
    end
    object qryEstudotx_securitizacao: TFloatField
      FieldName = 'tx_securitizacao'
    end
    object qryEstudotx_securitizacao_ck: TIntegerField
      FieldName = 'tx_securitizacao_ck'
    end
    object qryEstudotx_financ_cliente: TFloatField
      FieldName = 'tx_financ_cliente'
    end
    object qryEstudotx_financ_cliente_ck: TIntegerField
      FieldName = 'tx_financ_cliente_ck'
    end
    object qryEstudotx_financ_producao: TFloatField
      FieldName = 'tx_financ_producao'
    end
    object qryEstudotx_financ_producao_ck: TIntegerField
      FieldName = 'tx_financ_producao_ck'
    end
    object qryEstudotx_cap_giro: TFloatField
      FieldName = 'tx_cap_giro'
    end
    object qryEstudotx_cap_giro_ck: TIntegerField
      FieldName = 'tx_cap_giro_ck'
    end
    object qryEstudofinanc_perc_construido: TFloatField
      FieldName = 'financ_perc_construido'
    end
    object qryEstudofinanc_perc_vendido: TFloatField
      FieldName = 'financ_perc_vendido'
    end
    object qryEstudofinanc_perc_financiado: TFloatField
      FieldName = 'financ_perc_financiado'
    end
    object qryEstudofinanc_carencia: TIntegerField
      FieldName = 'financ_carencia'
    end
    object qryEstudofinanc_parcelas: TIntegerField
      FieldName = 'financ_parcelas'
    end
    object qryEstudoterreneiro_valor_m2: TFloatField
      FieldName = 'terreneiro_valor_m2'
    end
    object qryEstudoterreneiro_invest: TFloatField
      FieldName = 'terreneiro_invest'
    end
    object qryEstudopermu_fin_perc_receita: TFloatField
      FieldName = 'permu_fin_perc_receita'
    end
    object qryEstudopermu_fin_perc_comissao: TFloatField
      FieldName = 'permu_fin_perc_comissao'
    end
    object qryEstudopermu_fin_perc_marketing: TFloatField
      FieldName = 'permu_fin_perc_marketing'
    end
    object qryEstudoinvestidor_partic: TFloatField
      FieldName = 'investidor_partic'
    end
    object qryEstudomargem_negocial: TFloatField
      FieldName = 'margem_negocial'
    end
    object qryEstudocusto_m2_tipo: TIntegerField
      FieldName = 'custo_m2_tipo'
    end
    object qryEstudoid_estudo: TIntegerField
      FieldName = 'id_estudo'
    end
    object qryEstudousu_inc_usuario: TIntegerField
      FieldName = 'usu_inc_usuario'
    end
    object qryEstudousu_inc_data: TDateField
      FieldName = 'usu_inc_data'
    end
    object qryEstudousu_inc_hora: TTimeField
      FieldName = 'usu_inc_hora'
    end
    object qryEstudousu_alt_usuario: TIntegerField
      FieldName = 'usu_alt_usuario'
    end
    object qryEstudousu_alt_data: TDateField
      FieldName = 'usu_alt_data'
    end
    object qryEstudousu_alt_hora: TTimeField
      FieldName = 'usu_alt_hora'
    end
  end
end
