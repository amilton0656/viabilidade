object Viab_Agrupamentos_Mostrar: TViab_Agrupamentos_Mostrar
  Left = 0
  Top = 0
  Caption = 'Agrupamentos'
  ClientHeight = 144
  ClientWidth = 879
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  OnActivate = FormActivate
  OnKeyPress = FormKeyPress
  PixelsPerInch = 96
  TextHeight = 13
  object GRID_Config: TJvDBGrid
    Left = -1
    Top = -2
    Width = 880
    Height = 146
    DataSource = Viab_Config.DS
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    SelectColumnsDialogStrings.Caption = 'Select columns'
    SelectColumnsDialogStrings.OK = '&OK'
    SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
    EditControls = <>
    RowsHeight = 17
    TitleRowHeight = 17
    Columns = <
      item
        Expanded = False
        FieldName = 'ETAPA'
        Title.Alignment = taCenter
        Title.Caption = 'Etapa'
        Width = 120
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'AGRUPAMENTO'
        Title.Alignment = taCenter
        Title.Caption = 'Agrupamento'
        Width = 120
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TIPO'
        Title.Alignment = taCenter
        Title.Caption = 'Tipo'
        Width = 120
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
        Width = 75
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'config_fechado'
        Title.Alignment = taCenter
        Title.Caption = 'Fech'
        Width = 30
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'config_ge'
        Title.Alignment = taCenter
        Title.Caption = 'GE'
        Width = 30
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
        FieldName = 'id_agrupamento'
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
    TabOrder = 1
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
    TabOrder = 2
    ValueChecked = 'True'
    ValueUnchecked = 'False'
    Visible = False
  end
end
