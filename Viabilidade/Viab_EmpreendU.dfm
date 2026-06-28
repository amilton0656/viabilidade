inherited Viab_Empreend: TViab_Empreend
  Caption = 'Estudo da Viabilidade - Empreendimento'
  ClientHeight = 223
  ClientWidth = 606
  ExplicitWidth = 614
  ExplicitHeight = 257
  PixelsPerInch = 96
  TextHeight = 13
  inherited edicao: TPanel
    Width = 606
    Height = 203
    ExplicitWidth = 606
    ExplicitHeight = 203
    object Label1: TLabel
      Left = 15
      Top = 45
      Width = 37
      Height = 13
      Caption = 'Nome : '
      FocusControl = Nome
    end
    object Label2: TLabel
      Left = 15
      Top = 75
      Width = 56
      Height = 13
      Caption = 'Descri'#231#227'o : '
    end
    object btn_MostrarEmpreend: TSpeedButton
      Left = 528
      Top = 141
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
      OnClick = btn_MostrarEmpreendClick
    end
    object Label3: TLabel
      Left = 15
      Top = 144
      Width = 40
      Height = 13
      Caption = 'V'#237'nculo :'
    end
    object Nome: TDBEdit
      Left = 133
      Top = 42
      Width = 416
      Height = 21
      CharCase = ecUpperCase
      DataField = 'nome'
      DataSource = DS
      TabOrder = 0
    end
    object DBMemo1: TDBMemo
      Left = 133
      Top = 72
      Width = 416
      Height = 60
      DataField = 'descricao'
      DataSource = DS
      TabOrder = 1
    end
    object DBEdit3: TDBEdit
      Left = 133
      Top = 138
      Width = 394
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'EMPREENDIMENTO'
      DataSource = DS
      ReadOnly = True
      TabOrder = 2
    end
  end
  inherited CoolBar1: TCoolBar
    Width = 527
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        Width = 523
      end>
    ExplicitWidth = 527
    inherited ToolBar1: TToolBar
      Width = 510
      ExplicitWidth = 510
      inherited btn_Pesquisar: TToolButton
        OnClick = btn_PesquisarClick
      end
    end
  end
  inherited barra: TStatusBar
    Top = 203
    Width = 606
    ExplicitTop = 203
    ExplicitWidth = 606
  end
  inherited GroupBox20: TGroupBox
    Left = 526
    ExplicitLeft = 526
    inherited salvarx: TLabel
      Left = 35
      ExplicitLeft = 35
    end
  end
  inherited qryCadastro: TZQuery
    SQL.Strings = (
      'select * from viab_empreendimentos order by nome')
    Left = 352
    Top = 0
    object qryCadastroid_viab_empreend: TIntegerField
      FieldName = 'id_viab_empreend'
      Required = True
    end
    object qryCadastronome: TStringField
      FieldName = 'nome'
      Size = 50
    end
    object qryCadastrodescricao: TStringField
      FieldName = 'descricao'
      Size = 500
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
    object qryCadastroid_empreendimento: TIntegerField
      FieldName = 'id_empreendimento'
    end
    object qryCadastroEMPREENDIMENTO: TStringField
      FieldKind = fkLookup
      FieldName = 'EMPREENDIMENTO'
      LookupDataSet = qryEmpreendimentos
      LookupKeyFields = 'id_empreendimento'
      LookupResultField = 'nome'
      KeyFields = 'id_empreendimento'
      Size = 40
      Lookup = True
    end
  end
  inherited DS: TDataSource
    Left = 320
    Top = 0
  end
  inherited qryAuxiliar: TZQuery
    Left = 480
    Top = 0
  end
  object qryEmpreendimentos: TZQuery
    Connection = DM.ZConnection
    SQL.Strings = (
      'select id_empreendimento, nome  from empreendimentos')
    Params = <>
    Left = 416
    Top = 128
    object qryEmpreendimentosid_empreendimento: TIntegerField
      FieldName = 'id_empreendimento'
      Required = True
    end
    object qryEmpreendimentosnome: TStringField
      FieldName = 'nome'
      Size = 50
    end
  end
end
