unit Viab_Constru_EtapasU;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, GCC_Padrao_Cad_SimplesU, DB, ZAbstractRODataset, ZAbstractDataset,
  ZDataset, ImgList, ExtCtrls, StdCtrls, ComCtrls, ToolWin, Grids, DBGrids,
  Buttons;

type
  TViab_Constru_Etapas = class(TGCC_Padrao_Cad_Simples)
    qryCadastroid_constru_etapa: TIntegerField;
    qryCadastrodescricao: TStringField;
    qryCadastroid_estudo: TIntegerField;
    qryCadastrousu_inc_usuario: TIntegerField;
    qryCadastrousu_inc_data: TDateField;
    qryCadastrousu_inc_hora: TTimeField;
    qryCadastrousu_alt_usuario: TIntegerField;
    qryCadastrousu_alt_data: TDateField;
    qryCadastrousu_alt_hora: TTimeField;
    procedure qryCadastroBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Viab_Constru_Etapas: TViab_Constru_Etapas;

implementation

uses Viab_EstudoU;

{$R *.dfm}

procedure TViab_Constru_Etapas.qryCadastroBeforePost(DataSet: TDataSet);
begin
  inherited;
  qryCadastro.FieldByName('ID_ESTUDO').AsInteger :=
  Viab_Estudo.qryCadastro.FieldByName('ID_ESTUDO').AsInteger;
end;

end.
