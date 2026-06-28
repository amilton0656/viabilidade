inherited Viab_Tipos: TViab_Tipos
  Caption = 'Tipos'
  ExplicitWidth = 560
  PixelsPerInch = 96
  TextHeight = 13
  inherited edicao: TPanel
    inherited GRID: TDBGrid
      Width = 515
      Columns = <
        item
          Expanded = False
          FieldName = 'id_tipo'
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
  end
  inherited qryCadastro: TZQuery
    SQL.Strings = (
      'select * from VIAB_TIPOS order by DESCRICAO')
    Params = <>
    ParamData = <>
    object qryCadastroid_tipo: TIntegerField
      FieldName = 'id_tipo'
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
