unit Viab_CustosU;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, GCC_Padrao_Cad, StdCtrls, Mask, DBCtrls, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset, ImgList, ExtCtrls, ComCtrls, ToolWin, Buttons;

type
  TViab_Custos = class(TGCC_Padrao_Cadastro)
    btn_MostraTerrenos: TSpeedButton;
    DBEdit1: TDBEdit;
    Label1: TLabel;
    DBCheckBox1: TDBCheckBox;
    qryCadastroid_custo: TIntegerField;
    qryCadastrodescricao: TStringField;
    qryCadastrodistrib: TIntegerField;
    qryCadastrousu_inc_usuario: TIntegerField;
    qryCadastrousu_inc_data: TDateField;
    qryCadastrousu_inc_hora: TTimeField;
    qryCadastrousu_alt_usuario: TIntegerField;
    qryCadastrousu_alt_data: TDateField;
    qryCadastrousu_alt_hora: TTimeField;
    procedure btn_PesquisarClick(Sender: TObject);
    procedure btn_MostraTerrenosClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Viab_Custos: TViab_Custos;

implementation

uses Viab_EmpreendU, Viab_EstudoU;

{$R *.dfm}

procedure TViab_Custos.btn_MostraTerrenosClick(Sender: TObject);
begin
Mostrar01('Mostra Etapas','DESCRICAO','Descrição',450,DS);
end;

procedure TViab_Custos.btn_PesquisarClick(Sender: TObject);
begin
    Mostrar01('Mostra Custos','DESCRICAO','Descrição',450,DS);
end;

end.
