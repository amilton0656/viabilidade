unit Viab_TiposU;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, GCC_Padrao_Cad_SimplesU, DB, ZAbstractRODataset, ZAbstractDataset,
  ZDataset, ImgList, ExtCtrls, StdCtrls, ComCtrls, ToolWin, Grids, DBGrids,
  Buttons;

type
  TViab_Tipos = class(TGCC_Padrao_Cad_Simples)
    qryCadastroid_tipo: TIntegerField;
    qryCadastrodescricao: TStringField;
    qryCadastrousu_inc_usuario: TIntegerField;
    qryCadastrousu_inc_data: TDateField;
    qryCadastrousu_inc_hora: TTimeField;
    qryCadastrousu_alt_usuario: TIntegerField;
    qryCadastrousu_alt_data: TDateField;
    qryCadastrousu_alt_hora: TTimeField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Viab_Tipos: TViab_Tipos;

implementation

{$R *.dfm}

end.
