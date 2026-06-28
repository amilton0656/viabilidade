object Viab_Estudo_Parcelas: TViab_Estudo_Parcelas
  Left = 0
  Top = 0
  Caption = 'Mostra Disposi'#231#227'o da Parcelas'
  ClientHeight = 562
  ClientWidth = 339
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object GRID: TDBGrid
    Left = 8
    Top = 8
    Width = 320
    Height = 546
    DataSource = DS
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    Columns = <
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'mes'
        Title.Alignment = taCenter
        Title.Caption = 'M'#234's'
        Width = 40
        Visible = True
      end
      item
        Alignment = taRightJustify
        Expanded = False
        FieldName = 'ato'
        Title.Alignment = taCenter
        Title.Caption = 'Valor no M'#234's'
        Width = 100
        Visible = True
      end>
  end
  object DS: TDataSource
    Left = 192
    Top = 80
  end
end
