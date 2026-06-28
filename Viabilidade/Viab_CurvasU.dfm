inherited Viab_Curvas: TViab_Curvas
  Caption = 'Curvas da Constru'#231#227'o'
  ClientHeight = 401
  ExplicitWidth = 560
  ExplicitHeight = 435
  PixelsPerInch = 96
  TextHeight = 13
  inherited edicao: TPanel
    Height = 381
    ExplicitHeight = 381
    inherited GRID: TDBGrid
      OnDblClick = GRIDDblClick
      Columns = <
        item
          Expanded = False
          FieldName = 'S_USUARIO'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'HOJED'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'HOJEH'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'ID_ETAPA_CONFIG'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'ID_VIAB_EMPREEND'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'ID_VIAB_PLANILHA'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'descricao'
          Title.Alignment = taCenter
          Title.Caption = 'Descri'#231#227'o'
          Width = 485
          Visible = True
        end>
    end
    object btn_Meses: TButton
      Left = 16
      Top = 350
      Width = 116
      Height = 25
      Caption = 'Meses'
      TabOrder = 1
      OnClick = btn_MesesClick
    end
  end
  inherited barra: TStatusBar
    Top = 381
    ExplicitTop = 381
  end
  inherited qryCadastro: TZQuery
    SQL.Strings = (
      'select * from viab_curvas order by descricao')
    Params = <>
    ParamData = <>
    object qryCadastroid_curva: TIntegerField
      FieldName = 'id_curva'
      Required = True
    end
    object qryCadastrodescricao: TStringField
      FieldName = 'descricao'
      Size = 50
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
