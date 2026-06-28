inherited Viab_ResumoMulti: TViab_ResumoMulti
  Caption = 'Fluxo - Multi sele'#231#227'o'
  ClientHeight = 666
  ClientWidth = 714
  ExplicitWidth = 722
  ExplicitHeight = 700
  PixelsPerInch = 96
  TextHeight = 13
  object GRID: TJvDBGrid
    Left = 8
    Top = 18
    Width = 693
    Height = 591
    DataSource = ds
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    ParentFont = False
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clBlack
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    MultiSelect = True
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
        FieldName = 'id_viab_empreend'
        Title.Alignment = taCenter
        Title.Caption = 'Empreend'
        Width = 74
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'nome'
        Title.Alignment = taCenter
        Title.Caption = 'Nome'
        Width = 264
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'id_estudo'
        Title.Alignment = taCenter
        Title.Caption = 'Estudo'
        Width = 76
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'descricao'
        Title.Alignment = taCenter
        Title.Caption = 'Descri'#231#227'o'
        Width = 242
        Visible = True
      end>
  end
  object Button1: TButton
    Left = 8
    Top = 629
    Width = 100
    Height = 25
    Caption = 'Excel'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 605
    Top = 629
    Width = 100
    Height = 25
    Caption = 'Fechar'
    TabOrder = 2
    OnClick = Button2Click
  end
  object qry: TZQuery
    Connection = DM.ZConnection
    SQL.Strings = (
      
        'select vest.id_viab_empreend, vemp.nome, vest.id_estudo, vest.de' +
        'scricao'
      'from viab_empreendimentos vemp'
      'left join viab_estudos vest'
      'on vest.id_viab_empreend = vemp.id_viab_empreend'
      'order by nome, descricao')
    Params = <>
    Left = 105
    Top = 152
    object qryid_viab_empreend: TIntegerField
      FieldName = 'id_viab_empreend'
    end
    object qrynome: TStringField
      FieldName = 'nome'
      Size = 50
    end
    object qryid_estudo: TIntegerField
      FieldName = 'id_estudo'
      Required = True
    end
    object qrydescricao: TStringField
      FieldName = 'descricao'
      Size = 50
    end
  end
  object ds: TDataSource
    DataSet = qry
    Left = 137
    Top = 152
  end
end
