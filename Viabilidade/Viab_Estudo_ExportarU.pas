unit Viab_Estudo_ExportarU;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, DBCtrls, Buttons, DB, ZAbstractRODataset,
  ZAbstractDataset, ZDataset;

type
  TViab_Estudo_Exportar = class(TForm)
    qryEmpreendimentos: TZQuery;
    dsEmpreendimentos: TDataSource;
    Label3: TLabel;
    btn_MostrarUsuarios: TSpeedButton;
    DBEdit4: TDBEdit;
    Button1: TButton;
    Button2: TButton;
    qryEmpreendimentosid_empreendimento: TIntegerField;
    qryEmpreendimentosnome: TStringField;
    qryEstudo: TZQuery;
    qryEstudoid_empreendimento: TIntegerField;
    qryEstudodt_base: TStringField;
    qryEstudoinicio_construcao: TIntegerField;
    qryEstudotempo_construcao: TIntegerField;
    qryEstudocusto_m2_valor: TFloatField;
    qryEstudoato_perc: TFloatField;
    qryEstudoato_qtde: TIntegerField;
    qryEstudoparc_perc: TFloatField;
    qryEstudoparc_qtde: TIntegerField;
    qryEstudoparc_apos: TIntegerField;
    qryEstudoref_perc: TFloatField;
    qryEstudoref_qtde: TIntegerField;
    qryEstudoref_interv: TIntegerField;
    qryEstudocha_perc: TFloatField;
    qryEstudocha_apos: TIntegerField;
    qryEstudofin_parc_perc: TFloatField;
    qryEstudofin_parc_qtde: TIntegerField;
    qryEstudofin_parc_apos: TIntegerField;
    qryEstudofin_ref_perc: TFloatField;
    qryEstudofin_ref_qtde: TIntegerField;
    qryEstudofin_ref_interv: TIntegerField;
    qryEstudofin_inicio_ck: TIntegerField;
    qryEstudocu_projetos: TFloatField;
    qryEstudocu_projetos_ck: TIntegerField;
    qryEstudocu_terreno_valor: TFloatField;
    qryEstudocu_terreno_desemb: TFloatField;
    qryEstudocu_terreno_desemb_ck: TIntegerField;
    qryEstudocu_terreno_cor: TFloatField;
    qryEstudocu_terreno_cor_ck: TIntegerField;
    qryEstudocu_indice: TFloatField;
    qryEstudocu_indice_ck: TIntegerField;
    qryEstudoperc_itbi: TFloatField;
    qryEstudoperc_itbi_ck: TIntegerField;
    qryEstudoperc_despesas: TFloatField;
    qryEstudoperc_despesas_ck: TIntegerField;
    qryEstudoperc_marketing: TFloatField;
    qryEstudoperc_marketing_ck: TIntegerField;
    qryEstudoperc_corretagem: TFloatField;
    qryEstudoperc_corretagem_ck: TIntegerField;
    qryEstudoperc_impostos: TFloatField;
    qryEstudoperc_impostos_ck: TIntegerField;
    qryEstudoperc_tx_adm: TFloatField;
    qryEstudoperc_tx_adm_ck: TIntegerField;
    qryEstudoperc_assistencia: TFloatField;
    qryEstudoperc_assistencia_ck: TIntegerField;
    qryEstudoterreno_valor_itbi: TFloatField;
    qryEstudotx_vp: TFloatField;
    qryEstudotx_vp_ck: TIntegerField;
    qryEstudotx_securitizacao: TFloatField;
    qryEstudotx_securitizacao_ck: TIntegerField;
    qryEstudotx_financ_cliente: TFloatField;
    qryEstudotx_financ_cliente_ck: TIntegerField;
    qryEstudotx_financ_producao: TFloatField;
    qryEstudotx_financ_producao_ck: TIntegerField;
    qryEstudotx_cap_giro: TFloatField;
    qryEstudotx_cap_giro_ck: TIntegerField;
    qryEstudofinanc_perc_construido: TFloatField;
    qryEstudofinanc_perc_vendido: TFloatField;
    qryEstudofinanc_perc_financiado: TFloatField;
    qryEstudofinanc_carencia: TIntegerField;
    qryEstudofinanc_parcelas: TIntegerField;
    qryEstudoterreneiro_valor_m2: TFloatField;
    qryEstudoterreneiro_invest: TFloatField;
    qryEstudopermu_fin_perc_receita: TFloatField;
    qryEstudopermu_fin_perc_comissao: TFloatField;
    qryEstudopermu_fin_perc_marketing: TFloatField;
    qryEstudoinvestidor_partic: TFloatField;
    qryEstudomargem_negocial: TFloatField;
    qryEstudocusto_m2_tipo: TIntegerField;
    qryEstudoid_estudo: TIntegerField;
    Resultado: TMemo;
    qryEstudousu_inc_usuario: TIntegerField;
    qryEstudousu_inc_data: TDateField;
    qryEstudousu_inc_hora: TTimeField;
    qryEstudousu_alt_usuario: TIntegerField;
    qryEstudousu_alt_data: TDateField;
    qryEstudousu_alt_hora: TTimeField;
    procedure Button1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btn_MostrarUsuariosClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Viab_Estudo_Exportar: TViab_Estudo_Exportar;

