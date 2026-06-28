unit Viab_CurvasU;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, GCC_Padrao_Cad_SimplesU, DB, ZAbstractRODataset, ZAbstractDataset,
  ZDataset, ImgList, ExtCtrls, StdCtrls, ComCtrls, ToolWin, Grids, DBGrids,
  Buttons;

type
  TViab_Curvas = class(TGCC_Padrao_Cad_Simples)
    qryCadastroid_curva: TIntegerField;
    qryCadastrodescricao: TStringField;
    btn_Meses: TButton;
    qryCadastrousu_inc_usuario: TIntegerField;
    qryCadastrousu_inc_data: TDateField;
    qryCadastrousu_inc_hora: TTimeField;
    qryCadastrousu_alt_usuario: TIntegerField;
    qryCadastrousu_alt_data: TDateField;
    qryCadastrousu_alt_hora: TTimeField;
    procedure btn_MesesClick(Sender: TObject);
    procedure GRIDDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Viab_Curvas: TViab_Curvas;

implementation

uses Viab_Curvas_MesesU, GCC_Variaveis;

{$R *.dfm}

procedure TViab_Curvas.btn_MesesClick(Sender: TObject);
begin
  Tabelax := 'viab_curvas_meses';
  id_cod := 0;
  sqlx := 'select * from ' + Tabelax  + ' where ID_CURVA = ' + #39 +
  qryCadastro.FieldByName('ID_CURVA').AsString + #39 + ' order by CURVA_MES';

  Application.CreateForm(TViab_Curvas_Meses,Viab_Curvas_Meses);
  Viab_Curvas_Meses.ShowModal;
  Viab_Curvas_Meses.Free;
end;

procedure TViab_Curvas.GRIDDblClick(Sender: TObject);
begin
  btn_Meses.Click
end;

end.
