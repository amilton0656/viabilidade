unit Viab_DistribuicaoU;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, GCC_Padrao_Cad, DB, ZAbstractRODataset, ZAbstractDataset, ZDataset,
  ImgList, ExtCtrls, StdCtrls, ComCtrls, ToolWin, Mask, JvExMask, JvToolEdit,
  JvBaseEdits, JvDBControls, JvExControls, JvDBLookup, DBCtrls;

type
  TViab_Distribuicao = class(TGCC_Padrao_Cadastro)
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label6: TLabel;
    Look01: TJvDBLookupCombo;
    DBEdit6: TDBEdit;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    qryCadastroid_viab_custo: TIntegerField;
    qryCadastrocusto_perc: TFloatField;
    qryCadastrocusto_qtde: TIntegerField;
    qryCadastrocusto_inicio: TIntegerField;
    qryCadastroid_estudo: TIntegerField;
    qryCadastroid_custo: TIntegerField;
    dsCustos: TDataSource;
    qryCustos: TZQuery;
    qryCadastroCUSTO: TStringField;
    qryCadastrousu_inc_usuario: TIntegerField;
    qryCadastrousu_inc_data: TDateField;
    qryCadastrousu_inc_hora: TTimeField;
    qryCadastrousu_alt_usuario: TIntegerField;
    qryCadastrousu_alt_data: TDateField;
    qryCadastrousu_alt_hora: TTimeField;
    procedure Look01Change(Sender: TObject);
    procedure btn_NovoClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure qryCadastroBeforePost(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Viab_Distribuicao: TViab_Distribuicao;

implementation

uses GCC_Variaveis,
  Viab_EmpreendU, Viab_EstudoU, Viab_CustosU, Viab_VelocU, uDataModule;

{$R *.dfm}

procedure TViab_Distribuicao.btn_NovoClick(Sender: TObject);
begin
  inherited;

  Viab_Custos.qryCadastro.First;
  Look01.KeyValue :=
  Viab_Custos.qryCadastro.FieldByName('ID_CUSTO').AsString;
end;

procedure TViab_Distribuicao.FormActivate(Sender: TObject);
begin
  Viab_Veloc.Left := Viab_Estudo.Left + 335;
  Viab_Veloc.Top := Viab_Estudo.Top + 365;

end;

procedure TViab_Distribuicao.FormShow(Sender: TObject);
begin
  pos_top := pos_top + pos_top_incr;
  pos_left := pos_left + pos_left_incr;


  if (qryCadastro.RecordCount > 0) then Hab_Navegar
  else  begin
          Desabilitar;
          btn_Novo.Enabled := True;
        end;

  //barra.Panels[0].Text := S_USUARIO;

  salvarx.Caption := '';
  salvarx.Visible := False;

  qryCustos.Refresh;

end;

procedure TViab_Distribuicao.Look01Change(Sender: TObject);
begin
  inherited;
  Look01.SetFocus;
end;

procedure TViab_Distribuicao.qryCadastroBeforePost(DataSet: TDataSet);
begin
  inherited;

  qryCadastro.FieldByName('ID_ESTUDO').AsInteger :=
  Viab_Estudo.qryCadastro.FieldByName('ID_ESTUDO').AsInteger;

  qryCadastro.FieldByName('ID_CUSTO').AsInteger :=
  qryCustos.FieldByName('ID_CUSTO').AsInteger;

end;

end.
