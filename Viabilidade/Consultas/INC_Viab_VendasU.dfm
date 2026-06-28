object INC_Viab_Vendas: TINC_Viab_Vendas
  Left = 0
  Top = 0
  Caption = 'INC_Viab_Vendas'
  ClientHeight = 452
  ClientWidth = 536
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
    Left = 0
    Top = 0
    Width = 537
    Height = 449
    DataSource = DS
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
  end
  object DS: TDataSource
    Left = 480
    Top = 48
  end
end
