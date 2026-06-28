inherited Viab_Custos: TViab_Custos
  Caption = 'Custos'
  ClientHeight = 136
  ExplicitHeight = 170
  PixelsPerInch = 96
  TextHeight = 13
  object btn_MostraTerrenos: TSpeedButton [0]
    Left = 517
    Top = 46
    Width = 21
    Height = 22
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
    OnClick = btn_MostraTerrenosClick
  end
  inherited edicao: TPanel
    Height = 116
    ExplicitHeight = 116
    object Label1: TLabel
      Left = 30
      Top = 51
      Width = 56
      Height = 13
      Caption = 'Descri'#231#227'o : '
      FocusControl = DBEdit1
    end
    object DBEdit1: TDBEdit
      Left = 103
      Top = 48
      Width = 412
      Height = 21
      DataField = 'descricao'
      DataSource = DS
      TabOrder = 0
    end
    object DBCheckBox1: TDBCheckBox
      Left = 103
      Top = 82
      Width = 129
      Height = 17
      Caption = 'Permite Distribui'#231#227'o'
      DataField = 'distrib'
      DataSource = DS
      TabOrder = 1
      ValueChecked = '1'
      ValueUnchecked = '0'
    end
  end
  inherited CoolBar1: TCoolBar
    inherited ToolBar1: TToolBar
      inherited btn_Pesquisar: TToolButton
        OnClick = btn_PesquisarClick
      end
    end
  end
  inherited barra: TStatusBar
    Top = 116
    ExplicitTop = 116
  end
  inherited qryCadastro: TZQuery
    SQL.Strings = (
      'select * from viab_custos order by descricao')
    object qryCadastroid_custo: TIntegerField
      FieldName = 'id_custo'
      Required = True
    end
    object qryCadastrodescricao: TStringField
      FieldName = 'descricao'
      Size = 50
    end
    object qryCadastrodistrib: TIntegerField
      FieldName = 'distrib'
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
end