implementation

uses GCC_Variaveis, GCC_Consulta01U, uDataModule, VIAB_Rotinas, Viab_EstudoU;

{$R *.dfm}

procedure TViab_Estudo_Exportar.btn_MostrarUsuariosClick(Sender: TObject);
begin
  with Consulta do
    begin
      titulo := 'Mostra Empreendimentos';
      DS := dsEmpreendimentos;
      campo := 'NOME';
      caption := 'Nome';
      tamanho := 450;
    end;
  Application.CreateForm(TGCC_Consulta01,GCC_Consulta01);
  GCC_Consulta01.ShowModal;
  GCC_Consulta01.Free;

end;

procedure TViab_Estudo_Exportar.Button1Click(Sender: TObject);
var
  qr11 : TZQuery;
  qr12 : TZQuery;
begin
  qr11 := DM.getQuery;
  qr12 := DM.getQuery;
  Resultado.Lines.Clear;
  with qr11 do
    begin
      Close;
      SQL.Clear;
      SQL.Add('delete from ACO_EMPREEND_VELOC where ID_EMPREENDIMENTO = :ID_EMPREENDIMENTO');
      ParamByName('ID_EMPREENDIMENTO').AsInteger := qryEmpreendimentos.FieldByName('ID_EMPREENDIMENTO').AsInteger;
      Open;
      Resultado.Lines.Add('Velocidade Zerada');

      Close;
      SQL.Clear;
      SQL.Add('delete from ACO_EMPREEND_CURVA where ID_EMPREENDIMENTO = :ID_EMPREENDIMENTO');
      ParamByName('ID_EMPREENDIMENTO').AsInteger := qryEmpreendimentos.FieldByName('ID_EMPREENDIMENTO').AsInteger;
      Open;
      Resultado.Lines.Add('Curva Zerada');

      Close;
      SQL.Clear;
      SQL.Add('delete from ACO_EMPREEND_DISTRIB where ID_EMPREENDIMENTO = :ID_EMPREENDIMENTO');
      ParamByName('ID_EMPREENDIMENTO').AsInteger := qryEmpreendimentos.FieldByName('ID_EMPREENDIMENTO').AsInteger;
      Open;
      Resultado.Lines.Add('Distribuição Zerada');

      Close;
      SQL.Clear;
      SQL.Add('delete from ACO_EMPREENDIMENTOS where ID_EMPREENDIMENTO = :ID_EMPREENDIMENTO');
      ParamByName('ID_EMPREENDIMENTO').AsInteger := qryEmpreendimentos.FieldByName('ID_EMPREENDIMENTO').AsInteger;
      Open;
      Resultado.Lines.Add('Empreendimento Zerado');
      Close;
    end;

  with qryEstudo do
    begin

      Close;
      Open;
      Edit;
      FieldByName('ID_EMPREENDIMENTO').AsInteger := qryEmpreendimentos.FieldByName('ID_EMPREENDIMENTO').AsInteger;
      FieldByName('DT_BASE').AsString := VB_Dt_Base;
      FieldByName('INICIO_CONSTRUCAO').AsInteger := VB_Inicio_Construcao;
      FieldByName('TEMPO_CONSTRUCAO').AsInteger := VB_Tempo_Construcao;
      FieldByName('CUSTO_M2_VALOR').AsFloat := VB_Custo_M2_Valor;
      FieldByName('ATO_PERC').AsFloat := VB_ato_Perc;
      FieldByName('ATO_QTDE').AsInteger := VB_ato_Qtde;
      FieldByName('PARC_PERC').AsFloat := VB_parc_Perc;
      FieldByName('PARC_QTDE').AsInteger := VB_parc_Qtde;
      FieldByName('PARC_APOS').AsInteger := VB_parc_Apos;
      FieldByName('REF_PERC').AsFloat := VB_ref_Perc;
      FieldByName('REF_QTDE').AsInteger := VB_ref_Qtde;
      FieldByName('REF_INTERV').AsInteger := VB_ref_Interv;
      FieldByName('CHA_PERC').AsFloat := VB_cha_Perc;
      FieldByName('CHA_APOS').AsInteger := VB_cha_Apos;
      FieldByName('FIN_PARC_PERC').AsFloat := VB_fin_Parc_Perc;
      FieldByName('FIN_PARC_QTDE').AsInteger := VB_fin_Parc_Qtde;
      FieldByName('FIN_PARC_APOS').AsInteger := VB_fin_Parc_Apos;
      FieldByName('FIN_REF_PERC').AsFloat := VB_fin_Ref_Perc;
      FieldByName('FIN_REF_QTDE').AsInteger := VB_fin_Ref_Qtde;
      FieldByName('FIN_REF_INTERV').AsInteger := VB_fin_Ref_Interv;
      FieldByName('FIN_INICIO_CK').AsInteger := VB_Fin_Inicio_ck;

      FieldByName('CU_PROJETOS').AsFloat := VB_CU_Projetos;
      FieldByName('CU_PROJETOS_CK').AsInteger := VB_CU_Projetos_ck;
      FieldByName('CU_TERRENO_VALOR').AsFloat := VB_CU_Terreno_Valor;
      FieldByName('CU_TERRENO_DESEMB').AsFloat := VB_CU_Terreno_Desemb;
      FieldByName('CU_TERRENO_DESEMB_CK').AsInteger := VB_CU_Terreno_Desemb_ck;
      FieldByName('CU_TERRENO_COR').AsFloat := VB_CU_Terreno_Cor;
      FieldByName('CU_TERRENO_COR_CK').AsInteger := VB_CU_Terreno_Cor_ck;
      FieldByName('CU_INDICE').AsFloat := VB_CU_Indices;
      FieldByName('CU_INDICE_CK').AsInteger := VB_CU_Indices_ck;

      FieldByName('PERC_ITBI').AsFloat := VB_Perc_ITBI;
      FieldByName('PERC_ITBI_CK').AsInteger := VB_Perc_ITBI_ck;
      FieldByName('PERC_DESPESAS').AsFloat := VB_Perc_Despesas;
      FieldByName('PERC_DESPESAS_CK').AsInteger := VB_Perc_Despesas_ck;
      FieldByName('PERC_MARKETING').AsFloat := VB_Perc_Marketing;
      FieldByName('PERC_MARKETING_CK').AsInteger := VB_Perc_Marketing_ck;
      FieldByName('PERC_CORRETAGEM').AsFloat := VB_Perc_Corretagem;
      FieldByName('PERC_CORRETAGEM_CK').AsInteger := VB_Perc_Corretagem_ck;
      FieldByName('PERC_IMPOSTOS').AsFloat := VB_Perc_Impostos;
      FieldByName('PERC_IMPOSTOS_CK').AsInteger := VB_Perc_Impostos_ck;
      FieldByName('PERC_TX_ADM').AsFloat := VB_Perc_Tx_Adm;
      FieldByName('PERC_TX_ADM_CK').AsInteger := VB_Perc_Tx_Adm_ck;
      FieldByName('PERC_ASSISTENCIA').AsFloat := VB_Perc_Assistencia;
      FieldByName('PERC_ASSISTENCIA_CK').AsInteger := VB_Perc_Assistencia_ck;
      FieldByName('TERRENO_VALOR_ITBI').AsFloat := VB_Terreno_Valor_ITBI;

      FieldByName('TX_VP').AsFloat := VB_Tx_VP;
      FieldByName('TX_VP_CK').AsInteger := VB_Tx_VP_ck;
      FieldByName('TX_SECURITIZACAO').AsFloat := VB_Tx_Securitizacao;
      FieldByName('TX_SECURITIZACAO_CK').AsInteger := VB_Tx_Securitizacao_ck;
      FieldByName('TX_FINANC_CLIENTE').AsFloat := VB_Tx_Financ_Cliente;
      FieldByName('TX_FINANC_CLIENTE_CK').AsInteger := VB_Tx_Financ_Cliente_ck;
      FieldByName('TX_FINANC_PRODUCAO').AsFloat := VB_Tx_Financ_Producao;
      FieldByName('TX_FINANC_PRODUCAO_CK').AsInteger := VB_Tx_Financ_Producao_ck;
      FieldByName('TX_CAP_GIRO').AsFloat := VB_Tx_Cap_Giro;
      FieldByName('TX_CAP_GIRO_CK').AsInteger := VB_Tx_Cap_Giro_ck;
      FieldByName('FINANC_PERC_CONSTRUIDO').AsFloat := VB_Financ_Perc_Construido;
      FieldByName('FINANC_PERC_VENDIDO').AsFloat := VB_Financ_Perc_Vendido;
      FieldByName('FINANC_PERC_FINANCIADO').AsFloat := VB_Financ_Perc_Financiado;
      FieldByName('FINANC_CARENCIA').AsInteger := VB_Financ_Carencia;
      FieldByName('FINANC_PARCELAS').AsInteger := VB_Financ_Parcelas;
      FieldByName('TERRENEIRO_VALOR_M2').AsFloat := VB_Terreneiro_Valor_m2;
      FieldByName('TERRENEIRO_INVEST').AsFloat := VB_Terreneiro_Invest;

      FieldByName('PERMU_FIN_PERC_RECEITA').AsFloat := VB_Permu_Fin_Perc_Receita;
      FieldByName('PERMU_FIN_PERC_COMISSAO').AsFloat := VB_Permu_Fin_Perc_Comissao;
      FieldByName('PERMU_FIN_PERC_MARKETING').AsFloat := VB_Permu_Fin_Perc_Marketing;

      FieldByName('INVESTIDOR_PARTIC').AsFloat := VB_Investidor_Partic;
      FieldByName('MARGEM_NEGOCIAL').AsFloat := VB_Margen_Negocial;
      FieldByName('CUSTO_M2_TIPO').AsInteger := VB_Custo_M2_Tipo;
      FieldByName('ID_ESTUDO').AsInteger :=
        Viab_Estudo.qryCadastro.FieldByName('ID_ESTUDO').AsInteger;

      FieldByName('USU_INC_USUARIO').AsInteger := S_ID_USUARIO;
      FieldByName('USU_INC_DATA').AsDateTime := Now;
      FieldByName('USU_INC_HORA').AsDateTime := Time;
      Post;
      Close;
    end;
  Resultado.Lines.Add('Estudo Copiado');

  with qr11 do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select * from VIAB_CONSTRU where ID_ESTUDO = :ID_ESTUDO');
      ParamByName('ID_ESTUDO').AsInteger := qryEmpreendimentos.FieldByName('ID_ESTUDO').AsInteger;
      Open;
      First;
      while not EOF do
        begin
          with qr12 do
            begin
              Close;
              SQL.Clear;
              SQL.Add('select * from VIAB_CURVAS_MESES where ID_CURVA = :ID_CURVA order by CURVA_MES');
              ParamByName('ID_CURVA').AsInteger := qr11.FieldByName('ID_CURVA').AsInteger;
            end;
              Open;
              First;
              while not EOF do
                begin

                  Next;
                end;
          Next;
        end;
    end;
  DM.freeQuery(qr11);
  DM.freeQuery(qr12);
end;

procedure TViab_Estudo_Exportar.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  qryEmpreendimentos.Close;
end;

procedure TViab_Estudo_Exportar.FormShow(Sender: TObject);
begin
  qryEmpreendimentos.Open;
end;

end.
