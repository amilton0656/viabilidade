inherited Viab_Estudo: TViab_Estudo
  Caption = 'Viabilidade - Estudo'
  ClientHeight = 726
  ClientWidth = 916
  Menu = i
  Position = poDesigned
  WindowState = wsMaximized
  ExplicitWidth = 924
  ExplicitHeight = 780
  PixelsPerInch = 96
  TextHeight = 13
  object Label85: TLabel [0]
    Left = 559
    Top = 28
    Width = 122
    Height = 13
    Caption = 'Financiamento  - Parcelas'
  end
  inherited edicao: TPanel
    Width = 916
    Height = 707
    ExplicitWidth = 916
    ExplicitHeight = 707
    object SpeedButton1: TSpeedButton
      Left = 524
      Top = 63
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
      OnClick = btn_MostraPlanilhasClick
    end
    object PageControl: TPageControl
      Left = 0
      Top = 63
      Width = 911
      Height = 488
      ActivePage = TabSheet6
      TabOrder = 1
      TabStop = False
      object TabSheet1: TTabSheet
        Caption = 'Receita L'#237'quida'
        object edicao1: TPanel
          Left = 0
          Top = 0
          Width = 903
          Height = 460
          Align = alClient
          TabOrder = 0
          object Tipo_Preco_Venda: TRadioGroup
            Left = 8
            Top = 335
            Width = 136
            Height = 92
            Caption = ' Tipo do Pre'#231'o de Venda '
            Items.Strings = (
              #193'rea Real'
              #193'rea Privativa')
            TabOrder = 4
          end
          object GroupBox13: TGroupBox
            Left = 5
            Top = 406
            Width = 449
            Height = 52
            TabOrder = 5
            object undPrecoMedio: TLabel
              Left = 165
              Top = 30
              Width = 62
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '111,000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object Label61: TLabel
              Left = 5
              Top = 30
              Width = 125
              Height = 13
              Caption = 'Pre'#231'o m'#233'dio da Unidade : '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label42: TLabel
              Left = 5
              Top = 11
              Width = 100
              Height = 13
              Caption = 'Pre'#231'o m'#233'dio do m2 : '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object m2PrecoMedio: TLabel
              Left = 165
              Top = 10
              Width = 62
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '111,000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object Label68: TLabel
              Left = 246
              Top = 10
              Width = 123
              Height = 13
              Caption = #193'rea Real M'#233'dia (unid.) : '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object ArealMedia: TLabel
              Left = 374
              Top = 10
              Width = 62
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '111,000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object Label64: TLabel
              Left = 245
              Top = 30
              Width = 124
              Height = 13
              Caption = #193'rea Priv. M'#233'dia (unid.) : '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object AprivMedia: TLabel
              Left = 374
              Top = 28
              Width = 62
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '111,000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
          end
          object GroupBox8: TGroupBox
            Left = 184
            Top = 325
            Width = 166
            Height = 87
            TabOrder = 6
            object undAprivTotal: TLabel
              Left = 89
              Top = 8
              Width = 62
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '111,000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object undAprivPermu: TLabel
              Left = 89
              Top = 25
              Width = 62
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '111,000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object undAprivImob: TLabel
              Left = 89
              Top = 42
              Width = 62
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '111,000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object undAprivAvenda: TLabel
              Left = 89
              Top = 59
              Width = 62
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '111,000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object undArealImob: TLabel
              Left = 11
              Top = 43
              Width = 62
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '111,000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object undArealAvenda: TLabel
              Left = 11
              Top = 60
              Width = 62
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '111,000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object undArealPermu: TLabel
              Left = 11
              Top = 26
              Width = 62
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '111,000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object undArealTotal: TLabel
              Left = 11
              Top = 9
              Width = 62
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '111,000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
          end
          object GroupBox16: TGroupBox
            Left = 5
            Top = 325
            Width = 180
            Height = 87
            TabOrder = 7
            object Label30: TLabel
              Left = 5
              Top = 8
              Width = 37
              Height = 13
              Caption = 'Total  : '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label31: TLabel
              Left = 5
              Top = 25
              Width = 67
              Height = 13
              Caption = 'Permutadas : '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label32: TLabel
              Left = 5
              Top = 42
              Width = 68
              Height = 13
              Caption = 'Imobilizadas : '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label33: TLabel
              Left = 5
              Top = 61
              Width = 77
              Height = 13
              Caption = 'Unid. '#224' Venda : '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object undTotal: TLabel
              Left = 102
              Top = 8
              Width = 21
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = 'xxx'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object undPermu: TLabel
              Left = 102
              Top = 25
              Width = 21
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = 'xxx'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object undImob: TLabel
              Left = 102
              Top = 42
              Width = 21
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = 'xxx'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object undAvenda: TLabel
              Left = 102
              Top = 59
              Width = 21
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = 'xxx'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object garTotal: TLabel
              Left = 145
              Top = 8
              Width = 21
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = 'xxx'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object garPermu: TLabel
              Left = 145
              Top = 25
              Width = 21
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = 'xxx'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object garImob: TLabel
              Left = 145
              Top = 42
              Width = 21
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = 'xxx'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object garAvenda: TLabel
              Left = 145
              Top = 59
              Width = 21
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = 'xxx'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
          end
          object GroupBox17: TGroupBox
            Left = 348
            Top = 325
            Width = 245
            Height = 87
            TabOrder = 8
            object Label34: TLabel
              Left = 5
              Top = 8
              Width = 73
              Height = 13
              Caption = 'Receita Total : '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label35: TLabel
              Left = 5
              Top = 25
              Width = 82
              Height = 13
              Caption = '(-) Permutadas : '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label37: TLabel
              Left = 5
              Top = 59
              Width = 82
              Height = 13
              Caption = 'Receita L'#237'quida : '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object undRecTotal: TLabel
              Left = 90
              Top = 8
              Width = 86
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000.000.000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object undRecPermu: TLabel
              Left = 90
              Top = 25
              Width = 86
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000.000.000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object undRecImob: TLabel
              Left = 90
              Top = 42
              Width = 86
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000.000.000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object undRecLiq: TLabel
              Left = 90
              Top = 59
              Width = 86
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000.000.000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object Label14: TLabel
              Left = 5
              Top = 42
              Width = 83
              Height = 13
              Caption = '(-) Imobilizadas : '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object undRecTotal_Perc: TLabel
              Left = 184
              Top = 8
              Width = 38
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object undRecPermu_Perc: TLabel
              Left = 184
              Top = 25
              Width = 38
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object undRecImob_Perc: TLabel
              Left = 184
              Top = 42
              Width = 38
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object undRecLiq_Perc: TLabel
              Left = 184
              Top = 59
              Width = 38
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
          end
          object Panel1: TPanel
            Left = 348
            Top = 306
            Width = 245
            Height = 24
            Caption = 'Receta (sem juros)             R$              %           '
            Color = clNavy
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindow
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 9
          end
          object Panel2: TPanel
            Left = 183
            Top = 306
            Width = 84
            Height = 24
            Caption = #193'rea Real Total'
            Color = clNavy
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindow
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 10
          end
          object Panel3: TPanel
            Left = 4
            Top = 306
            Width = 96
            Height = 24
            Caption = 'Quantidade'
            Color = clNavy
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindow
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 11
          end
          object Panel4: TPanel
            Left = 99
            Top = 306
            Width = 34
            Height = 24
            Caption = 'Unds.'
            Color = clNavy
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindow
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 12
          end
          object Panel5: TPanel
            Left = 133
            Top = 307
            Width = 50
            Height = 12
            BevelEdges = [beLeft, beTop, beRight]
            BevelOuter = bvNone
            Caption = 'Garagens'
            Color = clNavy
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindow
            Font.Height = -9
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 13
          end
          object Panel6: TPanel
            Left = 133
            Top = 317
            Width = 50
            Height = 12
            BevelEdges = [beLeft, beRight, beBottom]
            BevelOuter = bvNone
            Caption = 'Extras'
            Color = clNavy
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindow
            Font.Height = -9
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 14
          end
          object Panel7: TPanel
            Left = 265
            Top = 306
            Width = 84
            Height = 24
            Caption = #193'rea Priv. Total'
            Color = clNavy
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindow
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 15
          end
          object GroupBox18: TGroupBox
            Left = 451
            Top = 405
            Width = 142
            Height = 53
            TabOrder = 16
            object undEficiencia: TLabel
              Left = 22
              Top = 28
              Width = 62
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '111,000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object Label73: TLabel
              Left = 8
              Top = 11
              Width = 107
              Height = 13
              Caption = 'Efici'#234'ncia do Projeto : '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
          end
          object GroupBox21: TGroupBox
            Left = 432
            Top = 4
            Width = 218
            Height = 89
            Caption = ' '#193'reas  Alternativas '
            TabOrder = 1
            object Label67: TLabel
              Left = 10
              Top = 25
              Width = 58
              Height = 13
              Caption = 'Real Total : '
            end
            object Label13: TLabel
              Left = 10
              Top = 63
              Width = 79
              Height = 13
              Caption = 'Privativa Total : '
            end
            object ed_Area_Real_Total: TDBEdit
              Left = 110
              Top = 22
              Width = 98
              Height = 21
              DataField = 'area_real_total'
              DataSource = DS
              TabOrder = 0
            end
            object ed_Area_Priv_Total: TDBEdit
              Left = 110
              Top = 60
              Width = 98
              Height = 21
              DataField = 'area_priv_total'
              DataSource = DS
              TabOrder = 1
            end
          end
          object GroupBox19: TGroupBox
            Left = 656
            Top = 4
            Width = 241
            Height = 43
            TabOrder = 2
            object Label41: TLabel
              Left = 12
              Top = 16
              Width = 142
              Height = 13
              Caption = 'Total de Vagas de Garagem : '
            end
            object DBEdit3: TDBEdit
              Left = 160
              Top = 13
              Width = 63
              Height = 21
              DataField = 'total_garagens'
              DataSource = DS
              MaxLength = 3
              TabOrder = 0
            end
          end
          object rg_Tipo_Preco_Venda: TDBRadioGroup
            Left = 287
            Top = 4
            Width = 139
            Height = 89
            Caption = ' Tipo do Pre'#231'o de Venda '
            DataField = 'tipo_preco_venda'
            DataSource = DS
            Items.Strings = (
              #193'rea Real'
              #193'rea Privativa')
            ParentBackground = True
            TabOrder = 0
            Values.Strings = (
              '1'
              '2')
          end
          object GroupBox6: TGroupBox
            Left = 601
            Top = 302
            Width = 297
            Height = 30
            TabOrder = 17
            object Label40: TLabel
              Left = 40
              Top = 10
              Width = 102
              Height = 13
              Caption = 'Total das Permutas : '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Permu_totalx: TLabel
              Left = 191
              Top = 10
              Width = 38
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object Label60: TLabel
              Left = 237
              Top = 10
              Width = 13
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '%'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
          end
          object GroupBox2: TGroupBox
            Left = 4
            Top = 99
            Width = 769
            Height = 203
            Caption = ' Configura'#231#227'o do Empreendimento '
            TabOrder = 18
            object DBText2: TDBText
              Left = 271
              Top = 178
              Width = 65
              Height = 17
              DataField = 'id_estudo'
              DataSource = DS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object DBText1: TDBText
              Left = 200
              Top = 178
              Width = 65
              Height = 17
              DataField = 'id_viab_empreend'
              DataSource = DS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object GRID_Config: TJvDBGrid
              Left = 6
              Top = 21
              Width = 751
              Height = 146
              TabStop = False
              DataSource = Viab_Config.DS
              Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
              ReadOnly = True
              TabOrder = 2
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'Tahoma'
              TitleFont.Style = []
              OnDrawColumnCell = GRID_ConfigDrawColumnCell
              OnDblClick = btn_ConfigClick
              SelectColumnsDialogStrings.Caption = 'Select columns'
              SelectColumnsDialogStrings.OK = '&OK'
              SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
              EditControls = <>
              RowsHeight = 17
              TitleRowHeight = 17
              Columns = <
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'agrupamento'
                  Title.Alignment = taCenter
                  Title.Caption = 'Agrupamento'
                  Width = 73
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'TIPO'
                  Title.Alignment = taCenter
                  Title.Caption = 'Tipo'
                  Width = 105
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'id_config'
                  Visible = False
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'config_qtde_total'
                  Title.Alignment = taCenter
                  Title.Caption = 'Total'
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'config_qtde_permu'
                  Title.Alignment = taCenter
                  Title.Caption = 'Perm.'
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'config_qtde_imob'
                  Title.Alignment = taCenter
                  Title.Caption = 'Imob.'
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'config_area_real'
                  Title.Alignment = taCenter
                  Title.Caption = #193'rea Real'
                  Width = 75
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'config_area_priv'
                  Title.Alignment = taCenter
                  Title.Caption = #193'rea Privativa'
                  Width = 75
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'config_valor_m2'
                  Title.Alignment = taCenter
                  Title.Caption = 'Valor m2'
                  Width = 81
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'config_fechado'
                  Title.Alignment = taCenter
                  Title.Caption = 'Fechado'
                  Width = 51
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'config_ge'
                  Title.Alignment = taCenter
                  Title.Caption = 'Gar Extra'
                  Width = 54
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'id_estudo'
                  Visible = False
                end
                item
                  Expanded = False
                  FieldName = 'id_config_etapa'
                  Visible = False
                end
                item
                  Expanded = False
                  Visible = False
                end
                item
                  Expanded = False
                  FieldName = 'id_tipo'
                  Visible = False
                end>
            end
            object ck_Fechado: TDBCheckBox
              Left = 30
              Top = 74
              Width = 22
              Height = 17
              DataField = 'config_fechado'
              DataSource = Viab_Config.DS
              TabOrder = 3
              ValueChecked = 'True'
              ValueUnchecked = 'False'
              Visible = False
            end
            object ck_GE: TDBCheckBox
              Left = 58
              Top = 74
              Width = 22
              Height = 17
              DataField = 'config_ge'
              DataSource = Viab_Config.DS
              TabOrder = 4
              ValueChecked = 'True'
              ValueUnchecked = 'False'
              Visible = False
            end
            object btn_Config: TButton
              Left = 6
              Top = 173
              Width = 129
              Height = 25
              Caption = 'Configura'#231#227'o'
              TabOrder = 0
              OnClick = btn_ConfigClick
            end
            object btn_Tipos: TButton
              Left = 628
              Top = 172
              Width = 129
              Height = 25
              Caption = 'Tipos'
              TabOrder = 5
              OnClick = btn_TiposClick
            end
            object btn_Agrupamentos: TButton
              Left = 475
              Top = 172
              Width = 129
              Height = 25
              Caption = 'Agrupamentos'
              TabOrder = 1
              OnClick = btn_AgrupamentosClick
            end
          end
          object GroupBox25: TGroupBox
            Left = 5
            Top = 4
            Width = 276
            Height = 89
            Caption = ' Descri'#231#227'o do Empreendimento '
            TabOrder = 19
            object DBMemo1: TDBMemo
              Left = 5
              Top = 15
              Width = 263
              Height = 68
              TabStop = False
              BevelInner = bvNone
              BevelOuter = bvNone
              BorderStyle = bsNone
              Color = clBtnFace
              DataField = 'descricao'
              DataSource = Viab_Empreend.DS
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
              ReadOnly = True
              TabOrder = 0
            end
          end
          object GroupBox27: TGroupBox
            Left = 656
            Top = 50
            Width = 241
            Height = 43
            TabOrder = 3
            object Label3: TLabel
              Left = 12
              Top = 16
              Width = 89
              Height = 13
              Caption = #193'rea do Terreno : '
            end
            object DBEdit1: TDBEdit
              Left = 120
              Top = 13
              Width = 103
              Height = 21
              DataField = 'terreno_area'
              DataSource = DS
              TabOrder = 0
            end
          end
          object GroupBox10: TGroupBox
            Left = 779
            Top = 99
            Width = 118
            Height = 125
            Caption = ' Valor Final do m2 '
            TabOrder = 20
            object Label4: TLabel
              Left = 5
              Top = 24
              Width = 13
              Height = 13
              Caption = '1. '
            end
            object Label43: TLabel
              Left = 5
              Top = 48
              Width = 13
              Height = 13
              Caption = '2. '
            end
            object Label44: TLabel
              Left = 5
              Top = 73
              Width = 13
              Height = 13
              Caption = '3. '
            end
            object Label45: TLabel
              Left = 5
              Top = 98
              Width = 13
              Height = 13
              Caption = '4. '
            end
            object DBEdit2: TDBEdit
              Left = 17
              Top = 21
              Width = 91
              Height = 21
              DataField = 'simulacao_preco01_m2'
              DataSource = DS
              TabOrder = 0
            end
            object DBEdit4: TDBEdit
              Left = 17
              Top = 45
              Width = 91
              Height = 21
              DataField = 'simulacao_preco02_m2'
              DataSource = DS
              TabOrder = 1
            end
            object DBEdit5: TDBEdit
              Left = 17
              Top = 70
              Width = 91
              Height = 21
              DataField = 'simulacao_preco03_m2'
              DataSource = DS
              TabOrder = 2
            end
            object DBEdit6: TDBEdit
              Left = 16
              Top = 95
              Width = 91
              Height = 21
              DataField = 'simulacao_preco04_m2'
              DataSource = DS
              TabOrder = 3
            end
          end
          object rg_Receita_Tipo: TDBRadioGroup
            Left = 779
            Top = 230
            Width = 118
            Height = 72
            Caption = ' Tipo da Receita '
            DataField = 'receita_tipo'
            DataSource = DS
            Items.Strings = (
              'Inicial'
              'Final')
            ParentBackground = True
            TabOrder = 21
            Values.Strings = (
              '1'
              '2')
          end
        end
      end
      object TabSheet3: TTabSheet
        Caption = 'Vendas'
        ImageIndex = 2
        object edicao2: TPanel
          Left = 0
          Top = 0
          Width = 903
          Height = 460
          Align = alClient
          TabOrder = 0
          object GroupBox9: TGroupBox
            Left = 309
            Top = 153
            Width = 589
            Height = 178
            Caption = ' Velocidade de Vendas '
            TabOrder = 1
            object GRID_Veloc: TJvDBGrid
              Left = 12
              Top = 19
              Width = 562
              Height = 118
              TabStop = False
              DataSource = Viab_Veloc.DS
              TabOrder = 1
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'Tahoma'
              TitleFont.Style = []
              OnDrawColumnCell = GRID_VelocDrawColumnCell
              OnDblClick = btn_VelocClick
              SelectColumnsDialogStrings.Caption = 'Select columns'
              SelectColumnsDialogStrings.OK = '&OK'
              SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
              EditControls = <>
              RowsHeight = 17
              TitleRowHeight = 17
              Columns = <
                item
                  Expanded = False
                  FieldName = 'id_veloc'
                  Visible = False
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'agrupamento'
                  Title.Alignment = taCenter
                  Title.Caption = 'Agrupamento'
                  Width = 74
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'veloc_perc'
                  Title.Alignment = taCenter
                  Title.Caption = 'Percentual'
                  Width = 80
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'veloc_qtde'
                  Title.Alignment = taCenter
                  Title.Caption = 'Qtde de Meses'
                  Width = 80
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'veloc_inicio'
                  Title.Alignment = taCenter
                  Title.Caption = 'M'#234's de In'#237'cio'
                  Width = 80
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'id_estudo'
                  Title.Alignment = taCenter
                  Visible = False
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'id_veloc_etapa'
                  Title.Alignment = taCenter
                  Visible = False
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  Title.Alignment = taCenter
                  Visible = False
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'TABELA'
                  Title.Alignment = taCenter
                  Title.Caption = 'Tabela'
                  Width = 80
                  Visible = True
                end>
            end
            object btn_Veloc: TButton
              Left = 12
              Top = 143
              Width = 129
              Height = 25
              Caption = 'Velocidade'
              TabOrder = 0
              OnClick = btn_VelocClick
            end
          end
          object GroupBox1: TGroupBox
            Left = 5
            Top = 153
            Width = 297
            Height = 178
            Caption = ' Per'#237'odos '
            TabOrder = 0
            object Label1: TLabel
              Left = 15
              Top = 29
              Width = 59
              Height = 13
              Caption = 'Data Base : '
            end
            object basex: TLabel
              Left = 198
              Top = 29
              Width = 51
              Height = 13
              Caption = 'MES/2008 '
            end
            object basey: TLabel
              Left = 253
              Top = 29
              Width = 18
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000'
              ParentBiDiMode = False
            end
            object prelancx: TLabel
              Left = 198
              Top = 56
              Width = 51
              Height = 13
              Caption = 'MES/2008 '
            end
            object Label5: TLabel
              Left = 15
              Top = 56
              Width = 88
              Height = 13
              Caption = 'Pr'#233'-Lan'#231'amento : '
            end
            object prelancy: TLabel
              Left = 253
              Top = 56
              Width = 18
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000'
              ParentBiDiMode = False
            end
            object lancax: TLabel
              Left = 198
              Top = 84
              Width = 51
              Height = 13
              Caption = 'MES/2008 '
            end
            object Label8: TLabel
              Left = 15
              Top = 84
              Width = 68
              Height = 13
              Caption = 'Lan'#231'amento : '
            end
            object lancay: TLabel
              Left = 253
              Top = 84
              Width = 18
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000'
              ParentBiDiMode = False
            end
            object iniciox: TLabel
              Left = 198
              Top = 111
              Width = 51
              Height = 13
              Caption = 'MES/2008 '
            end
            object inicioy: TLabel
              Left = 253
              Top = 111
              Width = 18
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000'
              ParentBiDiMode = False
            end
            object Label12: TLabel
              Left = 15
              Top = 111
              Width = 93
              Height = 13
              Caption = 'In'#237'cio Constru'#231#227'o : '
            end
            object Label15: TLabel
              Left = 15
              Top = 139
              Width = 115
              Height = 13
              Caption = 'Tempo de Constru'#231#227'o : '
            end
            object tempox: TLabel
              Left = 198
              Top = 139
              Width = 51
              Height = 13
              Caption = 'MES/2008 '
            end
            object tempoy: TLabel
              Left = 253
              Top = 139
              Width = 18
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000'
              ParentBiDiMode = False
            end
            object pre_lancamento: TDBEdit
              Left = 132
              Top = 53
              Width = 58
              Height = 21
              DataField = 'pre_lancamento'
              DataSource = DS
              MaxLength = 2
              TabOrder = 1
              OnKeyUp = pre_lancamentoKeyUp
            end
            object lancamento: TDBEdit
              Left = 132
              Top = 81
              Width = 58
              Height = 21
              DataField = 'lancamento'
              DataSource = DS
              MaxLength = 2
              TabOrder = 2
              OnKeyUp = lancamentoKeyUp
            end
            object inicio_construcao: TDBEdit
              Left = 132
              Top = 108
              Width = 58
              Height = 21
              DataField = 'inicio_construcao'
              DataSource = DS
              MaxLength = 2
              TabOrder = 3
              OnExit = inicio_construcaoExit
              OnKeyUp = inicio_construcaoKeyUp
            end
            object tempo_construcao: TDBEdit
              Left = 132
              Top = 136
              Width = 58
              Height = 21
              DataField = 'tempo_construcao'
              DataSource = DS
              MaxLength = 2
              TabOrder = 4
              OnExit = tempo_construcaoExit
              OnKeyUp = tempo_construcaoKeyUp
            end
            object dt_base: TDBEdit
              Left = 132
              Top = 26
              Width = 57
              Height = 21
              DataField = 'dt_base'
              DataSource = DS
              TabOrder = 0
              OnExit = dt_baseExit
              OnKeyDown = dt_baseKeyDown
              OnKeyUp = pre_lancamentoKeyUp
            end
          end
          object GroupBox4: TGroupBox
            Left = 5
            Top = 331
            Width = 297
            Height = 126
            TabOrder = 2
            object Label38: TLabel
              Left = 17
              Top = 55
              Width = 91
              Height = 13
              Caption = 'Margem Negocial : '
            end
            object DBEdit23: TDBEdit
              Left = 174
              Top = 52
              Width = 91
              Height = 21
              DataField = 'margem_negocial'
              DataSource = DS
              TabOrder = 0
            end
          end
          object GroupBox35: TGroupBox
            Left = 5
            Top = 3
            Width = 893
            Height = 145
            Caption = ' Velocidade de Vendas '
            TabOrder = 3
            object Label7: TLabel
              Left = 96
              Top = 16
              Width = 17
              Height = 13
              Caption = 'Ato'
            end
            object Label10: TLabel
              Left = 237
              Top = 16
              Width = 40
              Height = 13
              Caption = 'Parcelas'
            end
            object Label11: TLabel
              Left = 391
              Top = 16
              Width = 43
              Height = 13
              Caption = 'Refor'#231'os'
            end
            object Label16: TLabel
              Left = 179
              Top = 15
              Width = 13
              Height = 13
              Caption = '|   '
            end
            object Label21: TLabel
              Left = 335
              Top = 16
              Width = 13
              Height = 13
              Caption = '|   '
            end
            object Label27: TLabel
              Left = 491
              Top = 16
              Width = 13
              Height = 13
              Caption = '|   '
            end
            object Label36: TLabel
              Left = 500
              Top = 16
              Width = 36
              Height = 13
              Caption = 'Chaves'
            end
            object Label56: TLabel
              Left = 542
              Top = 18
              Width = 13
              Height = 13
              Caption = '|   '
            end
            object Label62: TLabel
              Left = 559
              Top = 16
              Width = 119
              Height = 13
              Caption = 'Financiamento - Parcelas'
            end
            object Label72: TLabel
              Left = 698
              Top = 16
              Width = 13
              Height = 13
              Caption = '|   '
            end
            object Label93: TLabel
              Left = 717
              Top = 16
              Width = 122
              Height = 13
              Caption = 'Financiamento - Refor'#231'os'
            end
            object JvDBGrid1: TJvDBGrid
              Left = 10
              Top = 35
              Width = 869
              Height = 70
              TabStop = False
              DataSource = Viab_ParamVendas.DS
              TabOrder = 0
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'Tahoma'
              TitleFont.Style = []
              OnDrawColumnCell = GRID_VelocDrawColumnCell
              OnDblClick = btn_VelocClick
              SelectColumnsDialogStrings.Caption = 'Select columns'
              SelectColumnsDialogStrings.OK = '&OK'
              SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
              EditControls = <>
              RowsHeight = 17
              TitleRowHeight = 17
              Columns = <
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'referencia'
                  Title.Alignment = taCenter
                  Title.Caption = 'Tabela'
                  Width = 51
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'ato_perc'
                  Title.Alignment = taCenter
                  Title.Caption = ' %'
                  Width = 51
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'ato_qtde'
                  Title.Alignment = taCenter
                  Title.Caption = 'Qtde'
                  Width = 51
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'parc_perc'
                  Title.Alignment = taCenter
                  Title.Caption = '%'
                  Width = 51
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'parc_qtde'
                  Title.Alignment = taCenter
                  Title.Caption = 'Qtde'
                  Width = 51
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'parc_apos'
                  Title.Alignment = taCenter
                  Title.Caption = 'Ap'#243's'
                  Width = 51
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'ref_perc'
                  Title.Alignment = taCenter
                  Title.Caption = '%'
                  Width = 51
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'ref_qtde'
                  Title.Alignment = taCenter
                  Title.Caption = 'Qtde'
                  Width = 51
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'ref_interv'
                  Title.Alignment = taCenter
                  Title.Caption = 'Periodo'
                  Width = 51
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'cha_perc'
                  Title.Alignment = taCenter
                  Title.Caption = '%'
                  Width = 51
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'fin_parc_perc'
                  Title.Alignment = taCenter
                  Title.Caption = '%'
                  Width = 51
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'fin_parc_qtde'
                  Title.Alignment = taCenter
                  Title.Caption = 'Qtde'
                  Width = 51
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'fin_parc_apos'
                  Title.Alignment = taCenter
                  Title.Caption = 'Ap'#243's'
                  Width = 51
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'fin_ref_perc'
                  Title.Alignment = taCenter
                  Title.Caption = '%'
                  Width = 51
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'fin_ref_qtde'
                  Title.Alignment = taCenter
                  Title.Caption = 'Qtde'
                  Width = 51
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'fin_ref_interv'
                  Title.Alignment = taCenter
                  Title.Caption = 'Periodo'
                  Width = 51
                  Visible = True
                end>
            end
            object Button3: TButton
              Left = 11
              Top = 111
              Width = 150
              Height = 25
              Caption = 'Par'#226'metros  das Vendas'
              TabOrder = 1
              OnClick = Button1Click
            end
            object JvDBCheckBox16: TJvDBCheckBox
              Left = 620
              Top = 116
              Width = 249
              Height = 17
              Caption = 'Financiamento a partir do in'#237'cio da constru'#231#227'o'
              DataField = 'fin_inicio_ck'
              DataSource = DS
              TabOrder = 2
              ValueChecked = '1'
              ValueUnchecked = '0'
            end
          end
          object GroupBox30: TGroupBox
            Left = 308
            Top = 331
            Width = 297
            Height = 126
            Caption = ' Agrupamentos '
            TabOrder = 4
            object JvDBGrid2: TJvDBGrid
              Left = 18
              Top = 24
              Width = 267
              Height = 99
              TabStop = False
              DataSource = dsAgrupamentos
              TabOrder = 0
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'Tahoma'
              TitleFont.Style = []
              OnDrawColumnCell = GRID_VelocDrawColumnCell
              OnDblClick = btn_VelocClick
              SelectColumnsDialogStrings.Caption = 'Select columns'
              SelectColumnsDialogStrings.OK = '&OK'
              SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
              EditControls = <>
              RowsHeight = 17
              TitleRowHeight = 17
              Columns = <
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'agrup'
                  Title.Alignment = taCenter
                  Title.Caption = 'Agrupamento'
                  Width = 74
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'qtde'
                  Title.Alignment = taCenter
                  Title.Caption = 'Qtde'
                  Width = 53
                  Visible = True
                end
                item
                  Alignment = taRightJustify
                  Expanded = False
                  FieldName = 'valorx'
                  Title.Alignment = taCenter
                  Title.Caption = 'Valor'
                  Width = 102
                  Visible = True
                end>
            end
          end
        end
      end
      object TabSheet4: TTabSheet
        Caption = 'Constru'#231#227'o'
        ImageIndex = 3
        object edicao3: TPanel
          Left = 0
          Top = 0
          Width = 903
          Height = 460
          Align = alClient
          TabOrder = 0
          object GroupBox5: TGroupBox
            Left = 334
            Top = 0
            Width = 564
            Height = 157
            Caption = 'Constru'#231#227'o'
            TabOrder = 4
            object GRID_Constru: TJvDBGrid
              Left = 8
              Top = 19
              Width = 547
              Height = 99
              TabStop = False
              DataSource = Viab_Constru.DS
              TabOrder = 2
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'Tahoma'
              TitleFont.Style = []
              OnDrawColumnCell = GRID_ConstruDrawColumnCell
              OnDblClick = btn_ConstruClick
              SelectColumnsDialogStrings.Caption = 'Select columns'
              SelectColumnsDialogStrings.OK = '&OK'
              SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
              EditControls = <>
              RowsHeight = 17
              TitleRowHeight = 17
              Columns = <
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'constru_perc'
                  Title.Alignment = taCenter
                  Title.Caption = 'Percentual'
                  Width = 101
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'constru_inicio'
                  Title.Alignment = taCenter
                  Title.Caption = 'M'#234's de In'#237'cio'
                  Width = 81
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'CURVA'
                  Title.Alignment = taCenter
                  Title.Caption = 'Curva'
                  Width = 327
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'id_constru'
                  Title.Alignment = taCenter
                  Visible = False
                end
                item
                  Expanded = False
                  FieldName = 'id_estudo'
                  Title.Alignment = taCenter
                  Visible = False
                end
                item
                  Expanded = False
                  FieldName = 'id_config_etapa'
                  Title.Alignment = taCenter
                  Visible = False
                end
                item
                  Expanded = False
                  FieldName = 'id_curva'
                  Title.Alignment = taCenter
                  Visible = False
                end>
            end
            object btn_Curvas: TButton
              Left = 424
              Top = 124
              Width = 129
              Height = 25
              Caption = 'Curvas'
              TabOrder = 1
              OnClick = btn_CurvasClick
            end
            object btn_Constru: TButton
              Left = 8
              Top = 124
              Width = 129
              Height = 25
              Caption = 'Constru'#231#227'o'
              TabOrder = 0
              OnClick = btn_ConstruClick
            end
          end
          object GroupBox12: TGroupBox
            Left = 5
            Top = 185
            Width = 323
            Height = 111
            Caption = ' Hist'#243'rico '
            TabOrder = 2
            object Label18: TLabel
              Left = 24
              Top = 52
              Width = 96
              Height = 13
              Caption = 'Valor do CUB (R$) : '
            end
            object Label123: TLabel
              Left = 24
              Top = 24
              Width = 36
              Height = 13
              Caption = #205'ndice :'
            end
            object Label50: TLabel
              Left = 23
              Top = 81
              Width = 67
              Height = 13
              Caption = 'Custo do M2 :'
            end
            object DBEdit24: TDBEdit
              Left = 199
              Top = 21
              Width = 107
              Height = 21
              DataField = 'historico_valor_indice'
              DataSource = DS
              TabOrder = 0
            end
            object DBEdit16: TDBEdit
              Left = 198
              Top = 49
              Width = 110
              Height = 21
              DataField = 'historico_valor_cub'
              DataSource = DS
              TabOrder = 1
            end
            object ed_Custo_M2: TJvCalcEdit
              Left = 197
              Top = 78
              Width = 110
              Height = 21
              TabStop = False
              Color = clSilver
              DisplayFormat = '#,#.00'
              FormatOnEditing = True
              MaxLength = 10
              ReadOnly = True
              ShowButton = False
              TabOrder = 2
              DecimalPlacesAlwaysShown = False
            end
          end
          object GroupBox14: TGroupBox
            Left = 334
            Top = 165
            Width = 564
            Height = 165
            Caption = ' '#193'reas '
            TabOrder = 5
            object Label29: TLabel
              Left = 59
              Top = 19
              Width = 106
              Height = 13
              Caption = #193'rea Real Total (m2) :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label75: TLabel
              Left = 59
              Top = 38
              Width = 164
              Height = 13
              Caption = 'Valor m2 da '#193'rea Real Total (R$) :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label76: TLabel
              Left = 59
              Top = 66
              Width = 127
              Height = 13
              Caption = #193'rea Privativa Total (m2) :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label77: TLabel
              Left = 59
              Top = 85
              Width = 185
              Height = 13
              Caption = 'Valor m2 da '#193'rea Privativa Total (R$) :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label78: TLabel
              Left = 59
              Top = 114
              Width = 141
              Height = 13
              Caption = #193'rea Total Equivalente (m2) :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label79: TLabel
              Left = 59
              Top = 133
              Width = 199
              Height = 13
              Caption = 'Valor m2 da '#193'rea Total Equivalente (R$) :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object ca_Real: TLabel
              Left = 380
              Top = 19
              Width = 86
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000.000.000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object ca_Realm2: TLabel
              Left = 380
              Top = 38
              Width = 86
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000.000.000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object ca_Privm2: TLabel
              Left = 380
              Top = 85
              Width = 86
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000.000.000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object ca_Priv: TLabel
              Left = 380
              Top = 66
              Width = 86
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000.000.000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object ca_Equivm2: TLabel
              Left = 380
              Top = 131
              Width = 86
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000.000.000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object ca_Equiv: TLabel
              Left = 380
              Top = 112
              Width = 86
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000.000.000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
          end
          object GroupBox15: TGroupBox
            Left = 334
            Top = 331
            Width = 256
            Height = 126
            TabOrder = 6
            object Label81: TLabel
              Left = 59
              Top = 34
              Width = 135
              Height = 13
              Caption = 'Custo de Constru'#231#227'o  (R$) :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object ca_construcao: TLabel
              Left = 75
              Top = 76
              Width = 86
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000.000.000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
          end
          object GroupBox29: TGroupBox
            Left = 5
            Top = 0
            Width = 323
            Height = 108
            Caption = ' '#193'rea Total Equivalente '
            TabOrder = 0
            object Label99: TLabel
              Left = 20
              Top = 66
              Width = 119
              Height = 13
              Caption = #193'rea Total Equivalente : '
            end
            object Label101: TLabel
              Left = 20
              Top = 27
              Width = 137
              Height = 13
              Caption = '% sobre a '#193'rea Real Total : '
            end
            object ed_Area_Total_Equiv_Perc: TDBEdit
              Left = 201
              Top = 24
              Width = 107
              Height = 21
              DataField = 'area_equivalente_perc'
              DataSource = DS
              TabOrder = 0
              OnExit = ed_Area_Total_Equiv_PercExit
            end
            object ed_Area_Total_Equivalente: TJvCalcEdit
              Left = 201
              Top = 62
              Width = 110
              Height = 21
              TabStop = False
              Color = clSilver
              DisplayFormat = '#,#.00'
              FormatOnEditing = True
              MaxLength = 10
              ReadOnly = True
              ShowButton = False
              TabOrder = 1
              DecimalPlacesAlwaysShown = False
            end
          end
          object rg_custo_m2_tipo: TDBRadioGroup
            Left = 5
            Top = 110
            Width = 323
            Height = 73
            Caption = ' Tipo do Custo do M2 '
            Columns = 3
            DataField = 'custo_m2_tipo'
            DataSource = DS
            Items.Strings = (
              #193'rea Real'
              #193'rea Privativa'
              #193'rea Equivalente')
            ParentBackground = True
            TabOrder = 1
            Values.Strings = (
              '1'
              '2'
              '3')
            OnClick = rg_custo_m2_tipoClick
          end
          object GroupBox3: TGroupBox
            Left = 5
            Top = 298
            Width = 322
            Height = 159
            Caption = ' Per'#237'odos '
            TabOrder = 3
            object Label20: TLabel
              Left = 24
              Top = 22
              Width = 59
              Height = 13
              Caption = 'Data Base : '
            end
            object basex2: TLabel
              Left = 216
              Top = 24
              Width = 51
              Height = 13
              Caption = 'MES/2008 '
            end
            object basey2: TLabel
              Left = 290
              Top = 22
              Width = 18
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000'
              ParentBiDiMode = False
            end
            object prelancx2: TLabel
              Left = 217
              Top = 49
              Width = 51
              Height = 13
              Caption = 'MES/2008 '
            end
            object Label71: TLabel
              Left = 24
              Top = 48
              Width = 88
              Height = 13
              Caption = 'Pr'#233'-Lan'#231'amento : '
            end
            object prelancy2: TLabel
              Left = 290
              Top = 47
              Width = 18
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000'
              ParentBiDiMode = False
            end
            object lancax2: TLabel
              Left = 217
              Top = 74
              Width = 51
              Height = 13
              Caption = 'MES/2008 '
            end
            object Label114: TLabel
              Left = 24
              Top = 74
              Width = 68
              Height = 13
              Caption = 'Lan'#231'amento : '
            end
            object lancay2: TLabel
              Left = 290
              Top = 73
              Width = 18
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000'
              ParentBiDiMode = False
            end
            object iniciox2: TLabel
              Left = 217
              Top = 100
              Width = 51
              Height = 13
              Caption = 'MES/2008 '
            end
            object inicioy2: TLabel
              Left = 289
              Top = 100
              Width = 18
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000'
              ParentBiDiMode = False
            end
            object Label118: TLabel
              Left = 24
              Top = 100
              Width = 108
              Height = 13
              Caption = 'In'#237'cio da Constru'#231#227'o : '
            end
            object Label119: TLabel
              Left = 24
              Top = 127
              Width = 115
              Height = 13
              Caption = 'Tempo de Constru'#231#227'o : '
            end
            object tempox2: TLabel
              Left = 217
              Top = 124
              Width = 51
              Height = 13
              Caption = 'MES/2008 '
            end
            object tempoy2: TLabel
              Left = 290
              Top = 124
              Width = 18
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000'
              ParentBiDiMode = False
            end
            object JvDBMaskEdit2: TJvDBMaskEdit
              Left = 145
              Top = 19
              Width = 60
              Height = 21
              DataField = 'dt_base'
              DataSource = DS
              MaxLength = 7
              TabOrder = 0
              EditMask = '99/9999;1'
              OnExit = JvDBMaskEdit2Exit
            end
            object DBEdit19: TDBEdit
              Left = 145
              Top = 45
              Width = 60
              Height = 21
              DataField = 'pre_lancamento'
              DataSource = DS
              MaxLength = 2
              TabOrder = 1
              OnKeyUp = DBEdit19KeyUp
            end
            object DBEdit20: TDBEdit
              Left = 145
              Top = 71
              Width = 60
              Height = 21
              DataField = 'lancamento'
              DataSource = DS
              MaxLength = 2
              TabOrder = 2
              OnKeyUp = DBEdit20KeyUp
            end
            object DBEdit21: TDBEdit
              Left = 145
              Top = 97
              Width = 60
              Height = 21
              DataField = 'inicio_construcao'
              DataSource = DS
              MaxLength = 2
              TabOrder = 3
              OnExit = DBEdit21Exit
              OnKeyUp = DBEdit21KeyUp
            end
            object DBEdit22: TDBEdit
              Left = 145
              Top = 124
              Width = 60
              Height = 21
              DataField = 'tempo_construcao'
              DataSource = DS
              MaxLength = 2
              TabOrder = 4
              OnExit = DBEdit22Exit
              OnKeyUp = DBEdit22KeyUp
            end
          end
        end
      end
      object TabSheet5: TTabSheet
        Caption = 'Outros Custos'
        ImageIndex = 4
        object edicao4: TPanel
          Left = 0
          Top = 0
          Width = 903
          Height = 460
          Align = alClient
          TabOrder = 0
          object GroupBox7: TGroupBox
            Left = 5
            Top = 234
            Width = 587
            Height = 223
            Caption = '  Distribui'#231#227'o dos Custos '
            TabOrder = 1
            object GRID_Custos: TJvDBGrid
              Left = 8
              Top = 23
              Width = 569
              Height = 157
              TabStop = False
              DataSource = Viab_Distribuicao.DS
              TabOrder = 2
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'Tahoma'
              TitleFont.Style = []
              OnDrawColumnCell = GRID_CustosDrawColumnCell
              OnDblClick = btn_DistribClick
              SelectColumnsDialogStrings.Caption = 'Select columns'
              SelectColumnsDialogStrings.OK = '&OK'
              SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
              EditControls = <>
              RowsHeight = 17
              TitleRowHeight = 17
              Columns = <
                item
                  Expanded = False
                  FieldName = 'id_viab_custo'
                  Visible = False
                end
                item
                  Expanded = False
                  FieldName = 'CUSTO'
                  Title.Alignment = taCenter
                  Title.Caption = 'Custo'
                  Width = 273
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'custo_perc'
                  Title.Alignment = taCenter
                  Title.Caption = 'Percentual'
                  Width = 85
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'custo_qtde'
                  Title.Alignment = taCenter
                  Title.Caption = 'Qtde de Meses'
                  Width = 86
                  Visible = True
                end
                item
                  Alignment = taCenter
                  Expanded = False
                  FieldName = 'custo_inicio'
                  Title.Alignment = taCenter
                  Title.Caption = 'M'#234's de In'#237'ciio'
                  Width = 84
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'id_estudo'
                  Visible = False
                end
                item
                  Expanded = False
                  FieldName = 'id_custo'
                  Visible = False
                end>
            end
            object btn_Custos: TButton
              Left = 444
              Top = 187
              Width = 129
              Height = 25
              Caption = 'Custos'
              Enabled = False
              TabOrder = 1
              OnClick = btn_CustosClick
            end
            object btn_Distrib: TButton
              Left = 8
              Top = 186
              Width = 129
              Height = 25
              Caption = 'Distribui'#231#227'o'
              TabOrder = 0
              OnClick = btn_DistribClick
            end
          end
          object GroupBox11: TGroupBox
            Left = 5
            Top = 3
            Width = 893
            Height = 228
            Caption = ' Percentuais dos Custos  '
            TabOrder = 0
            object lb_ITBI: TLabel
              Left = 386
              Top = 29
              Width = 76
              Height = 13
              Caption = 'Terreno (ITBI) :'
            end
            object lb_Despesas: TLabel
              Left = 386
              Top = 56
              Width = 100
              Height = 13
              Caption = 'Despesas Diversas : '
            end
            object Label22: TLabel
              Left = 735
              Top = 29
              Width = 124
              Height = 13
              Caption = '% sobre Valor do Terreno'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lb_Marketing: TLabel
              Left = 386
              Top = 83
              Width = 57
              Height = 13
              Caption = 'Marketing : '
            end
            object Label23: TLabel
              Left = 735
              Top = 83
              Width = 99
              Height = 13
              Caption = '% sobre VGV L'#237'quido'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lb_Corretagem: TLabel
              Left = 386
              Top = 111
              Width = 144
              Height = 13
              Caption = 'Corretagem sobre Unidades : '
            end
            object Label24: TLabel
              Left = 735
              Top = 111
              Width = 99
              Height = 13
              Caption = '% sobre VGV L'#237'quido'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lb_Impostos: TLabel
              Left = 386
              Top = 138
              Width = 184
              Height = 13
              Caption = 'Impostos Federais (Lucro Presumido) :'
            end
            object Label25: TLabel
              Left = 735
              Top = 138
              Width = 99
              Height = 13
              Caption = '% sobre VGV L'#237'quido'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label26: TLabel
              Left = 735
              Top = 165
              Width = 145
              Height = 13
              Caption = '% sobre Custo de Constru'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lb_Tx_Assist: TLabel
              Left = 386
              Top = 165
              Width = 102
              Height = 13
              Caption = 'Assist'#234'ncia T'#233'cnica : '
            end
            object Label28: TLabel
              Left = 735
              Top = 56
              Width = 99
              Height = 13
              Caption = '% sobre VGV L'#237'quido'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lb_Terreno_Des: TLabel
              Left = 45
              Top = 110
              Width = 149
              Height = 13
              Caption = 'Terreno (Desembolso L'#237'quido) :'
            end
            object lb_Terreno_Cor: TLabel
              Left = 45
              Top = 137
              Width = 113
              Height = 13
              Caption = 'Terreno (Corretagem) :'
            end
            object lb_Indice: TLabel
              Left = 45
              Top = 165
              Width = 179
              Height = 13
              Caption = #205'ndice de Constru'#231#227'o / Solo  Criado : '
            end
            object CU_ITBI: TLabel
              Left = 575
              Top = 28
              Width = 78
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000.000.000,00'
              ParentBiDiMode = False
            end
            object CU_Despesas: TLabel
              Left = 575
              Top = 55
              Width = 78
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000.000.000,00'
              ParentBiDiMode = False
            end
            object CU_Marketing: TLabel
              Left = 575
              Top = 83
              Width = 78
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000.000.000,00'
              ParentBiDiMode = False
            end
            object CU_Corretagem: TLabel
              Left = 575
              Top = 111
              Width = 78
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000.000.000,00'
              ParentBiDiMode = False
            end
            object CU_Impostos: TLabel
              Left = 575
              Top = 139
              Width = 78
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000.000.000,00'
              ParentBiDiMode = False
            end
            object CU_Tx_Assist: TLabel
              Left = 575
              Top = 167
              Width = 78
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000.000.000,00'
              ParentBiDiMode = False
            end
            object cu_Construcao: TLabel
              Left = 225
              Top = 29
              Width = 86
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000.000.000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentBiDiMode = False
              ParentFont = False
            end
            object Label87: TLabel
              Left = 45
              Top = 29
              Width = 125
              Height = 13
              Caption = 'Custo de Constru'#231#227'o : '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object btn_Construcao: TSpeedButton
              Left = 5
              Top = 25
              Width = 23
              Height = 22
              Hint = 'Visualizar Custo'
              Flat = True
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                04000000000000010000120B0000120B00001000000000000000000000000000
                800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                5555555FFFFFFFFFF5555550000000000555557777777777F5555550FFFFFFFF
                0555557F5FFFF557F5555550F0000FFF0555557F77775557F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFF5557F5555550F000FFFF0555557F77755FF7F5555550FFFFF000
                0555557F5FF5777755555550F00FF0F05555557F77557F7555555550FFFFF005
                5555557FFFFF7755555555500000005555555577777775555555555555555555
                5555555555555555555555555555555555555555555555555555}
              NumGlyphs = 2
              ParentShowHint = False
              ShowHint = True
              OnClick = btn_ConstrucaoClick
            end
            object btn_Terreno_Des: TSpeedButton
              Left = 5
              Top = 106
              Width = 23
              Height = 22
              Hint = 'Visualizar Custo'
              Flat = True
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                04000000000000010000120B0000120B00001000000000000000000000000000
                800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                5555555FFFFFFFFFF5555550000000000555557777777777F5555550FFFFFFFF
                0555557F5FFFF557F5555550F0000FFF0555557F77775557F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFF5557F5555550F000FFFF0555557F77755FF7F5555550FFFFF000
                0555557F5FF5777755555550F00FF0F05555557F77557F7555555550FFFFF005
                5555557FFFFF7755555555500000005555555577777775555555555555555555
                5555555555555555555555555555555555555555555555555555}
              NumGlyphs = 2
              ParentShowHint = False
              ShowHint = True
              OnClick = btn_Terreno_DesClick
            end
            object btn_Terreno_Cor: TSpeedButton
              Left = 5
              Top = 133
              Width = 23
              Height = 22
              Hint = 'Visualizar Custo'
              Flat = True
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                04000000000000010000120B0000120B00001000000000000000000000000000
                800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                5555555FFFFFFFFFF5555550000000000555557777777777F5555550FFFFFFFF
                0555557F5FFFF557F5555550F0000FFF0555557F77775557F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFF5557F5555550F000FFFF0555557F77755FF7F5555550FFFFF000
                0555557F5FF5777755555550F00FF0F05555557F77557F7555555550FFFFF005
                5555557FFFFF7755555555500000005555555577777775555555555555555555
                5555555555555555555555555555555555555555555555555555}
              NumGlyphs = 2
              ParentShowHint = False
              ShowHint = True
              OnClick = btn_Terreno_CorClick
            end
            object btn_Indice: TSpeedButton
              Left = 5
              Top = 161
              Width = 23
              Height = 22
              Hint = 'Visualizar Custo'
              Flat = True
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                04000000000000010000120B0000120B00001000000000000000000000000000
                800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                5555555FFFFFFFFFF5555550000000000555557777777777F5555550FFFFFFFF
                0555557F5FFFF557F5555550F0000FFF0555557F77775557F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFF5557F5555550F000FFFF0555557F77755FF7F5555550FFFFF000
                0555557F5FF5777755555550F00FF0F05555557F77557F7555555550FFFFF005
                5555557FFFFF7755555555500000005555555577777775555555555555555555
                5555555555555555555555555555555555555555555555555555}
              NumGlyphs = 2
              ParentShowHint = False
              ShowHint = True
              OnClick = btn_IndiceClick
            end
            object btn_ITBI: TSpeedButton
              Left = 347
              Top = 24
              Width = 23
              Height = 22
              Hint = 'Visualizar Custo'
              Flat = True
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                04000000000000010000120B0000120B00001000000000000000000000000000
                800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                5555555FFFFFFFFFF5555550000000000555557777777777F5555550FFFFFFFF
                0555557F5FFFF557F5555550F0000FFF0555557F77775557F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFF5557F5555550F000FFFF0555557F77755FF7F5555550FFFFF000
                0555557F5FF5777755555550F00FF0F05555557F77557F7555555550FFFFF005
                5555557FFFFF7755555555500000005555555577777775555555555555555555
                5555555555555555555555555555555555555555555555555555}
              NumGlyphs = 2
              ParentShowHint = False
              ShowHint = True
              OnClick = btn_ITBIClick
            end
            object btn_Despesas: TSpeedButton
              Left = 347
              Top = 51
              Width = 23
              Height = 22
              Hint = 'Visualizar Custo'
              Flat = True
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                04000000000000010000120B0000120B00001000000000000000000000000000
                800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                5555555FFFFFFFFFF5555550000000000555557777777777F5555550FFFFFFFF
                0555557F5FFFF557F5555550F0000FFF0555557F77775557F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFF5557F5555550F000FFFF0555557F77755FF7F5555550FFFFF000
                0555557F5FF5777755555550F00FF0F05555557F77557F7555555550FFFFF005
                5555557FFFFF7755555555500000005555555577777775555555555555555555
                5555555555555555555555555555555555555555555555555555}
              NumGlyphs = 2
              ParentShowHint = False
              ShowHint = True
              OnClick = btn_DespesasClick
            end
            object btn_Marketing: TSpeedButton
              Left = 347
              Top = 79
              Width = 23
              Height = 22
              Hint = 'Visualizar Custo'
              Flat = True
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                04000000000000010000120B0000120B00001000000000000000000000000000
                800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                5555555FFFFFFFFFF5555550000000000555557777777777F5555550FFFFFFFF
                0555557F5FFFF557F5555550F0000FFF0555557F77775557F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFF5557F5555550F000FFFF0555557F77755FF7F5555550FFFFF000
                0555557F5FF5777755555550F00FF0F05555557F77557F7555555550FFFFF005
                5555557FFFFF7755555555500000005555555577777775555555555555555555
                5555555555555555555555555555555555555555555555555555}
              NumGlyphs = 2
              ParentShowHint = False
              ShowHint = True
              OnClick = btn_MarketingClick
            end
            object btn_Corretagem: TSpeedButton
              Left = 347
              Top = 106
              Width = 23
              Height = 22
              Hint = 'Visualizar Custo'
              Flat = True
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                04000000000000010000120B0000120B00001000000000000000000000000000
                800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                5555555FFFFFFFFFF5555550000000000555557777777777F5555550FFFFFFFF
                0555557F5FFFF557F5555550F0000FFF0555557F77775557F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFF5557F5555550F000FFFF0555557F77755FF7F5555550FFFFF000
                0555557F5FF5777755555550F00FF0F05555557F77557F7555555550FFFFF005
                5555557FFFFF7755555555500000005555555577777775555555555555555555
                5555555555555555555555555555555555555555555555555555}
              NumGlyphs = 2
              ParentShowHint = False
              ShowHint = True
              OnClick = btn_CorretagemClick
            end
            object btn_Impostos: TSpeedButton
              Left = 347
              Top = 134
              Width = 23
              Height = 22
              Hint = 'Visualizar Custo'
              Flat = True
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                04000000000000010000120B0000120B00001000000000000000000000000000
                800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                5555555FFFFFFFFFF5555550000000000555557777777777F5555550FFFFFFFF
                0555557F5FFFF557F5555550F0000FFF0555557F77775557F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFF5557F5555550F000FFFF0555557F77755FF7F5555550FFFFF000
                0555557F5FF5777755555550F00FF0F05555557F77557F7555555550FFFFF005
                5555557FFFFF7755555555500000005555555577777775555555555555555555
                5555555555555555555555555555555555555555555555555555}
              NumGlyphs = 2
              ParentShowHint = False
              ShowHint = True
              OnClick = btn_ImpostosClick
            end
            object btn_Tx_Adm: TSpeedButton
              Left = 347
              Top = 188
              Width = 23
              Height = 22
              Hint = 'Visualizar Custo'
              Flat = True
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                04000000000000010000120B0000120B00001000000000000000000000000000
                800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                5555555FFFFFFFFFF5555550000000000555557777777777F5555550FFFFFFFF
                0555557F5FFFF557F5555550F0000FFF0555557F77775557F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFF5557F5555550F000FFFF0555557F77755FF7F5555550FFFFF000
                0555557F5FF5777755555550F00FF0F05555557F77557F7555555550FFFFF005
                5555557FFFFF7755555555500000005555555577777775555555555555555555
                5555555555555555555555555555555555555555555555555555}
              NumGlyphs = 2
              ParentShowHint = False
              ShowHint = True
              OnClick = btn_Tx_AdmClick
            end
            object btn_Tx_Assist: TSpeedButton
              Left = 347
              Top = 161
              Width = 23
              Height = 22
              Hint = 'Visualizar Custo'
              Flat = True
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                04000000000000010000120B0000120B00001000000000000000000000000000
                800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                5555555FFFFFFFFFF5555550000000000555557777777777F5555550FFFFFFFF
                0555557F5FFFF557F5555550F0000FFF0555557F77775557F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFF5557F5555550F000FFFF0555557F77755FF7F5555550FFFFF000
                0555557F5FF5777755555550F00FF0F05555557F77557F7555555550FFFFF005
                5555557FFFFF7755555555500000005555555577777775555555555555555555
                5555555555555555555555555555555555555555555555555555}
              NumGlyphs = 2
              ParentShowHint = False
              ShowHint = True
              OnClick = btn_Tx_AssistClick
            end
            object SpeedButton4: TSpeedButton
              Left = 5
              Top = 52
              Width = 23
              Height = 22
              Hint = 'Visualizar Custo'
              Flat = True
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                04000000000000010000120B0000120B00001000000000000000000000000000
                800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                5555555FFFFFFFFFF5555550000000000555557777777777F5555550FFFFFFFF
                0555557F5FFFF557F5555550F0000FFF0555557F77775557F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFF5557F5555550F000FFFF0555557F77755FF7F5555550FFFFF000
                0555557F5FF5777755555550F00FF0F05555557F77557F7555555550FFFFF005
                5555557FFFFF7755555555500000005555555577777775555555555555555555
                5555555555555555555555555555555555555555555555555555}
              NumGlyphs = 2
              ParentShowHint = False
              ShowHint = True
              OnClick = SpeedButton4Click
            end
            object Label19: TLabel
              Left = 45
              Top = 56
              Width = 112
              Height = 13
              Caption = 'Projetos / Aprova'#231#227'o : '
            end
            object SpeedButton3: TSpeedButton
              Left = 5
              Top = 79
              Width = 23
              Height = 22
              Hint = 'Visualizar Custo'
              Enabled = False
              Flat = True
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                04000000000000010000120B0000120B00001000000000000000000000000000
                800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                5555555FFFFFFFFFF5555550000000000555557777777777F5555550FFFFFFFF
                0555557F5FFFF557F5555550F0000FFF0555557F77775557F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFF5557F5555550F000FFFF0555557F77755FF7F5555550FFFFF000
                0555557F5FF5777755555550F00FF0F05555557F77557F7555555550FFFFF005
                5555557FFFFF7755555555500000005555555577777775555555555555555555
                5555555555555555555555555555555555555555555555555555}
              NumGlyphs = 2
              ParentShowHint = False
              ShowHint = True
            end
            object Label122: TLabel
              Left = 45
              Top = 83
              Width = 80
              Height = 13
              Caption = 'Terreno (Valor) :'
            end
            object Label47: TLabel
              Left = 386
              Top = 193
              Width = 119
              Height = 13
              Caption = 'Taxa de Administra'#231#227'o : '
            end
            object CU_Tx_Adm: TLabel
              Left = 575
              Top = 193
              Width = 78
              Height = 13
              BiDiMode = bdRightToLeft
              Caption = '000.000.000,00'
              ParentBiDiMode = False
            end
            object Label49: TLabel
              Left = 735
              Top = 191
              Width = 145
              Height = 13
              Caption = '% sobre Custo de Constru'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object lb_Tx_Adm: TLabel
              Left = 31
              Top = 186
              Width = 164
              Height = 13
              Caption = 'Considerar Taxa de Administra'#231#227'o'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label48: TLabel
              Left = 31
              Top = 199
              Width = 150
              Height = 13
              Caption = 'conforme '#225'rea em constru'#231#227'o :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object JvDBCheckBox3: TJvDBCheckBox
              Left = 29
              Top = 55
              Width = 14
              Height = 17
              TabStop = False
              DataField = 'cu_projetos_ck'
              DataSource = DS
              TabOrder = 10
              ValueChecked = '1'
              ValueUnchecked = '0'
            end
            object JvDBCheckBox4: TJvDBCheckBox
              Left = 30
              Top = 164
              Width = 14
              Height = 17
              TabStop = False
              DataField = 'cu_indice_ck'
              DataSource = DS
              TabOrder = 11
              ValueChecked = '1'
              ValueUnchecked = '0'
            end
            object JvDBCheckBox5: TJvDBCheckBox
              Left = 30
              Top = 136
              Width = 14
              Height = 17
              TabStop = False
              DataField = 'cu_terreno_cor_ck'
              DataSource = DS
              TabOrder = 12
              ValueChecked = '1'
              ValueUnchecked = '0'
            end
            object JvDBCheckBox6: TJvDBCheckBox
              Left = 30
              Top = 109
              Width = 14
              Height = 17
              TabStop = False
              DataField = 'cu_terreno_desemb_ck'
              DataSource = DS
              TabOrder = 13
              ValueChecked = '1'
              ValueUnchecked = '0'
            end
            object JvDBCheckBox7: TJvDBCheckBox
              Left = 372
              Top = 27
              Width = 13
              Height = 17
              TabStop = False
              DataField = 'perc_itbi_ck'
              DataSource = DS
              TabOrder = 14
              ValueChecked = '1'
              ValueUnchecked = '0'
            end
            object JvDBCheckBox8: TJvDBCheckBox
              Left = 372
              Top = 54
              Width = 13
              Height = 17
              TabStop = False
              DataField = 'perc_despesas_ck'
              DataSource = DS
              TabOrder = 15
              ValueChecked = '1'
              ValueUnchecked = '0'
            end
            object JvDBCheckBox9: TJvDBCheckBox
              Left = 372
              Top = 82
              Width = 13
              Height = 17
              TabStop = False
              DataField = 'perc_marketing_ck'
              DataSource = DS
              TabOrder = 16
              ValueChecked = '1'
              ValueUnchecked = '0'
            end
            object JvDBCheckBox10: TJvDBCheckBox
              Left = 372
              Top = 109
              Width = 13
              Height = 17
              TabStop = False
              DataField = 'perc_corretagem_ck'
              DataSource = DS
              TabOrder = 17
              ValueChecked = '1'
              ValueUnchecked = '0'
            end
            object JvDBCheckBox11: TJvDBCheckBox
              Left = 372
              Top = 137
              Width = 13
              Height = 17
              TabStop = False
              DataField = 'perc_impostos_ck'
              DataSource = DS
              TabOrder = 18
              ValueChecked = '1'
              ValueUnchecked = '0'
            end
            object JvDBCheckBox13: TJvDBCheckBox
              Left = 372
              Top = 164
              Width = 13
              Height = 17
              TabStop = False
              DataField = 'perc_assistencia_ck'
              DataSource = DS
              TabOrder = 19
              ValueChecked = '1'
              ValueUnchecked = '0'
            end
            object ed_Terreno_Valor: TDBEdit
              Left = 225
              Top = 80
              Width = 93
              Height = 21
              DataField = 'cu_terreno_valor'
              DataSource = DS
              TabOrder = 1
            end
            object ed_Terreno_Corret: TDBEdit
              Left = 225
              Top = 134
              Width = 93
              Height = 21
              DataField = 'cu_terreno_cor'
              DataSource = DS
              TabOrder = 2
            end
            object ed_Indice: TDBEdit
              Left = 225
              Top = 162
              Width = 93
              Height = 21
              DataField = 'cu_indice'
              DataSource = DS
              TabOrder = 3
            end
            object ed_Projetos: TDBEdit
              Left = 225
              Top = 53
              Width = 93
              Height = 21
              DataField = 'cu_projetos'
              DataSource = DS
              TabOrder = 0
            end
            object perc_ITBI: TDBEdit
              Left = 663
              Top = 25
              Width = 68
              Height = 21
              DataField = 'perc_itbi'
              DataSource = DS
              TabOrder = 4
            end
            object perc_Despesas: TDBEdit
              Left = 663
              Top = 52
              Width = 68
              Height = 21
              DataField = 'perc_despesas'
              DataSource = DS
              TabOrder = 5
            end
            object perc_Marketing: TDBEdit
              Left = 663
              Top = 80
              Width = 68
              Height = 21
              DataField = 'perc_marketing'
              DataSource = DS
              TabOrder = 6
            end
            object perc_Corretagem: TDBEdit
              Left = 663
              Top = 107
              Width = 68
              Height = 21
              DataField = 'perc_corretagem'
              DataSource = DS
              TabOrder = 7
            end
            object perc_Impostos: TDBEdit
              Left = 663
              Top = 135
              Width = 68
              Height = 21
              DataField = 'perc_impostos'
              DataSource = DS
              TabOrder = 8
            end
            object perc_Assistencia: TDBEdit
              Left = 663
              Top = 162
              Width = 68
              Height = 21
              DataField = 'perc_assistencia'
              DataSource = DS
              TabOrder = 9
            end
            object ed_Terreno_Desemb: TJvCalcEdit
              Left = 225
              Top = 107
              Width = 93
              Height = 21
              TabStop = False
              Color = clSilver
              DisplayFormat = '#,#.00'
              FormatOnEditing = True
              MaxLength = 10
              ReadOnly = True
              ShowButton = False
              TabOrder = 20
              DecimalPlacesAlwaysShown = False
            end
            object ed_Tx_Adm: TJvCalcEdit
              Left = 225
              Top = 189
              Width = 93
              Height = 21
              TabStop = False
              Color = clSilver
              DisplayFormat = '#,#.00'
              FormatOnEditing = True
              MaxLength = 10
              ReadOnly = True
              ShowButton = False
              TabOrder = 21
              DecimalPlacesAlwaysShown = False
            end
            object perc_TxAdministracao: TDBEdit
              Left = 663
              Top = 188
              Width = 68
              Height = 21
              DataField = 'perc_tx_adm'
              DataSource = DS
              TabOrder = 22
            end
            object JvDBCheckBox2: TJvDBCheckBox
              Left = 372
              Top = 192
              Width = 13
              Height = 17
              TabStop = False
              DataField = 'perc_tx_adm_ck'
              DataSource = DS
              TabOrder = 23
              ValueChecked = '1'
              ValueUnchecked = '0'
            end
            object JvDBCheckBox12: TJvDBCheckBox
              Left = 9
              Top = 192
              Width = 14
              Height = 17
              TabStop = False
              DataField = 'tx_adm_area_constr_ck'
              DataSource = DS
              TabOrder = 24
              ValueChecked = '1'
              ValueUnchecked = '0'
            end
          end
          object GroupBox28: TGroupBox
            Left = 601
            Top = 234
            Width = 297
            Height = 48
            TabOrder = 2
            object Label98: TLabel
              Left = 11
              Top = 19
              Width = 164
              Height = 13
              Caption = 'Valor do Terreno/Base ITBI (R$) : '
            end
            object Terreno_Valor: TDBEdit
              Left = 192
              Top = 16
              Width = 97
              Height = 21
              DataField = 'terreno_valor_itbi'
              DataSource = DS
              TabOrder = 0
            end
          end
          object GroupBox34: TGroupBox
            Left = 601
            Top = 283
            Width = 299
            Height = 48
            TabOrder = 3
            object SpeedButton8: TSpeedButton
              Left = 6
              Top = 15
              Width = 23
              Height = 22
              Hint = 'Visualizar Custo'
              Flat = True
              Glyph.Data = {
                76010000424D7601000000000000760000002800000020000000100000000100
                04000000000000010000120B0000120B00001000000000000000000000000000
                800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
                FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
                5555555FFFFFFFFFF5555550000000000555557777777777F5555550FFFFFFFF
                0555557F5FFFF557F5555550F0000FFF0555557F77775557F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
                0555557F5FFF5557F5555550F000FFFF0555557F77755FF7F5555550FFFFF000
                0555557F5FF5777755555550F00FF0F05555557F77557F7555555550FFFFF005
                5555557FFFFF7755555555500000005555555577777775555555555555555555
                5555555555555555555555555555555555555555555555555555}
              NumGlyphs = 2
              ParentShowHint = False
              ShowHint = True
              OnClick = btn_Tx_AssistClick
            end
            object JvDBCheckBox1: TJvDBCheckBox
              Left = 43
              Top = 17
              Width = 198
              Height = 17
              TabStop = False
              Caption = ' Exclulir do Custo Administrativo'
              DataField = 'custo_adm_exclusao'
              DataSource = DS
              TabOrder = 0
              ValueChecked = '1'
              ValueUnchecked = '0'
            end
          end
        end
      end
      object TabSheet6: TTabSheet
        Caption = 'Financeiro'
        ImageIndex = 5
        object edicao5: TPanel
          Left = 0
          Top = 0
          Width = 903
          Height = 460
          Align = alClient
          TabOrder = 0
          object GroupBox23: TGroupBox
            Left = 5
            Top = 3
            Width = 589
            Height = 254
            Caption = ' Taxas Financeiras '
            TabOrder = 0
            object Label57: TLabel
              Left = 19
              Top = 167
              Width = 77
              Height = 13
              Caption = 'Capital Pr'#243'prio :'
            end
            object Label58: TLabel
              Left = 19
              Top = 31
              Width = 23
              Height = 13
              Caption = 'V.P :'
            end
            object Label59: TLabel
              Left = 19
              Top = 65
              Width = 73
              Height = 13
              Caption = 'Securitiza'#231#227'o : '
            end
            object Label63: TLabel
              Left = 242
              Top = 167
              Width = 42
              Height = 13
              Caption = '% (a.a.)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label65: TLabel
              Left = 242
              Top = 31
              Width = 42
              Height = 13
              Caption = '% (a.a.)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label66: TLabel
              Left = 242
              Top = 65
              Width = 42
              Height = 13
              Caption = '% (a.a.)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object tx_CapGiro_am: TLabel
              Left = 292
              Top = 167
              Width = 93
              Height = 13
              Alignment = taRightJustify
              Caption = '000,0000 % (a.m.)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object tx_VP_am: TLabel
              Left = 293
              Top = 31
              Width = 93
              Height = 13
              Alignment = taRightJustify
              Caption = '000,0000 % (a.m.)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object tx_Securitizacao_am: TLabel
              Left = 293
              Top = 66
              Width = 93
              Height = 13
              Alignment = taRightJustify
              Caption = '000,0000 % (a.m.)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label80: TLabel
              Left = 396
              Top = 167
              Width = 47
              Height = 13
              Alignment = taRightJustify
              Caption = ' % (a.m.)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label82: TLabel
              Left = 396
              Top = 31
              Width = 47
              Height = 13
              Alignment = taRightJustify
              Caption = ' % (a.m.)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label83: TLabel
              Left = 396
              Top = 66
              Width = 47
              Height = 13
              Alignment = taRightJustify
              Caption = ' % (a.m.)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label91: TLabel
              Left = 19
              Top = 99
              Width = 125
              Height = 13
              Caption = 'Financiamento - Cliente  : '
            end
            object Label96: TLabel
              Left = 241
              Top = 99
              Width = 44
              Height = 13
              Caption = '% (a.m.)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label84: TLabel
              Left = 19
              Top = 133
              Width = 143
              Height = 13
              Caption = 'Financiamento - '#224' Produ'#231#227'o : '
            end
            object Label86: TLabel
              Left = 242
              Top = 133
              Width = 42
              Height = 13
              Caption = '% (a.a.)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object tx_FinProducao_am: TLabel
              Left = 293
              Top = 134
              Width = 93
              Height = 13
              Alignment = taRightJustify
              Caption = '000,0000 % (a.m.)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label94: TLabel
              Left = 396
              Top = 134
              Width = 47
              Height = 13
              Alignment = taRightJustify
              Caption = ' % (a.m.)'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object vl_FinProducao: TLabel
              Left = 492
              Top = 134
              Width = 78
              Height = 13
              Alignment = taRightJustify
              Caption = '111.000.000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object vl_CapGiro: TLabel
              Left = 492
              Top = 167
              Width = 78
              Height = 13
              Alignment = taRightJustify
              Caption = '111.000.000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label6: TLabel
              Left = 242
              Top = 201
              Width = 112
              Height = 13
              Caption = 'Investimento M'#225'ximo : '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object max_invest: TLabel
              Left = 492
              Top = 201
              Width = 78
              Height = 13
              Alignment = taRightJustify
              Caption = '111.000.000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label9: TLabel
              Left = 242
              Top = 223
              Width = 139
              Height = 13
              Caption = 'Maior Investimento no M'#234's : '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object max_aporte: TLabel
              Left = 492
              Top = 223
              Width = 78
              Height = 13
              Alignment = taRightJustify
              Caption = '111.000.000,00'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label53: TLabel
              Left = 499
              Top = 31
              Width = 52
              Height = 13
              Alignment = taRightJustify
              Caption = 'Considerar'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object Label54: TLabel
              Left = 525
              Top = 44
              Width = 26
              Height = 13
              Alignment = taRightJustify
              Caption = 'Juros'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object JvDBCheckBox14: TJvDBCheckBox
              Left = 453
              Top = 133
              Width = 13
              Height = 17
              TabStop = False
              DataField = 'tx_financ_producao_ck'
              DataSource = DS
              TabOrder = 5
              ValueChecked = '1'
              ValueUnchecked = '0'
            end
            object JvDBCheckBox15: TJvDBCheckBox
              Left = 453
              Top = 166
              Width = 13
              Height = 17
              TabStop = False
              DataField = 'tx_cap_giro_ck'
              DataSource = DS
              TabOrder = 6
              ValueChecked = '1'
              ValueUnchecked = '0'
            end
            object JvDBCheckBox17: TJvDBCheckBox
              Left = 453
              Top = 30
              Width = 13
              Height = 17
              TabStop = False
              DataField = 'tx_vp_ck'
              DataSource = DS
              TabOrder = 7
              ValueChecked = '1'
              ValueUnchecked = '0'
            end
            object JvDBCheckBox18: TJvDBCheckBox
              Left = 453
              Top = 64
              Width = 13
              Height = 17
              TabStop = False
              DataField = 'tx_securitizacao_ck'
              DataSource = DS
              TabOrder = 8
              ValueChecked = '1'
              ValueUnchecked = '0'
            end
            object JvDBCheckBox19: TJvDBCheckBox
              Left = 453
              Top = 98
              Width = 13
              Height = 17
              TabStop = False
              DataField = 'tx_financ_cliente_ck'
              DataSource = DS
              TabOrder = 9
              ValueChecked = '1'
              ValueUnchecked = '0'
            end
            object tx_VP: TDBEdit
              Left = 163
              Top = 28
              Width = 68
              Height = 21
              DataField = 'tx_vp'
              DataSource = DS
              TabOrder = 0
            end
            object tx_SECUR: TDBEdit
              Left = 163
              Top = 62
              Width = 68
              Height = 21
              DataField = 'tx_securitizacao'
              DataSource = DS
              TabOrder = 1
            end
            object tx_FinCliente: TDBEdit
              Left = 163
              Top = 96
              Width = 68
              Height = 21
              DataField = 'tx_financ_cliente'
              DataSource = DS
              TabOrder = 2
            end
            object tx_FinProducao: TDBEdit
              Left = 163
              Top = 130
              Width = 68
              Height = 21
              DataField = 'tx_financ_producao'
              DataSource = DS
              TabOrder = 3
            end
            object tx_CapGiro: TDBEdit
              Left = 163
              Top = 164
              Width = 68
              Height = 21
              DataField = 'tx_cap_giro'
              DataSource = DS
              TabOrder = 4
            end
            object JvDBCheckBox20: TJvDBCheckBox
              Left = 557
              Top = 37
              Width = 17
              Height = 17
              TabStop = False
              DataField = 'ck_vpcomjuros'
              DataSource = DS
              TabOrder = 10
              ValueChecked = '1'
              ValueUnchecked = '0'
            end
          end
          object GroupBox24: TGroupBox
            Left = 600
            Top = 70
            Width = 298
            Height = 143
            Caption = ' Financiamento ('#224' Produ'#231#227'o)  '
            TabOrder = 2
            object Label88: TLabel
              Left = 21
              Top = 73
              Width = 59
              Height = 13
              Caption = '% Vendido :'
            end
            object Label89: TLabel
              Left = 21
              Top = 39
              Width = 73
              Height = 13
              Caption = '% Constru'#237'do :'
            end
            object Label90: TLabel
              Left = 21
              Top = 106
              Width = 90
              Height = 13
              Caption = '% Financiamento :'
            end
            object DBEdit34: TDBEdit
              Left = 168
              Top = 36
              Width = 105
              Height = 21
              DataField = 'financ_perc_construido'
              DataSource = DS
              TabOrder = 0
            end
            object DBEdit35: TDBEdit
              Left = 168
              Top = 70
              Width = 105
              Height = 21
              DataField = 'financ_perc_vendido'
              DataSource = DS
              TabOrder = 1
            end
            object DBEdit36: TDBEdit
              Left = 168
              Top = 103
              Width = 105
              Height = 21
              DataField = 'financ_perc_financiado'
              DataSource = DS
              TabOrder = 2
            end
          end
          object GroupBox26: TGroupBox
            Left = 601
            Top = 222
            Width = 297
            Height = 108
            Caption = ' Condi'#231#245'es para Pagamento do (financ. '#224' Produ'#231#227'o) '
            TabOrder = 3
            object Label69: TLabel
              Left = 20
              Top = 37
              Width = 131
              Height = 13
              Caption = 'Car'#234'ncia para pagamento :'
            end
            object Label92: TLabel
              Left = 20
              Top = 71
              Width = 121
              Height = 13
              Caption = 'Quantidade de parcelas :'
            end
            object Label70: TLabel
              Left = 246
              Top = 37
              Width = 30
              Height = 13
              Caption = 'meses'
            end
            object DBEdit17: TDBEdit
              Left = 166
              Top = 34
              Width = 68
              Height = 21
              DataField = 'financ_carencia'
              DataSource = DS
              MaxLength = 3
              TabOrder = 0
            end
            object DBEdit18: TDBEdit
              Left = 167
              Top = 67
              Width = 68
              Height = 21
              DataField = 'financ_parcelas'
              DataSource = DS
              MaxLength = 3
              TabOrder = 1
            end
          end
          object GroupBox33: TGroupBox
            Left = 5
            Top = 332
            Width = 285
            Height = 125
            Caption = ' Terrreneiro '
            TabOrder = 4
            object Label108: TLabel
              Left = 20
              Top = 23
              Width = 115
              Height = 13
              Caption = 'Valor do Investimento : '
            end
            object Label109: TLabel
              Left = 20
              Top = 49
              Width = 69
              Height = 13
              Caption = 'Pre'#231'o do m2 : '
            end
            object Label111: TLabel
              Left = 20
              Top = 75
              Width = 119
              Height = 13
              Caption = 'Percentual da Permuta : '
            end
            object Label110: TLabel
              Left = 20
              Top = 101
              Width = 104
              Height = 13
              Caption = 'Percentual s/ Custo : '
            end
            object ed_Terreneiro_Invest: TDBEdit
              Left = 173
              Top = 20
              Width = 100
              Height = 21
              DataField = 'terreneiro_invest'
              DataSource = DS
              TabOrder = 0
              OnExit = ed_Terreneiro_InvestExit
            end
            object ed_Terreneiro_Valor_m2: TDBEdit
              Left = 173
              Top = 47
              Width = 100
              Height = 21
              DataField = 'terreneiro_valor_m2'
              DataSource = DS
              TabOrder = 1
              OnExit = ed_Terreneiro_Valor_m2Exit
            end
            object ed_Terreneiro_Perc_Perm: TEdit
              Left = 173
              Top = 74
              Width = 100
              Height = 21
              BiDiMode = bdRightToLeft
              Color = clSilver
              ParentBiDiMode = False
              ReadOnly = True
              TabOrder = 2
            end
            object ed_Terreneiro_Perc_Custo: TEdit
              Left = 173
              Top = 98
              Width = 100
              Height = 21
              BiDiMode = bdRightToLeft
              Color = clSilver
              ParentBiDiMode = False
              ReadOnly = True
              TabOrder = 3
            end
          end
          object GroupBox31: TGroupBox
            Left = 296
            Top = 332
            Width = 299
            Height = 125
            Caption = ' Permuta Financeira '
            TabOrder = 5
            object Label102: TLabel
              Left = 37
              Top = 23
              Width = 139
              Height = 13
              Caption = 'Percentual sobre a Receita : '
            end
            object DBEdit39: TDBEdit
              Left = 184
              Top = 20
              Width = 100
              Height = 21
              DataField = 'permu_fin_perc_receita'
              DataSource = DS
              TabOrder = 0
            end
            object GroupBox22: TGroupBox
              Left = 3
              Top = 47
              Width = 293
              Height = 75
              Caption = ' Participa'#231#227'o do Propriet'#225'rio '
              TabOrder = 1
              object Label104: TLabel
                Left = 34
                Top = 48
                Width = 115
                Height = 13
                Caption = 'Sobre % da Comiss'#227'o : '
              end
              object Label112: TLabel
                Left = 34
                Top = 20
                Width = 117
                Height = 13
                Caption = 'Sobre % do Marketing : '
              end
              object DBEdit40: TDBEdit
                Left = 181
                Top = 45
                Width = 100
                Height = 21
                DataField = 'permu_fin_perc_comissao'
                DataSource = DS
                TabOrder = 1
              end
              object DBEdit41: TDBEdit
                Left = 181
                Top = 17
                Width = 100
                Height = 21
                DataField = 'permu_fin_perc_marketing'
                DataSource = DS
                TabOrder = 0
              end
            end
          end
          object GroupBox32: TGroupBox
            Left = 600
            Top = 3
            Width = 298
            Height = 60
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            object Label2: TLabel
              Left = 21
              Top = 26
              Width = 132
              Height = 13
              Caption = 'Participa'#231#227'o do Investidor :'
            end
            object DBEdit25: TDBEdit
              Left = 168
              Top = 23
              Width = 105
              Height = 21
              DataField = 'investidor_partic'
              DataSource = DS
              MaxLength = 3
              TabOrder = 0
            end
          end
          object GroupBox36: TGroupBox
            Left = 5
            Top = 263
            Width = 590
            Height = 63
            TabOrder = 6
            object Label51: TLabel
              Left = 19
              Top = 28
              Width = 88
              Height = 13
              Caption = #193'rea Permutada : '
            end
            object Label52: TLabel
              Left = 294
              Top = 28
              Width = 14
              Height = 13
              Caption = 'm2'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clTeal
              Font.Height = -11
              Font.Name = 'Tahoma'
              Font.Style = []
              ParentFont = False
            end
            object DBEdit7: TDBEdit
              Left = 163
              Top = 25
              Width = 121
              Height = 21
              DataField = 'area_permutada'
              DataSource = DS
              TabOrder = 0
            end
          end
        end
      end
    end
    object Panel8: TPanel
      Left = -5
      Top = 28
      Width = 405
      Height = 35
      TabOrder = 0
      object Label95: TLabel
        Left = 12
        Top = 10
        Width = 87
        Height = 13
        Caption = 'Empreendimento :'
      end
      object btn_MostraEmpreend: TSpeedButton
        Left = 373
        Top = 7
        Width = 21
        Height = 21
        Hint = 'Escolher Empreendimento'
        Enabled = False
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
        OnClick = btn_MostraEmpreendClick
      end
      object Empreendimento: TDBEdit
        Left = 105
        Top = 7
        Width = 268
        Height = 21
        TabStop = False
        CharCase = ecUpperCase
        DataField = 'NOME'
        DataSource = Viab_Empreend.DS
        ReadOnly = True
        TabOrder = 0
      end
    end
    object Panel9: TPanel
      Left = 400
      Top = 28
      Width = 510
      Height = 35
      TabOrder = 2
      object btn_MostraPlanilhas: TSpeedButton
        Left = 482
        Top = 8
        Width = 21
        Height = 21
        Hint = 'Escolher Estudo'
        Enabled = False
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
        OnClick = btn_MostraPlanilhasClick
      end
      object edicao0: TPanel
        Left = 5
        Top = 4
        Width = 475
        Height = 29
        BevelOuter = bvNone
        Ctl3D = True
        ParentCtl3D = False
        TabOrder = 0
        object Label97: TLabel
          Left = 9
          Top = 6
          Width = 48
          Height = 13
          Caption = 'Estudos : '
        end
        object Label74: TLabel
          Left = 147
          Top = 6
          Width = 56
          Height = 13
          Caption = 'Descri'#231#227'o : '
        end
        object Planilha: TDBEdit
          Left = 206
          Top = 3
          Width = 268
          Height = 21
          CharCase = ecUpperCase
          DataField = 'descricao'
          DataSource = DS
          TabOrder = 0
        end
        object estudox: TEdit
          Left = 63
          Top = 3
          Width = 50
          Height = 21
          TabStop = False
          Color = clSilver
          ReadOnly = True
          TabOrder = 1
        end
      end
    end
    object Panel10: TPanel
      Left = 605
      Top = 423
      Width = 299
      Height = 121
      BevelInner = bvRaised
      BevelOuter = bvLowered
      Color = clCream
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      object Shape2: TShape
        Left = 0
        Top = 17
        Width = 297
        Height = 104
        Brush.Style = bsClear
        Pen.Color = clGreen
      end
      object Label17: TLabel
        Left = 37
        Top = 53
        Width = 85
        Height = 13
        Caption = 'CUSTO TOTAL : '
        Color = clCream
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object SpeedButton5: TSpeedButton
        Left = 7
        Top = 48
        Width = 23
        Height = 22
        Enabled = False
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
          5555555FFFFFFFFFF5555550000000000555557777777777F5555550FFFFFFFF
          0555557F5FFFF557F5555550F0000FFF0555557F77775557F5555550FFFFFFFF
          0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
          0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
          0555557F5FFF5557F5555550F000FFFF0555557F77755FF7F5555550FFFFF000
          0555557F5FF5777755555550F00FF0F05555557F77557F7555555550FFFFF005
          5555557FFFFF7755555555500000005555555577777775555555555555555555
          5555555555555555555555555555555555555555555555555555}
        NumGlyphs = 2
        ParentFont = False
      end
      object ca_custos: TLabel
        Left = 189
        Top = 53
        Width = 86
        Height = 13
        BiDiMode = bdRightToLeft
        Caption = '000.000.000,00'
        Color = clCream
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentBiDiMode = False
        ParentColor = False
        ParentFont = False
      end
      object Label106: TLabel
        Left = 37
        Top = 29
        Width = 107
        Height = 13
        Caption = 'RECEITA L'#205'QUIDA : '
        Color = clCream
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object SpeedButton6: TSpeedButton
        Left = 7
        Top = 24
        Width = 23
        Height = 22
        Enabled = False
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
          5555555FFFFFFFFFF5555550000000000555557777777777F5555550FFFFFFFF
          0555557F5FFFF557F5555550F0000FFF0555557F77775557F5555550FFFFFFFF
          0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
          0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
          0555557F5FFF5557F5555550F000FFFF0555557F77755FF7F5555550FFFFF000
          0555557F5FF5777755555550F00FF0F05555557F77557F7555555550FFFFF005
          5555557FFFFF7755555555500000005555555577777775555555555555555555
          5555555555555555555555555555555555555555555555555555}
        NumGlyphs = 2
        ParentFont = False
      end
      object ca_Receita: TLabel
        Left = 189
        Top = 29
        Width = 86
        Height = 13
        BiDiMode = bdRightToLeft
        Caption = '000.000.000,00'
        Color = clCream
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentBiDiMode = False
        ParentColor = False
        ParentFont = False
      end
      object Label124: TLabel
        Left = 37
        Top = 77
        Width = 97
        Height = 13
        Caption = 'LUCRO L'#205'QUIDO : '
        Color = clCream
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object SpeedButton7: TSpeedButton
        Left = 7
        Top = 72
        Width = 23
        Height = 22
        Enabled = False
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
          5555555FFFFFFFFFF5555550000000000555557777777777F5555550FFFFFFFF
          0555557F5FFFF557F5555550F0000FFF0555557F77775557F5555550FFFFFFFF
          0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
          0555557F5FFFFFF7F5555550F000000F0555557F77777757F5555550FFFFFFFF
          0555557F5FFF5557F5555550F000FFFF0555557F77755FF7F5555550FFFFF000
          0555557F5FF5777755555550F00FF0F05555557F77557F7555555550FFFFF005
          5555557FFFFF7755555555500000005555555577777775555555555555555555
          5555555555555555555555555555555555555555555555555555}
        NumGlyphs = 2
        ParentFont = False
      end
      object ca_lucro_valor: TLabel
        Left = 189
        Top = 77
        Width = 86
        Height = 13
        BiDiMode = bdRightToLeft
        Caption = '000.000.000,00'
        Color = clCream
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentBiDiMode = False
        ParentColor = False
        ParentFont = False
      end
      object ca_lucro_perc: TLabel
        Left = 189
        Top = 101
        Width = 86
        Height = 13
        BiDiMode = bdRightToLeft
        Caption = '000.000.000,00'
        Color = clCream
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentBiDiMode = False
        ParentColor = False
        ParentFont = False
      end
      object Label39: TLabel
        Left = 279
        Top = 101
        Width = 13
        Height = 13
        BiDiMode = bdRightToLeft
        Caption = '%'
        Color = clCream
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentBiDiMode = False
        ParentColor = False
        ParentFont = False
      end
      object Shape1: TShape
        Left = 0
        Top = 1
        Width = 297
        Height = 17
        Brush.Color = clMoneyGreen
        Pen.Color = clGreen
      end
      object res_titulo: TLabel
        Left = 101
        Top = 3
        Width = 90
        Height = 13
        Caption = 'Resultados a VP'
        Color = clMoneyGreen
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object res_botao: TSpeedButton
        Left = -2
        Top = 2
        Width = 299
        Height = 93
        Hint = 'Alternar Tipo do Resultado'
        Flat = True
        ParentShowHint = False
        ShowHint = False
        OnClick = res_botaoClick
      end
      object Label46: TLabel
        Left = 13
        Top = 101
        Width = 49
        Height = 13
        Caption = 'm2 total : '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object m2_total: TLabel
        Left = 68
        Top = 101
        Width = 49
        Height = 13
        Caption = 'm2 total : '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
    end
  end
  inherited CoolBar1: TCoolBar
    Width = 832
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        Width = 828
      end>
    ExplicitWidth = 832
    inherited ToolBar1: TToolBar
      Width = 815
      ExplicitWidth = 815
      inherited btn_Pesquisar: TToolButton
        OnClick = btn_PesquisarClick
      end
    end
  end
  inherited barra: TStatusBar
    Top = 707
    Width = 916
    Height = 19
    ExplicitTop = 707
    ExplicitWidth = 916
    ExplicitHeight = 19
  end
  inherited GroupBox20: TGroupBox
    Left = 830
    ExplicitLeft = 830
    inherited salvarx: TLabel
      Left = 33
      ExplicitLeft = 33
    end
  end
  inherited Timer1: TTimer
    Left = 448
  end
  inherited ImageList1: TImageList
    Left = 480
  end
  inherited qryCadastro: TZQuery
    SQL.Strings = (
      'select * from viab_estudos where id_estudo = :id_estudo')
    Params = <
      item
        DataType = ftUnknown
        Name = 'id_estudo'
        ParamType = ptUnknown
      end>
    Left = 368
    Top = 0
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'id_estudo'
        ParamType = ptUnknown
      end>
    object qryCadastroid_estudo: TIntegerField
      FieldName = 'id_estudo'
      Required = True
    end
    object qryCadastrodescricao: TStringField
      FieldName = 'descricao'
      Size = 50
    end
    object qryCadastrotipo_preco_venda: TIntegerField
      FieldName = 'tipo_preco_venda'
    end
    object qryCadastroarea_real_total: TFloatField
      FieldName = 'area_real_total'
      DisplayFormat = '#,0.00'
      EditFormat = '0.00'
    end
    object qryCadastroarea_priv_total: TFloatField
      FieldName = 'area_priv_total'
      DisplayFormat = '#,0.00'
      EditFormat = '0.00'
    end
    object qryCadastrototal_garagens: TIntegerField
      FieldName = 'total_garagens'
    end
    object qryCadastroterreneiro_invest: TFloatField
      FieldName = 'terreneiro_invest'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastroterreneiro_valor_m2: TFloatField
      FieldName = 'terreneiro_valor_m2'
      DisplayFormat = '#,0.00'
      EditFormat = '0.00'
    end
    object qryCadastropermu_fin_perc_receita: TFloatField
      FieldName = 'permu_fin_perc_receita'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastropermu_fin_perc_comissao: TFloatField
      FieldName = 'permu_fin_perc_comissao'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastropermu_fin_perc_marketing: TFloatField
      FieldName = 'permu_fin_perc_marketing'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastroinvestidor_partic: TFloatField
      FieldName = 'investidor_partic'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastroato_perc: TFloatField
      FieldName = 'ato_perc'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastroato_qtde: TIntegerField
      FieldName = 'ato_qtde'
    end
    object qryCadastroparc_perc: TFloatField
      FieldName = 'parc_perc'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastroparc_qtde: TIntegerField
      FieldName = 'parc_qtde'
    end
    object qryCadastroparc_apos: TIntegerField
      FieldName = 'parc_apos'
    end
    object qryCadastroref_perc: TFloatField
      FieldName = 'ref_perc'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastroref_qtde: TIntegerField
      FieldName = 'ref_qtde'
    end
    object qryCadastroref_interv: TIntegerField
      FieldName = 'ref_interv'
    end
    object qryCadastrocha_perc: TFloatField
      FieldName = 'cha_perc'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastrocha_apos: TIntegerField
      FieldName = 'cha_apos'
    end
    object qryCadastrofin_perc: TFloatField
      FieldName = 'fin_perc'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastrofin_qtde: TIntegerField
      FieldName = 'fin_qtde'
    end
    object qryCadastrofin_apos: TIntegerField
      FieldName = 'fin_apos'
    end
    object qryCadastrofin_inicio_ck: TIntegerField
      FieldName = 'fin_inicio_ck'
    end
    object qryCadastrodt_base: TStringField
      FieldName = 'dt_base'
      Size = 7
    end
    object qryCadastropre_lancamento: TIntegerField
      FieldName = 'pre_lancamento'
    end
    object qryCadastrolancamento: TIntegerField
      FieldName = 'lancamento'
    end
    object qryCadastroinicio_construcao: TIntegerField
      FieldName = 'inicio_construcao'
    end
    object qryCadastrotempo_construcao: TIntegerField
      FieldName = 'tempo_construcao'
    end
    object qryCadastromargem_negocial: TFloatField
      FieldName = 'margem_negocial'
    end
    object qryCadastroarea_equivalente_perc: TFloatField
      FieldName = 'area_equivalente_perc'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastrocusto_m2_valor: TFloatField
      FieldName = 'custo_m2_valor'
      DisplayFormat = '#,0.00'
      EditFormat = '0.00'
    end
    object qryCadastrocusto_m2_tipo: TIntegerField
      FieldName = 'custo_m2_tipo'
    end
    object qryCadastrohistorico_valor_indicex: TStringField
      FieldName = 'historico_valor_indicex'
      ReadOnly = True
      Size = 50
    end
    object qryCadastrohistorico_valor_cub: TFloatField
      FieldName = 'historico_valor_cub'
      DisplayFormat = '#,0.00'
      EditFormat = '0.00'
    end
    object qryCadastrocu_projetos: TFloatField
      FieldName = 'cu_projetos'
      DisplayFormat = '#,0.00'
      EditFormat = '0.00'
    end
    object qryCadastrocu_projetos_ck: TIntegerField
      FieldName = 'cu_projetos_ck'
    end
    object qryCadastrocu_terreno_valor: TFloatField
      FieldName = 'cu_terreno_valor'
      DisplayFormat = '#,0.00'
      EditFormat = '0.00'
    end
    object qryCadastrocu_terreno_desemb: TFloatField
      FieldName = 'cu_terreno_desemb'
      DisplayFormat = '#,0.00'
      EditFormat = '0.00'
    end
    object qryCadastrocu_terreno_desemb_ck: TIntegerField
      FieldName = 'cu_terreno_desemb_ck'
    end
    object qryCadastrocu_terreno_cor: TFloatField
      FieldName = 'cu_terreno_cor'
      DisplayFormat = '#,0.00'
      EditFormat = '0.00'
    end
    object qryCadastrocu_terreno_cor_ck: TIntegerField
      FieldName = 'cu_terreno_cor_ck'
    end
    object qryCadastrocu_indice: TFloatField
      FieldName = 'cu_indice'
      DisplayFormat = '#,0.00'
      EditFormat = '0.00'
    end
    object qryCadastrocu_indice_ck: TIntegerField
      FieldName = 'cu_indice_ck'
    end
    object qryCadastroperc_itbi: TFloatField
      FieldName = 'perc_itbi'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastroperc_itbi_ck: TIntegerField
      FieldName = 'perc_itbi_ck'
    end
    object qryCadastroperc_despesas: TFloatField
      FieldName = 'perc_despesas'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastroperc_despesas_ck: TIntegerField
      FieldName = 'perc_despesas_ck'
    end
    object qryCadastroperc_marketing: TFloatField
      FieldName = 'perc_marketing'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastroperc_marketing_ck: TIntegerField
      FieldName = 'perc_marketing_ck'
    end
    object qryCadastroperc_corretagem: TFloatField
      FieldName = 'perc_corretagem'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastroperc_corretagem_ck: TIntegerField
      FieldName = 'perc_corretagem_ck'
    end
    object qryCadastroperc_impostos: TFloatField
      FieldName = 'perc_impostos'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastroperc_impostos_ck: TIntegerField
      FieldName = 'perc_impostos_ck'
    end
    object qryCadastroperc_tx_adm: TFloatField
      FieldName = 'perc_tx_adm'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastroperc_tx_adm_ck: TIntegerField
      FieldName = 'perc_tx_adm_ck'
    end
    object qryCadastroperc_assistencia: TFloatField
      FieldName = 'perc_assistencia'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastroperc_assistencia_ck: TIntegerField
      FieldName = 'perc_assistencia_ck'
    end
    object qryCadastroterreno_valor_itbi: TFloatField
      FieldName = 'terreno_valor_itbi'
      DisplayFormat = '#,0.00'
      EditFormat = '0.00'
    end
    object qryCadastrotx_vp: TFloatField
      FieldName = 'tx_vp'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastrotx_vp_ck: TIntegerField
      FieldName = 'tx_vp_ck'
    end
    object qryCadastrotx_securitizacao: TFloatField
      FieldName = 'tx_securitizacao'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastrotx_securitizacao_ck: TIntegerField
      FieldName = 'tx_securitizacao_ck'
    end
    object qryCadastrotx_financ_cliente: TFloatField
      FieldName = 'tx_financ_cliente'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastrotx_financ_cliente_ck: TIntegerField
      FieldName = 'tx_financ_cliente_ck'
    end
    object qryCadastrotx_financ_producao: TFloatField
      FieldName = 'tx_financ_producao'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastrotx_financ_producao_ck: TIntegerField
      FieldName = 'tx_financ_producao_ck'
    end
    object qryCadastrotx_cap_giro: TFloatField
      FieldName = 'tx_cap_giro'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastrotx_cap_giro_ck: TIntegerField
      FieldName = 'tx_cap_giro_ck'
    end
    object qryCadastrofinanc_perc_construido: TFloatField
      FieldName = 'financ_perc_construido'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastrofinanc_perc_vendido: TFloatField
      FieldName = 'financ_perc_vendido'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastrofinanc_perc_financiado: TFloatField
      FieldName = 'financ_perc_financiado'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastrofinanc_carencia: TIntegerField
      FieldName = 'financ_carencia'
    end
    object qryCadastrofinanc_parcelas: TIntegerField
      FieldName = 'financ_parcelas'
    end
    object qryCadastroid_viab_empreend: TIntegerField
      FieldName = 'id_viab_empreend'
    end
    object qryCadastroterreno_area: TFloatField
      FieldName = 'terreno_area'
      DisplayFormat = '#,0.00'
      EditFormat = '0.00'
    end
    object qryCadastrocusto_adm_exclusao: TIntegerField
      FieldName = 'custo_adm_exclusao'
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
    object qryCadastroreceita_tipo: TIntegerField
      FieldName = 'receita_tipo'
    end
    object qryCadastrosimulacao_preco01_m2: TFloatField
      FieldName = 'simulacao_preco01_m2'
      DisplayFormat = '#,0.00'
      EditFormat = '0.00'
    end
    object qryCadastrosimulacao_preco02_m2: TFloatField
      FieldName = 'simulacao_preco02_m2'
      DisplayFormat = '#,0.00'
      EditFormat = '0.00'
    end
    object qryCadastrosimulacao_preco03_m2: TFloatField
      FieldName = 'simulacao_preco03_m2'
      DisplayFormat = '#,0.00'
      EditFormat = '0.00'
    end
    object qryCadastrosimulacao_preco04_m2: TFloatField
      FieldName = 'simulacao_preco04_m2'
      DisplayFormat = '#,0.00'
      EditFormat = '0.00'
    end
    object qryCadastrotx_adm_area_constr_ck: TIntegerField
      FieldName = 'tx_adm_area_constr_ck'
    end
    object qryCadastrohistorico_valor_indice: TFloatField
      FieldName = 'historico_valor_indice'
      DisplayFormat = '#,0.00'
      EditFormat = '0.00'
    end
    object qryCadastroarea_permutada: TFloatField
      FieldName = 'area_permutada'
      DisplayFormat = '#,0.0000'
      EditFormat = '0.0000'
    end
    object qryCadastrock_vpcomjuros: TSmallintField
      FieldName = 'ck_vpcomjuros'
    end
  end
  inherited DS: TDataSource
    Left = 592
    Top = 0
  end
  inherited qryAuxiliar: TZQuery
    OnNewRecord = qryAuxiliarNewRecord
    Left = 640
    Top = 0
  end
  object ActionList1: TActionList
    Left = 408
    object All_Empreendimentos: TAction
      Caption = 'All_Empreendimentos'
      OnExecute = All_EmpreendimentosExecute
    end
    object All_Planilhas: TAction
      Caption = 'All_Planilhas'
      OnExecute = All_PlanilhasExecute
    end
    object Planilha_Mostrar: TAction
      Caption = 'Planilha_Mostrar'
      OnExecute = Planilha_MostrarExecute
    end
    object Config_Mostrar: TAction
      Caption = 'Config_Mostrar'
      OnExecute = Config_MostrarExecute
    end
    object ParamVendas_Mostrar: TAction
      Caption = 'ParamVendas_Mostrar'
      OnExecute = ParamVendas_MostrarExecute
    end
    object Veloc_Mostrar: TAction
      Caption = 'Veloc_Mostrar'
      OnExecute = Veloc_MostrarExecute
    end
    object Veloc_SomarPercentuais: TAction
      Caption = 'Veloc_SomarPercentuais'
      OnExecute = Veloc_SomarPercentuaisExecute
    end
    object Veloc_Periodos: TAction
      Caption = 'Veloc_Periodos'
      OnExecute = Veloc_PeriodosExecute
    end
    object Constru_Mostrar: TAction
      Caption = 'Constru_Mostrar'
      OnExecute = Constru_MostrarExecute
    end
    object Distrib_Mostrar: TAction
      Caption = 'Distrib_Mostrar'
      OnExecute = Distrib_MostrarExecute
    end
    object Imp_Vendas: TAction
      Caption = 'Imp_Vendas'
      OnExecute = Imp_VendasExecute
    end
    object Imp_Custos_All: TAction
      Caption = 'Imp_Custos_All'
      OnExecute = Imp_Custos_AllExecute
    end
    object Imp_Resumo: TAction
      Caption = 'Imp_Resumo'
      OnExecute = Imp_ResumoExecute
    end
    object Imp_Parametros: TAction
      Caption = 'Imp_Parametros'
      OnExecute = Imp_ParametrosExecute
    end
    object Imp_Tabela: TAction
      Caption = 'Imp_Tabela'
      OnExecute = Imp_TabelaExecute
    end
    object Imp_Fluxo: TAction
      Caption = 'Imp_Fluxo'
      OnExecute = Imp_FluxoExecute
    end
    object Imp_Custo: TAction
      Caption = 'Imp_Custo'
      OnExecute = Imp_CustoExecute
    end
    object Planilha_Salvar_Arredondamento: TAction
      Caption = 'Planilha_Salvar_Arredondamento'
      OnExecute = Planilha_Salvar_ArredondamentoExecute
    end
    object Terreneiro_Calc: TAction
      Caption = 'Terreneiro_Calc'
      OnExecute = Terreneiro_CalcExecute
    end
    object Planilha_Limpar: TAction
      Caption = 'Planilha_Limpar'
      OnExecute = Planilha_LimparExecute
    end
    object Resumo_Mostrar: TAction
      Caption = 'Resumo_Mostrar'
      OnExecute = Resumo_MostrarExecute
    end
    object Custo_Adm_Monta: TAction
      Caption = 'Custo_Adm_Monta'
      OnExecute = Custo_Adm_MontaExecute
    end
    object Custo_Adm_Areas_Excel: TAction
      Caption = 'Excel_Custo_Adm_Areas'
    end
    object Imp_Custo_Adm_Areas: TAction
      Caption = 'Imp_Custo_Adm_Areas'
    end
    object Mostra_Custo_Adm_Areas: TAction
      Caption = 'Mostra_Custo_Adm_Areas'
      OnExecute = Mostra_Custo_Adm_AreasExecute
    end
    object Imp_Resumo_Urbanismo: TAction
      Caption = 'Imp_Resumo_Urbanismo'
      OnExecute = Imp_Resumo_UrbanismoExecute
    end
    object Imp_Excel: TAction
      Caption = 'Imp_Excel'
      OnExecute = Imp_ExcelExecute
    end
  end
  object i: TMainMenu
    Left = 520
    object mnu_Empreendimento: TMenuItem
      Caption = 'Cadastros'
      object Empreendimento1: TMenuItem
        Caption = 'Empreendimento'
        OnClick = Empreendimento1Click
      end
      object Curva1: TMenuItem
        Caption = 'Curva'
        OnClick = Curva1Click
      end
      object Custo1: TMenuItem
        Caption = 'Custo'
        OnClick = Custo1Click
      end
      object CustoAdministrativo1: TMenuItem
        Caption = 'Custo Administrativo'
        OnClick = CustoAdministrativo1Click
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object ExportarEstudo1: TMenuItem
        Caption = 'Exportar Estudo'
        OnClick = ExportarEstudo1Click
      end
    end
    object Consultas1: TMenuItem
      Caption = 'Relat'#243'rios'
      object mnu_Resumo: TMenuItem
        Caption = 'Resumo'
        OnClick = mnu_ResumoClick
      end
      object mnu_Resumo_Invest: TMenuItem
        Caption = 'Resumo Investidor'
        OnClick = mnu_Resumo_InvestClick
      end
      object FluxodeCaixaPermutas2: TMenuItem
        Caption = 'Fluxo de Caixa c/ Juros Cliente'
        OnClick = FluxodeCaixaPermutas2Click
      end
      object FluxodeCaixaPermutas1: TMenuItem
        Caption = 'Fluxo de Caixa (Permutas)'
      end
      object mnu_Custos: TMenuItem
        Caption = 'Custos'
        OnClick = mnu_CustosClick
      end
      object mnu_Curvas: TMenuItem
        Caption = 'Curvas'
      end
      object mnu_Quadros: TMenuItem
        Caption = 'Par'#226'metros dos Custos'
        OnClick = mnu_QuadrosClick
      end
      object mnu_Tabela: TMenuItem
        Caption = 'Tabela de Vendas'
        OnClick = mnu_TabelaClick
      end
      object mnu_Vendas: TMenuItem
        Caption = 'Vendas'
        OnClick = mnu_VendasClick
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object CustoAdministrativoreas1: TMenuItem
        Caption = 'Custo Administrativo - '#193'reas'
        OnClick = CustoAdministrativoreas1Click
      end
      object N3: TMenuItem
        Caption = '-'
      end
      object Excel1: TMenuItem
        Caption = 'Fluxo - Excel'
        OnClick = Excel1Click
      end
      object All1: TMenuItem
        Caption = 'Fluxo (multi) - Excel'
        OnClick = All1Click
      end
    end
    object Sair1: TMenuItem
    end
  end
  object qryAuxiliar2: TZQuery
    Connection = DM.ZConnection
    SQL.Strings = (
      '')
    Params = <>
    Left = 680
  end
  object qryAuxiliar3: TZQuery
    Connection = DM.ZConnection
    SQL.Strings = (
      '')
    Params = <>
    Left = 728
  end
  object dsAgrupamentos: TDataSource
    DataSet = qryCadastro
    OnStateChange = DSStateChange
    Left = 376
    Top = 472
  end
end
