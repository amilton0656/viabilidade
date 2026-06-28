inherited Viab_Custo_Adm_Mostrar: TViab_Custo_Adm_Mostrar
  Caption = 'Estudos com Custo Administrativo'
  PixelsPerInch = 96
  TextHeight = 13
  inherited GRID: TDBGrid
    Left = 8
    Top = 8
    Width = 456
    Height = 417
    DataSource = DS
    Columns = <
      item
        Expanded = False
        Visible = True
      end
      item
        Expanded = False
        Visible = True
      end>
  end
  object DS: TDataSource
    DataSet = Viab_Estudo.qryAuxiliar
    Left = 264
    Top = 152
  end
end
