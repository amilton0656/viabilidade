unit Viab_ConstruU;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, GCC_Padrao_Cad, DB, ZAbstractRODataset, ZAbstractDataset, ZDataset,
  ImgList, ExtCtrls, StdCtrls, ComCtrls, ToolWin, Mask, JvExMask, JvToolEdit,
  JvBaseEdits, JvDBControls, JvExControls, JvDBLookup, DBCtrls;

type
  TViab_Constru = class(TGCC_Padrao_Cadastro)
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Look03: TJvDBLookupCombo;
    qryCadastroCURVA: TStringField;
    InicioConstrucao: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    Label3: TLabel;
    qryCadastroid_constru: TIntegerField;
    qryCadastroconstru_perc: TFloatField;
    qryCadastroconstru_inicio: TIntegerField;
    qryCadastroid_estudo: TIntegerField;
    qryCadastroid_curva: TIntegerField;
    qryCadastrousu_inc_usuario: TIntegerField;
    qryCadastrousu_inc_data: TDateField;
    qryCadastrousu_inc_hora: TTimeField;
    qryCadastrousu_alt_usuario: TIntegerField;
    qryCadastrousu_alt_data: TDateField;
    qryCadastrousu_alt_hora: TTimeField;
    qryCadastrocusto_m2: TFloatField;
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
  Viab_Constru: TViab_Constru;

implementation

uses GCC_Variaveis,
  Viab_EmpreendU, Viab_EstudoU,
  Viab_CurvasU;

{$R *.dfm}

procedure TViab_Constru.btn_NovoClick(Sender: TObject);
begin
  inherited;

  

  Viab_Curvas.qryCadastro.First;
  Look03.KeyValue :=
  Viab_Curvas.qryCadastro.FieldByName('ID_CURVA').AsString;
end;

procedure TViab_Constru.FormActivate(Sender: TObject);
begin
  Viab_Constru.Left := Viab_Estudo.Left + 345;
  Viab_Constru.Top := Viab_Estudo.Top + 290;
end;

procedure TViab_Constru.FormShow(Sender: TObject);
begin
  pos_top := pos_top + pos_top_incr;
  pos_left := pos_left + pos_left_incr;

  //MudaFoco;

  if (qryCadastro.RecordCount > 0) then Hab_Navegar
  else  begin
          Desabilitar;
          btn_Novo.Enabled := True;
        end;

  //barra.Panels[0].Text := S_USUARIO;

  salvarx.Caption := '';
  salvarx.Visible := False;
  InicioConstrucao.Caption := 'Iníco da construcao no mês ' +
                              Viab_Estudo.inicioy.Caption + ' - ' +
                              Viab_Estudo.iniciox.Caption;

end;

procedure TViab_Constru.qryCadastroBeforePost(DataSet: TDataSet);
begin
  inherited;

  qryCadastro.FieldByName('ID_ESTUDO').AsInteger :=
  Viab_Estudo.qryCadastro.FieldByName('ID_ESTUDO').AsInteger;

end;

end.
