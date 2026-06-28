inherited Viab_Config_Agrupamentos: TViab_Config_Agrupamentos
  Caption = 'Agrupamentos'
  ExplicitWidth = 560
  PixelsPerInch = 96
  TextHeight = 13
  inherited edicao: TPanel
    inherited GRID: TDBGrid
      Columns = <
        item
          Expanded = False
          FieldName = 'id_agrupamento'
          Visible = False
        end
        item
          Expanded = False
          FieldName = 'descricao'
          Title.Alignment = taCenter
          Title.Caption = 'Descri'#231#227'o'
          Width = 476
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'id_estudo'
          Visible = False
        end>
    end
  end
  inherited qryCadastro: TZQuery
    SQL.Strings = (
      
        'select * from viab_agrupamentos where id_agrupamento = :id_agrup' +
        'amento')
    Params = <
      item
        DataType = ftUnknown
        Name = 'id_agrupamento'
        ParamType = ptUnknown
      end>
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'id_agrupamento'
        ParamType = ptUnknown
      end>
    object qryCadastroid_agrupamento: TIntegerField
      FieldName = 'id_agrupamento'
      Required = True
    end
    object qryCadastrodescricao: TStringField
      FieldName = 'descricao'
      Size = 50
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
  end
end
