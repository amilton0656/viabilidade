unit Viab_EstudoU;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, GCC_Padrao_Cad, DB, ZAbstractRODataset, ZAbstractDataset, ZDataset,
  ImgList, ExtCtrls, StdCtrls, ComCtrls, ToolWin, Mask, DBCtrls, JvExControls,
  JvDBLookup, Buttons, JvExStdCtrls, JvDBCombobox, ActnList, Menus, JvMaskEdit,
  JvDBControls, Grids, DBGrids, JvExDBGrids, JvDBGrid, JvDBCheckBox, JvExMask,
  JvToolEdit, JvBaseEdits, DBClient, RpRave, RpDefine, RpCon, RpConDS, Math, ComObj,

  GCC_Variaveis, VIAB_Rotinas, GCC_Rotinas,
  Viab_EmpreendU, Viab_CurvasU,
  Viab_CustosU,
  Viab_TiposU, Viab_ConfigU, Viab_VelocU,
  Viab_ConstruU, Viab_DistribuicaoU, LandBankU, Viab_DMu,
  Viab_Estudo_ParcelasU,
  Viab_ParamVendasU, EmpreendimentosU;

type
  TViab_Estudo = class(TGCC_Padrao_Cadastro)
    ActionList1: TActionList;
    i: TMainMenu;
    mnu_Empreendimento: TMenuItem;
    Consultas1: TMenuItem;
    mnu_Resumo: TMenuItem;
    mnu_Resumo_Invest: TMenuItem;
    FluxodeCaixaPermutas2: TMenuItem;
    FluxodeCaixaPermutas1: TMenuItem;
    mnu_Custos: TMenuItem;
    mnu_Curvas: TMenuItem;
    mnu_Quadros: TMenuItem;
    mnu_Tabela: TMenuItem;
    mnu_Vendas: TMenuItem;
    Sair1: TMenuItem;
    PageControl: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    TabSheet5: TTabSheet;
    TabSheet6: TTabSheet;
    Planilha_Mostrar: TAction;
    Panel8: TPanel;
    Label95: TLabel;
    edicao1: TPanel;
    Tipo_Preco_Venda: TRadioGroup;
    GroupBox13: TGroupBox;
    undPrecoMedio: TLabel;
    Label61: TLabel;
    Label42: TLabel;
    m2PrecoMedio: TLabel;
    Label68: TLabel;
    ArealMedia: TLabel;
    Label64: TLabel;
    AprivMedia: TLabel;
    GroupBox8: TGroupBox;
    undAprivTotal: TLabel;
    undAprivPermu: TLabel;
    undAprivImob: TLabel;
    undAprivAvenda: TLabel;
    undArealImob: TLabel;
    undArealAvenda: TLabel;
    undArealPermu: TLabel;
    undArealTotal: TLabel;
    GroupBox16: TGroupBox;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    undTotal: TLabel;
    undPermu: TLabel;
    undImob: TLabel;
    undAvenda: TLabel;
    garTotal: TLabel;
    garPermu: TLabel;
    garImob: TLabel;
    garAvenda: TLabel;
    GroupBox17: TGroupBox;
    Label34: TLabel;
    Label35: TLabel;
    Label37: TLabel;
    undRecTotal: TLabel;
    undRecPermu: TLabel;
    undRecImob: TLabel;
    undRecLiq: TLabel;
    Label14: TLabel;
    undRecTotal_Perc: TLabel;
    undRecPermu_Perc: TLabel;
    undRecImob_Perc: TLabel;
    undRecLiq_Perc: TLabel;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    GroupBox18: TGroupBox;
    undEficiencia: TLabel;
    Label73: TLabel;
    GroupBox21: TGroupBox;
    Label67: TLabel;
    Label13: TLabel;
    GroupBox19: TGroupBox;
    Label41: TLabel;
    DBEdit3: TDBEdit;
    rg_Tipo_Preco_Venda: TDBRadioGroup;
    GroupBox6: TGroupBox;
    Label40: TLabel;
    Permu_totalx: TLabel;
    Label60: TLabel;
    GroupBox2: TGroupBox;
    GRID_Config: TJvDBGrid;
    edicao2: TPanel;
    GroupBox9: TGroupBox;
    GRID_Veloc: TJvDBGrid;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    basex: TLabel;
    basey: TLabel;
    prelancx: TLabel;
    Label5: TLabel;
    prelancy: TLabel;
    lancax: TLabel;
    Label8: TLabel;
    lancay: TLabel;
    iniciox: TLabel;
    inicioy: TLabel;
    Label12: TLabel;
    Label15: TLabel;
    tempox: TLabel;
    tempoy: TLabel;
    pre_lancamento: TDBEdit;
    lancamento: TDBEdit;
    inicio_construcao: TDBEdit;
    tempo_construcao: TDBEdit;
    GroupBox4: TGroupBox;
    Label38: TLabel;
    edicao3: TPanel;
    GroupBox5: TGroupBox;
    GRID_Constru: TJvDBGrid;
    GroupBox12: TGroupBox;
    Label18: TLabel;
    Label123: TLabel;
    GroupBox14: TGroupBox;
    Label29: TLabel;
    Label75: TLabel;
    Label76: TLabel;
    Label77: TLabel;
    Label78: TLabel;
    Label79: TLabel;
    ca_Real: TLabel;
    ca_Realm2: TLabel;
    ca_Privm2: TLabel;
    ca_Priv: TLabel;
    ca_Equivm2: TLabel;
    ca_Equiv: TLabel;
    GroupBox15: TGroupBox;
    Label81: TLabel;
    ca_construcao: TLabel;
    GroupBox29: TGroupBox;
    Label99: TLabel;
    Label101: TLabel;
    rg_custo_m2_tipo: TDBRadioGroup;
    GroupBox3: TGroupBox;
    Label20: TLabel;
    basex2: TLabel;
    basey2: TLabel;
    prelancx2: TLabel;
    Label71: TLabel;
    prelancy2: TLabel;
    lancax2: TLabel;
    Label114: TLabel;
    lancay2: TLabel;
    iniciox2: TLabel;
    inicioy2: TLabel;
    Label118: TLabel;
    Label119: TLabel;
    tempox2: TLabel;
    tempoy2: TLabel;
    JvDBMaskEdit2: TJvDBMaskEdit;
    DBEdit19: TDBEdit;
    DBEdit20: TDBEdit;
    DBEdit21: TDBEdit;
    DBEdit22: TDBEdit;
    edicao4: TPanel;
    GroupBox7: TGroupBox;
    GRID_Custos: TJvDBGrid;
    GroupBox11: TGroupBox;
    lb_ITBI: TLabel;
    lb_Despesas: TLabel;
    Label22: TLabel;
    lb_Marketing: TLabel;
    Label23: TLabel;
    lb_Corretagem: TLabel;
    Label24: TLabel;
    lb_Impostos: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    lb_Tx_Assist: TLabel;
    Label28: TLabel;
    lb_Terreno_Des: TLabel;
    lb_Terreno_Cor: TLabel;
    lb_Indice: TLabel;
    CU_ITBI: TLabel;
    CU_Despesas: TLabel;
    CU_Marketing: TLabel;
    CU_Corretagem: TLabel;
    CU_Impostos: TLabel;
    CU_Tx_Assist: TLabel;
    cu_Construcao: TLabel;
    Label87: TLabel;
    btn_Construcao: TSpeedButton;
    btn_Terreno_Des: TSpeedButton;
    btn_Terreno_Cor: TSpeedButton;
    btn_Indice: TSpeedButton;
    btn_ITBI: TSpeedButton;
    btn_Despesas: TSpeedButton;
    btn_Marketing: TSpeedButton;
    btn_Corretagem: TSpeedButton;
    btn_Impostos: TSpeedButton;
    btn_Tx_Adm: TSpeedButton;
    btn_Tx_Assist: TSpeedButton;
    SpeedButton4: TSpeedButton;
    Label19: TLabel;
    SpeedButton3: TSpeedButton;
    Label122: TLabel;
    JvDBCheckBox3: TJvDBCheckBox;
    JvDBCheckBox4: TJvDBCheckBox;
    JvDBCheckBox5: TJvDBCheckBox;
    JvDBCheckBox6: TJvDBCheckBox;
    JvDBCheckBox7: TJvDBCheckBox;
    JvDBCheckBox8: TJvDBCheckBox;
    JvDBCheckBox9: TJvDBCheckBox;
    JvDBCheckBox10: TJvDBCheckBox;
    JvDBCheckBox11: TJvDBCheckBox;
    JvDBCheckBox13: TJvDBCheckBox;
    GroupBox28: TGroupBox;
    Label98: TLabel;
    edicao5: TPanel;
    GroupBox23: TGroupBox;
    Label57: TLabel;
    Label58: TLabel;
    Label59: TLabel;
    Label63: TLabel;
    Label65: TLabel;
    Label66: TLabel;
    tx_CapGiro_am: TLabel;
    tx_VP_am: TLabel;
    tx_Securitizacao_am: TLabel;
    Label80: TLabel;
    Label82: TLabel;
    Label83: TLabel;
    Label91: TLabel;
    Label96: TLabel;
    Label84: TLabel;
    Label86: TLabel;
    tx_FinProducao_am: TLabel;
    Label94: TLabel;
    JvDBCheckBox14: TJvDBCheckBox;
    JvDBCheckBox15: TJvDBCheckBox;
    JvDBCheckBox17: TJvDBCheckBox;
    JvDBCheckBox18: TJvDBCheckBox;
    JvDBCheckBox19: TJvDBCheckBox;
    GroupBox24: TGroupBox;
    Label88: TLabel;
    Label89: TLabel;
    Label90: TLabel;
    GroupBox26: TGroupBox;
    Label69: TLabel;
    Label92: TLabel;
    Label70: TLabel;
    DBEdit17: TDBEdit;
    DBEdit18: TDBEdit;
    Empreendimento: TDBEdit;
    Config_Mostrar: TAction;
    ck_Fechado: TDBCheckBox;
    ck_GE: TDBCheckBox;
    SpeedButton1: TSpeedButton;
    Panel9: TPanel;
    btn_MostraPlanilhas: TSpeedButton;
    edicao0: TPanel;
    Label97: TLabel;
    Label74: TLabel;
    Planilha: TDBEdit;
    All_Empreendimentos: TAction;
    All_Planilhas: TAction;
    btn_MostraEmpreend: TSpeedButton;
    Veloc_Mostrar: TAction;
    Constru_Mostrar: TAction;
    btn_Curvas: TButton;
    Empreendimento1: TMenuItem;
    Custo1: TMenuItem;
    Curva1: TMenuItem;
    btn_Config: TButton;
    btn_Veloc: TButton;
    btn_Constru: TButton;
    btn_Custos: TButton;
    btn_Distrib: TButton;
    Distrib_Mostrar: TAction;
    btn_Tipos: TButton;
    Panel10: TPanel;
    Label17: TLabel;
    SpeedButton5: TSpeedButton;
    ca_custos: TLabel;
    Label106: TLabel;
    SpeedButton6: TSpeedButton;
    ca_Receita: TLabel;
    Label124: TLabel;
    SpeedButton7: TSpeedButton;
    ca_lucro_valor: TLabel;
    ca_lucro_perc: TLabel;
    Label39: TLabel;
    btn_Agrupamentos: TButton;
    Shape1: TShape;
    res_titulo: TLabel;
    Shape2: TShape;
    GroupBox33: TGroupBox;
    Label108: TLabel;
    Label109: TLabel;
    Label111: TLabel;
    Label110: TLabel;
    GroupBox31: TGroupBox;
    Label102: TLabel;
    Veloc_SomarPercentuais: TAction;
    Veloc_Periodos: TAction;
    ed_Terreno_Valor: TDBEdit;
    ed_Terreno_Corret: TDBEdit;
    ed_Indice: TDBEdit;
    ed_Projetos: TDBEdit;
    ed_Area_Real_Total: TDBEdit;
    ed_Area_Priv_Total: TDBEdit;
    DBEdit23: TDBEdit;
    ed_Area_Total_Equiv_Perc: TDBEdit;
    ed_Area_Total_Equivalente: TJvCalcEdit;
    DBEdit24: TDBEdit;
    DBEdit16: TDBEdit;
    perc_ITBI: TDBEdit;
    perc_Despesas: TDBEdit;
    perc_Marketing: TDBEdit;
    perc_Corretagem: TDBEdit;
    perc_Impostos: TDBEdit;
    perc_Assistencia: TDBEdit;
    Terreno_Valor: TDBEdit;
    tx_VP: TDBEdit;
    tx_SECUR: TDBEdit;
    tx_FinCliente: TDBEdit;
    tx_FinProducao: TDBEdit;
    tx_CapGiro: TDBEdit;
    DBEdit34: TDBEdit;
    DBEdit35: TDBEdit;
    DBEdit36: TDBEdit;
    ed_Terreneiro_Invest: TDBEdit;
    ed_Terreneiro_Valor_m2: TDBEdit;
    DBEdit39: TDBEdit;
    GroupBox22: TGroupBox;
    Label104: TLabel;
    Label112: TLabel;
    DBEdit40: TDBEdit;
    DBEdit41: TDBEdit;
    Imp_Vendas: TAction;
    Imp_Custos_All: TAction;
    Imp_Resumo: TAction;
    ed_Terreno_Desemb: TJvCalcEdit;
    Imp_Parametros: TAction;
    Imp_Tabela: TAction;
    qryAuxiliar2: TZQuery;
    qryAuxiliar3: TZQuery;
    Imp_Fluxo: TAction;
    vl_FinProducao: TLabel;
    vl_CapGiro: TLabel;
    Imp_Custo: TAction;
    Planilha_Salvar_Arredondamento: TAction;
    estudox: TEdit;
    Terreneiro_Calc: TAction;
    ed_Terreneiro_Perc_Perm: TEdit;
    ed_Terreneiro_Perc_Custo: TEdit;
    Planilha_Limpar: TAction;
    dt_base: TDBEdit;
    GroupBox32: TGroupBox;
    Label2: TLabel;
    DBEdit25: TDBEdit;
    Resumo_Mostrar: TAction;
    res_botao: TSpeedButton;
    GroupBox25: TGroupBox;
    DBMemo1: TDBMemo;
    GroupBox27: TGroupBox;
    Label3: TLabel;
    DBEdit1: TDBEdit;
    Label6: TLabel;
    max_invest: TLabel;
    Label9: TLabel;
    max_aporte: TLabel;
    Custo_Adm_Monta: TAction;
    GroupBox34: TGroupBox;
    JvDBCheckBox1: TJvDBCheckBox;
    SpeedButton8: TSpeedButton;
    CustoAdministrativo1: TMenuItem;
    ed_Tx_Adm: TJvCalcEdit;
    N1: TMenuItem;
    CustoAdministrativoreas1: TMenuItem;
    N2: TMenuItem;
    ExportarEstudo1: TMenuItem;
    ParamVendas_Mostrar: TAction;
    GroupBox35: TGroupBox;
    JvDBGrid1: TJvDBGrid;
    Button3: TButton;
    Label7: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label16: TLabel;
    Label21: TLabel;
    Label27: TLabel;
    Label36: TLabel;
    Label56: TLabel;
    Label62: TLabel;
    Label72: TLabel;
    Label85: TLabel;
    Label93: TLabel;
    JvDBCheckBox16: TJvDBCheckBox;
    GroupBox10: TGroupBox;
    DBEdit2: TDBEdit;
    rg_Receita_Tipo: TDBRadioGroup;
    GroupBox30: TGroupBox;
    JvDBGrid2: TJvDBGrid;
    dsAgrupamentos: TDataSource;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    Label4: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    m2_total: TLabel;
    Custo_Adm_Areas_Excel: TAction;
    Imp_Custo_Adm_Areas: TAction;
    Mostra_Custo_Adm_Areas: TAction;
    Imp_Resumo_Urbanismo: TAction;
    Label47: TLabel;
    CU_Tx_Adm: TLabel;
    perc_TxAdministracao: TDBEdit;
    Label49: TLabel;
    JvDBCheckBox2: TJvDBCheckBox;
    lb_Tx_Adm: TLabel;
    JvDBCheckBox12: TJvDBCheckBox;
    Label48: TLabel;
    ed_Custo_M2: TJvCalcEdit;
    Label50: TLabel;
    qryCadastroid_estudo: TIntegerField;
    qryCadastrodescricao: TStringField;
    qryCadastrotipo_preco_venda: TIntegerField;
    qryCadastroarea_real_total: TFloatField;
    qryCadastroarea_priv_total: TFloatField;
    qryCadastrototal_garagens: TIntegerField;
    qryCadastroterreneiro_invest: TFloatField;
    qryCadastroterreneiro_valor_m2: TFloatField;
    qryCadastropermu_fin_perc_receita: TFloatField;
    qryCadastropermu_fin_perc_comissao: TFloatField;
    qryCadastropermu_fin_perc_marketing: TFloatField;
    qryCadastroinvestidor_partic: TFloatField;
    qryCadastroato_perc: TFloatField;
    qryCadastroato_qtde: TIntegerField;
    qryCadastroparc_perc: TFloatField;
    qryCadastroparc_qtde: TIntegerField;
    qryCadastroparc_apos: TIntegerField;
    qryCadastroref_perc: TFloatField;
    qryCadastroref_qtde: TIntegerField;
    qryCadastroref_interv: TIntegerField;
    qryCadastrocha_perc: TFloatField;
    qryCadastrocha_apos: TIntegerField;
    qryCadastrofin_perc: TFloatField;
    qryCadastrofin_qtde: TIntegerField;
    qryCadastrofin_apos: TIntegerField;
    qryCadastrofin_inicio_ck: TIntegerField;
    qryCadastrodt_base: TStringField;
    qryCadastropre_lancamento: TIntegerField;
    qryCadastrolancamento: TIntegerField;
    qryCadastroinicio_construcao: TIntegerField;
    qryCadastrotempo_construcao: TIntegerField;
    qryCadastromargem_negocial: TFloatField;
    qryCadastroarea_equivalente_perc: TFloatField;
    qryCadastrocusto_m2_valor: TFloatField;
    qryCadastrocusto_m2_tipo: TIntegerField;
    qryCadastrohistorico_valor_indicex: TStringField;
    qryCadastrohistorico_valor_cub: TFloatField;
    qryCadastrocu_projetos: TFloatField;
    qryCadastrocu_projetos_ck: TIntegerField;
    qryCadastrocu_terreno_valor: TFloatField;
    qryCadastrocu_terreno_desemb: TFloatField;
    qryCadastrocu_terreno_desemb_ck: TIntegerField;
    qryCadastrocu_terreno_cor: TFloatField;
    qryCadastrocu_terreno_cor_ck: TIntegerField;
    qryCadastrocu_indice: TFloatField;
    qryCadastrocu_indice_ck: TIntegerField;
    qryCadastroperc_itbi: TFloatField;
    qryCadastroperc_itbi_ck: TIntegerField;
    qryCadastroperc_despesas: TFloatField;
    qryCadastroperc_despesas_ck: TIntegerField;
    qryCadastroperc_marketing: TFloatField;
    qryCadastroperc_marketing_ck: TIntegerField;
    qryCadastroperc_corretagem: TFloatField;
    qryCadastroperc_corretagem_ck: TIntegerField;
    qryCadastroperc_impostos: TFloatField;
    qryCadastroperc_impostos_ck: TIntegerField;
    qryCadastroperc_tx_adm: TFloatField;
    qryCadastroperc_tx_adm_ck: TIntegerField;
    qryCadastroperc_assistencia: TFloatField;
    qryCadastroperc_assistencia_ck: TIntegerField;
    qryCadastroterreno_valor_itbi: TFloatField;
    qryCadastrotx_vp: TFloatField;
    qryCadastrotx_vp_ck: TIntegerField;
    qryCadastrotx_securitizacao: TFloatField;
    qryCadastrotx_securitizacao_ck: TIntegerField;
    qryCadastrotx_financ_cliente: TFloatField;
    qryCadastrotx_financ_cliente_ck: TIntegerField;
    qryCadastrotx_financ_producao: TFloatField;
    qryCadastrotx_financ_producao_ck: TIntegerField;
    qryCadastrotx_cap_giro: TFloatField;
    qryCadastrotx_cap_giro_ck: TIntegerField;
    qryCadastrofinanc_perc_construido: TFloatField;
    qryCadastrofinanc_perc_vendido: TFloatField;
    qryCadastrofinanc_perc_financiado: TFloatField;
    qryCadastrofinanc_carencia: TIntegerField;
    qryCadastrofinanc_parcelas: TIntegerField;
    qryCadastroid_viab_empreend: TIntegerField;
    qryCadastroterreno_area: TFloatField;
    qryCadastrocusto_adm_exclusao: TIntegerField;
    qryCadastrousu_inc_usuario: TIntegerField;
    qryCadastrousu_inc_data: TDateField;
    qryCadastrousu_inc_hora: TTimeField;
    qryCadastrousu_alt_usuario: TIntegerField;
    qryCadastrousu_alt_data: TDateField;
    qryCadastrousu_alt_hora: TTimeField;
    qryCadastroreceita_tipo: TIntegerField;
    qryCadastrosimulacao_preco01_m2: TFloatField;
    qryCadastrosimulacao_preco02_m2: TFloatField;
    qryCadastrosimulacao_preco03_m2: TFloatField;
    qryCadastrosimulacao_preco04_m2: TFloatField;
    qryCadastrotx_adm_area_constr_ck: TIntegerField;
    qryCadastrohistorico_valor_indice: TFloatField;
    DBText2: TDBText;
    DBText1: TDBText;
    N3: TMenuItem;
    GroupBox36: TGroupBox;
    DBEdit7: TDBEdit;
    Label51: TLabel;
    Label52: TLabel;
    qryCadastroarea_permutada: TFloatField;
    Imp_Excel: TAction;
    Excel1: TMenuItem;
    All1: TMenuItem;
    JvDBCheckBox20: TJvDBCheckBox;
    Label53: TLabel;
    Label54: TLabel;
    qryCadastrock_vpcomjuros: TSmallintField;
    procedure All1Click(Sender: TObject);
    procedure Excel1Click(Sender: TObject);
    procedure Imp_ExcelExecute(Sender: TObject);
    procedure Imp_Resumo_UrbanismoExecute(Sender: TObject);
    procedure Mostra_Custo_Adm_AreasExecute(Sender: TObject);
    procedure ParamVendas_MostrarExecute(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure ExportarEstudo1Click(Sender: TObject);
    procedure CustoAdministrativoreas1Click(Sender: TObject);
    procedure Imp_Custo_Adm_Areas2Execute(Sender: TObject);
    procedure CustoAdministrativo1Click(Sender: TObject);
    procedure Custo_Adm_MontaExecute(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure res_botaoClick(Sender: TObject);
    procedure res_vp_ckClick(Sender: TObject);
    procedure Resumo_MostrarExecute(Sender: TObject);
    procedure res_vp_ckChange(Sender: TObject);
    procedure tempo_construcaoExit(Sender: TObject);
    procedure inicio_construcaoExit(Sender: TObject);
    procedure DBEdit22Exit(Sender: TObject);
    procedure DBEdit21Exit(Sender: TObject);
    procedure ed_Area_Total_Equiv_PercExit(Sender: TObject);
    procedure dt_baseExit(Sender: TObject);
    procedure dt_baseKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dta_baseKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dta_baseKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure fin_PercKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cha_PercKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ref_PercKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure parc_PercKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Planilha_LimparExecute(Sender: TObject);
    procedure DBEdit22KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBEdit21KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBEdit20KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DBEdit19KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure tempo_construcaoKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure inicio_construcaoKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lancamentoKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure pre_lancamentoKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure qryCadastroBeforePost(DataSet: TDataSet);
    procedure btn_CustosClick(Sender: TObject);
    procedure ed_Terreneiro_Valor_m2Exit(Sender: TObject);
    procedure ed_Terreneiro_InvestExit(Sender: TObject);
    procedure Terreneiro_CalcExecute(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure qryAuxiliarNewRecord(DataSet: TDataSet);
    procedure Planilha_Salvar_ArredondamentoExecute(Sender: TObject);
    procedure fin_PercExit(Sender: TObject);
    procedure cha_PercExit(Sender: TObject);
    procedure ref_PercExit(Sender: TObject);
    procedure parc_PercExit(Sender: TObject);
    procedure ato_PercExit(Sender: TObject);
    procedure btn_Tx_AssistClick(Sender: TObject);
    procedure btn_Tx_AdmClick(Sender: TObject);
    procedure btn_ImpostosClick(Sender: TObject);
    procedure btn_CorretagemClick(Sender: TObject);
    procedure btn_MarketingClick(Sender: TObject);
    procedure btn_DespesasClick(Sender: TObject);
    procedure btn_ITBIClick(Sender: TObject);
    procedure SpeedButton4Click(Sender: TObject);
    procedure btn_IndiceClick(Sender: TObject);
    procedure btn_Terreno_CorClick(Sender: TObject);
    procedure btn_Terreno_DesClick(Sender: TObject);
    procedure btn_ConstrucaoClick(Sender: TObject);
    procedure Imp_CustoExecute(Sender: TObject);
    procedure FluxodeCaixaPermutas2Click(Sender: TObject);
    procedure Imp_FluxoExecute(Sender: TObject);
    procedure mnu_TabelaClick(Sender: TObject);
    procedure Imp_TabelaExecute(Sender: TObject);
    procedure mnu_QuadrosClick(Sender: TObject);
    procedure Imp_ParametrosExecute(Sender: TObject);
    procedure mnu_Resumo_InvestClick(Sender: TObject);
    procedure mnu_ResumoClick(Sender: TObject);
    procedure Imp_ResumoExecute(Sender: TObject);
    procedure mnu_CustosClick(Sender: TObject);
    procedure Imp_Custos_AllExecute(Sender: TObject);
    procedure mnu_VendasClick(Sender: TObject);
    procedure Imp_VendasExecute(Sender: TObject);
    procedure JvDBMaskEdit2Exit(Sender: TObject);
    procedure dta_baseExit(Sender: TObject);
    procedure rg_custo_m2_tipoClick(Sender: TObject);
    procedure Veloc_PeriodosExecute(Sender: TObject);
    procedure ato_PercKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Veloc_SomarPercentuaisExecute(Sender: TObject);
    procedure btn_AgrupamentosClick(Sender: TObject);
    procedure GRID_CustosDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure GRID_ConstruDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure GRID_VelocDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure Distrib_MostrarExecute(Sender: TObject);
    procedure btn_TiposClick(Sender: TObject);
    procedure btn_DistribClick(Sender: TObject);
    procedure btn_ConstruClick(Sender: TObject);
    procedure btn_VelocClick(Sender: TObject);
    procedure btn_ConfigClick(Sender: TObject);
    procedure Custo1Click(Sender: TObject);
    procedure Curva1Click(Sender: TObject);
    procedure btn_CurvasClick(Sender: TObject);
    procedure Constru_MostrarExecute(Sender: TObject);
    procedure Veloc_MostrarExecute(Sender: TObject);
    procedure mnu_TiposClick(Sender: TObject);
    procedure btn_PesquisarClick(Sender: TObject);
    procedure All_PlanilhasExecute(Sender: TObject);
    procedure All_EmpreendimentosExecute(Sender: TObject);
    procedure btn_UltimoClick(Sender: TObject);
    procedure btn_ProximoClick(Sender: TObject);
    procedure btn_AnteriorClick(Sender: TObject);
    procedure btn_PrimeiroClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure GRID_ConfigDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Config_MostrarExecute(Sender: TObject);
    procedure btn_NovoClick(Sender: TObject);
    procedure btn_SalvarClick(Sender: TObject);
    procedure btn_ExcluirClick(Sender: TObject);
    procedure btn_DesfazerClick(Sender: TObject);
    procedure Planilha_MostrarExecute(Sender: TObject);
    procedure btn_MostraPlanilhasClick(Sender: TObject);
    procedure btn_MostraEmpreendClick(Sender: TObject);
    procedure Empreendimento1Click(Sender: TObject);
    procedure btn_MostraEmprendClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Paineis(status: Boolean);
    procedure Hab_Botoes(status : Boolean);
    procedure Del_Auxiliares(estudo, tabela : String);
    procedure Inc_Auxiliares(sqlx: String);
    function incremento(campo, tabela:string) : String;
    procedure Dt_Base_Exit;
    procedure juntaAll;
    function getMesParaInclusao : Integer;
    procedure mesclar(idEmpreendimento : Integer);
    procedure getTamanhoDoFluxo(idEmpreendimento : Integer);
  private
    { Private declarations }
  public
    { Public declarations }
    id_empreend, id_planilha, res_tipo : Integer;
    //function Mes_mais(data, mais : Integer) : Integer;
    CDS_Agrupamento : CDS_Agrup_Class;
    res11_vp, res11_atual, res11_juros,
    res70_vp, res70_atual, res70_juros : Real;
    multi : boolean;
    tamanhoDesteFluxo, dataBaseY, dataBaseMenor : Integer;
    dataBaseX, nomeConsolidado : String;
  end;

var
  Viab_Estudo: TViab_Estudo;

implementation

uses GCC_RaveU, uDataModule, uEmpreendimentos, uViab_ResumoMulti,
  uViab_FluxoAll;

{uses GCC_Variaveis, VIAB_Rotinas, GCC_Rotinas,
  Viab_EmpreendU, Viab_CurvasU,
  Viab_CustosU, Viab_Config_AgrupamentosU,
  Viab_TiposU, Viab_ConfigU, Viab_VelocU,
  Viab_Constru_EtapasU, Viab_ConstruU, Viab_DistribuicaoU, LandBankU, Viab_DMu,
  Viab_Estudo_ParcelasU, ACO_Custo_AdmU, Viab_Estudo_ExportarU,
  Viab_ParamVendasU, EmpreendimentosU;   }

{$R *.dfm}

procedure TViab_Estudo.btn_MostraEmprendClick(Sender: TObject);
begin
  Mostrar01('Mostra Empreendimentos','NOME','Nome',450,Viab_Empreend.DS);
end;

procedure TViab_Estudo.btn_MostraPlanilhasClick(Sender: TObject);
begin
  inherited;
  Mostrar01('Mostra Estudos','DESCRICAO','Descrição',450,DS);
  Planilha_Mostrar.Execute;
end;

procedure TViab_Estudo.btn_NovoClick(Sender: TObject);
var
  I : Integer;
  campo : TField;
begin
  inherited;
  Paineis(True);
  Planilha_Limpar.Execute;
  qryCadastro.FieldByName('DESCRICAO').AsString := 'ESTUDO ' + Copy(IntToStr(101 + qryCadastro.RecordCount),2,2);
  //parc_apos.Text := '1';

  for I := 0 to Viab_Estudo.ComponentCount-1 do
    begin
      if Viab_Estudo.Components[I].ClassType = TJvDBCheckBox then
          TJvDBCheckBox(Viab_Estudo.Components[I]).checked := False;

      if Viab_Estudo.Components[I].ClassType = TDBRadioGroup then
          TDBRadioGroup(Viab_Estudo.Components[I]).value := '1';
    end;
end;

procedure TViab_Estudo.btn_PesquisarClick(Sender: TObject);
begin
    Mostrar01('Mostra Estudos','DESCRICAO','Descrição',450,DS);
    Config_Mostrar.Execute;
end;

procedure TViab_Estudo.btn_PrimeiroClick(Sender: TObject);
begin
  inherited;
  Planilha_Mostrar.Execute;
end;

procedure TViab_Estudo.btn_ProximoClick(Sender: TObject);
begin
  inherited;
  Planilha_Mostrar.Execute;
end;

procedure TViab_Estudo.btn_SalvarClick(Sender: TObject);
var
  sqlx, codigox : String;
  novo : Boolean;
  codigo : Integer;
  soma : Real;
begin
  if Planilha.Text = '' then
    begin
      ShowMessage('A Descrição do Estudo é Obrigatória');
      Planilha.SetFocus;
      Exit;
    end;

  if not (rg_Receita_Tipo.ItemIndex in [0,1]) then rg_Receita_Tipo.ItemIndex := 0;

   {
   soma := (STF(ato_Perc.Text) +
       STF(parc_Perc.Text) +
       STF(ref_Perc.Text) +
       STF(cha_Perc.Text) +
       STF(fin_Perc.Text));

       if (soma > 0) and (soma <> 100) then
       begin
         ShowMessage('Soma dos percentuais de vendas diferente de 100 %.');
         ato_Perc.SetFocus;
         Exit;
       end;
   }

  if qryCadastro.state in [dsInsert] then novo := True
  else novo := False;

  inherited;

  {if novo then
    begin

      codigox := incremento('id_agrupamento','viab_agrupamentos');
      sqlx := 'insert into viab_agrupamentos(id_agrupamento, descricao, id_estudo) ' +
              ' values (' + codigox + ',' + #39 + 'AGRUP 01' + #39 + ',' +
              qryCadastro.FieldByName('ID_ESTUDO').AsString + ')';
      Inc_Auxiliares(sqlx);

    end; }

  edicao.Enabled := True;
  Paineis(False);
  estudox.Text := IntToStr(qryCadastro.RecordCount);
  Planilha_Mostrar.Execute;
  Hab_Botoes(True);
end;

procedure TViab_Estudo.btn_UltimoClick(Sender: TObject);
begin
  inherited;
  Planilha_Mostrar.Execute;
end;

procedure TViab_Estudo.btn_VelocClick(Sender: TObject);
begin
  if qryCadastro.state in [dsInsert,dsEdit] then
      btn_salvar.Click;

  Tabelax := 'VIAB_VELOC';
  id_cod := 0;
  Viab_Veloc.ShowModal;
  Viab_Veloc.Refresh;
  btn_Desfazer.Click;
  Planilha_Mostrar.Execute;
end;


procedure TViab_Estudo.Button1Click(Sender: TObject);
begin
  inherited;
  Tabelax := 'VIAB_PARAMVENDAS';
  sqlx := 'select * from VIAB_PARAMVENDAS where ID_ESTUDO = ' + #39 +
            IntToStr(qryCadastro.FieldByName('ID_ESTUDO').AsInteger + 0) + #39 +
            ' order by ID_PARAMVENDAS';
  id_cod := 0;
  Viab_ParamVendas.ShowModal;
  Planilha_Mostrar.Execute;
end;

procedure TViab_Estudo.btn_ConstruClick(Sender: TObject);
begin
  if qryCadastro.state in [dsInsert,dsEdit] then
      btn_salvar.Click;

  Tabelax := 'VIAB_CONSTRU';
  id_cod := 0;
  Viab_Constru.ShowModal;
  Viab_Constru.Refresh;
  btn_Desfazer.Click;
  Planilha_Mostrar.Execute;
end;

procedure TViab_Estudo.cha_PercExit(Sender: TObject);
begin
  Veloc_SomarPercentuais.Execute;
end;

procedure TViab_Estudo.cha_PercKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  Veloc_SomarPercentuais.Execute;
end;

procedure TViab_Estudo.btn_Terreno_CorClick(Sender: TObject);
begin
  id_cod := 11;
  Imp_Custo.Execute;
end;

procedure TViab_Estudo.btn_Terreno_DesClick(Sender: TObject);
begin
  id_cod := 10;
  Imp_Custo.Execute;
end;

procedure TViab_Estudo.btn_TiposClick(Sender: TObject);
begin
  if qryCadastro.state in [dsInsert,dsEdit] then
      btn_salvar.Click;

  Tabelax := 'viab_tipos';
  id_cod := 0;
  sqlx := 'select * from ' + Tabelax + ' order by DESCRICAO';
  if Viab_Tipos = nil then
    Application.CreateForm(TViab_Tipos,Viab_Tipos);

  Viab_Tipos.ShowModal;
  Config_Mostrar.Execute;

end;

procedure TViab_Estudo.btn_Tx_AdmClick(Sender: TObject);
begin
  id_cod := 4;
  Imp_Custo.Execute;
end;

procedure TViab_Estudo.btn_Tx_AssistClick(Sender: TObject);
var
  CDS : TClientDataSet;
  I : Integer;
begin
  CDS := TClientDataSet.Create(nil);
  with CDS do
    begin
      FieldDefs.Clear;
      FieldDefs.Add('id_estudo',ftInteger);
      FieldDefs.Add('empreend_nome',ftString,40,false);
      FieldDefs.Add('area',ftFloat);
      CreateDataSet;
      Open;
      EmptyDataSet;

      for I := 0 to Length(Rel_Custo_Adm) - 1 do
        begin
          Append;
          FieldByName('id_estudo').AsInteger := Rel_Custo_Adm[I].id_estudo;
          FieldByName('empreend_nome').AsString := Rel_Custo_Adm[I].nome;
          //FieldByName('area').AsFloat := Rel_Custo_Adm[I].area;
          Post;
        end;






    end;


  

  CDS.Free;
end;

procedure TViab_Estudo.btn_CurvasClick(Sender: TObject);
begin
  if qryCadastro.state in [dsInsert,dsEdit] then
      btn_salvar.Click;

  Tabelax := 'viab_curvas';
  id_cod := 0;
  sqlx := 'select * from viab_curvas';
  if Viab_Curvas = nil then
    Application.CreateForm(TViab_Curvas,Viab_Curvas);

  Viab_Curvas.ShowModal;
  //Mostrar_Constru.Execute;
end;

procedure TViab_Estudo.Curva1Click(Sender: TObject);
begin
  btn_Curvas.Click;
end;

procedure TViab_Estudo.Custo1Click(Sender: TObject);
begin
  btn_Custos.Click;  
end;

procedure TViab_Estudo.CustoAdministrativo1Click(Sender: TObject);
begin
  {Tabelax := 'aco_custo_adm';
  id_cod := 0;
  sqlx := 'select * from ' + Tabelax + ' order by MES';

  if Aco_Custo_Adm = nil then
    Application.CreateForm(TAco_Custo_Adm,Aco_Custo_Adm);
  Aco_Custo_Adm.ShowModal; }
end;

procedure TViab_Estudo.CustoAdministrativoreas1Click(Sender: TObject);
begin

  //Imp_Custo_Adm_Areas.Execute;
  Mostra_Custo_Adm_Areas.Execute
end;

procedure TViab_Estudo.Custo_Adm_MontaExecute(Sender: TObject);
var
  I, J, inicio, fim, mais, mes, ano, qt_emp : Integer;
  dt_base : String;
  area : Real;
begin
  {Usando duas Arrays para Relatorio Geral :
   Rel_Custo_Adm[e].id_estudo
                   .nome
   Rel_Custo_Adm_Meses[e,m] := area
   e uma para Cálculo do Empreendimento (4 - Custo Adm)
   Custo_Adm[m].mes
   Custo_Adm[m].area
   }

  with qryAuxiliar do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select * from VIAB_ESTUDOS where custo_adm_exclusao < 1  or id_estudo = ' +
               qryCadastro.FieldByName('ID_ESTUDO').AsString);
      Open;
      First;
      inicio := 999999;
      fim := 0;
      qt_emp := RecordCount;
      while not EOF do
        begin
          dt_base := FieldByName('dt_base').AsString;
          ano := Zero(Copy(dt_base,4,4) + Copy(dt_base,1,2));
          if Mes_mais(ano,0) > 100000 then
            inicio := MIN(inicio,Mes_mais(ano,0));
          mais := FieldByName('inicio_construcao').AsInteger + FieldByName('tempo_construcao').AsInteger - 1;
          fim := MAX(fim,Mes_mais(ano,mais));
          Next;
        end;
    end;

  fim := Meses(inicio,fim) + 1;
  if not fim > 0 then fim := 0;


  SetLength(Rel_Custo_Adm,qt_emp);
  SetLength(Rel_Custo_Adm_Meses,qt_emp,fim);
  for I := 0 to Length(Rel_Custo_Adm_Meses) - 1 do
    for J := 0 to Length(Rel_Custo_Adm_Meses[0]) - 1 do
      Rel_Custo_Adm_Meses[I,J] := 0;

  SetLength(Custo_Adm,fim);

  mais := - 1;
  for I := 0 to Length(Custo_Adm) - 1 do
    begin
      mais := mais + 1;
      Custo_Adm[I].mes := Mes_mais(inicio,mais);
      Custo_Adm[I].area := 0;
    end;

  with qryAuxiliar do
    begin
      First;
      mais := -1;
      id_custo := -1;
      while not EOF do
        begin
          dt_base := FieldByName('dt_base').AsString;
          inicio := Zero(Copy(dt_base,4,4) + Copy(dt_base,1,2));
          mais := FieldByName('inicio_construcao').AsInteger + FieldByName('tempo_construcao').AsInteger - 1;
          fim := Mes_mais(inicio,mais);

          if FieldByName('area_real_total').AsFloat > 0 then
            area := FieldByName('area_real_total').AsFloat
          else
            with qryAuxiliar2 do  // somar area
              begin
                Close;
                SQL.Clear;
                SQL.Add('select * from VIAB_CONFIG where ID_ESTUDO = ' + qryAuxiliar.FieldByName('id_estudo').AsString);
                Open;
                First;
                area := 0;
                while not EOF do
                  begin
                    area := area + (FieldByName('config_qtde_total').AsFloat *
                                    FieldByName('config_area_real').AsFloat);
                    Next;
                  end;
              end;

          id_custo := id_custo + 1;
          Rel_Custo_Adm[id_custo].id_estudo := FieldByName('id_estudo').AsInteger;

          with qryAuxiliar3 do  // nome empreend
              begin
                Close;
                SQL.Clear;
                SQL.Add('select * from VIAB_EMPREENDIMENTOS where ID_VIAB_EMPREEND = ' +
                         qryAuxiliar.FieldByName('id_viab_empreend').AsString);
                Open;
                First;
              end;

          Rel_Custo_Adm[id_custo].nome := qryAuxiliar3.FieldByName('nome').AsString;

          for I := 0 to Length(Custo_Adm) - 1 do
            if (Custo_Adm[I].mes >= inicio) and (Custo_Adm[I].mes <= fim) then
              begin
                Custo_Adm[I].area := Custo_Adm[I].area + area;
                Rel_Custo_Adm_Meses[id_custo,I] := area;
              end;
          Next;
        end;
    end;
end;

procedure TViab_Estudo.Empreendimento1Click(Sender: TObject);
begin
  Tabelax := 'viab_empreendimentos';
  id_cod := 0;
  sqlx := 'select * from ' + Tabelax + ' order by NOME';

  if Viab_Empreend = nil then
    Application.CreateForm(TViab_Empreend,Viab_Empreend);
  Viab_Empreend.ShowModal;
  Viab_Empreend.qryCadastro.Refresh;
  if Viab_Empreend.qryCadastro.RecordCount > 0 then All_Planilhas.Execute
  else btn_Novo.Enabled := False;
end;

procedure TViab_Estudo.Excel1Click(Sender: TObject);
begin
  multi := false;
  Imp_Excel.Execute;

end;

procedure TViab_Estudo.ExportarEstudo1Click(Sender: TObject);
begin
  {if Viab_Estudo_Exportar = nil then
    Application.CreateForm(TViab_Estudo_Exportar,Viab_Estudo_Exportar);
  Viab_Estudo_Exportar.ShowModal; }
end;

procedure TViab_Estudo.fin_PercExit(Sender: TObject);
begin
  Veloc_SomarPercentuais.Execute;
end;

procedure TViab_Estudo.fin_PercKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  Veloc_SomarPercentuais.Execute;
end;

procedure TViab_Estudo.FluxodeCaixaPermutas2Click(Sender: TObject);
begin
  Imp_Fluxo.Execute;

end;

procedure TViab_Estudo.FormActivate(Sender: TObject);
begin
  //Screen.ActiveForm.Left := 5;
  //Screen.ActiveForm.Top := 50;
end;

procedure TViab_Estudo.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if qryCadastro.state in [dsInsert,dsEdit] then
      qryCadastro.CancelUpdates;
  Viab_Empreend.qryCadastro.Close;
  //Viab_Config_Agrupamentos.qryCadastro.Close;
  Viab_Tipos.qryCadastro.Close;
  Viab_Config.qryCadastro.Close;
  Viab_Veloc.qryCadastro.Close;
  Viab_Curvas.qryCadastro.Close;
  Viab_Constru.qryCadastro.Close;
  Viab_Custos.qryCadastro.Close;
  Viab_Distribuicao.qryCadastro.Close;
  FillChar(Fluxo_Fin, SizeOf(Fluxo_Fin), #0);    
end;

procedure TViab_Estudo.FormShow(Sender: TObject);
begin
  CDS_Agrupamento := CDS_Agrup_Class.Create;
  dsAgrupamentos.DataSet := CDS_Agrupamento.CDS_Agrupa;


  //path_relat := '\\suporte\progs\relat\';
  Desabilitar;
  //MudaFoco;
  salvarx.Caption := '';
  Paineis(False);
  pagecontrol.ActivePageIndex:=0;
  edicao.Enabled := True;

  // LandBank
  if LandBank = nil then
    Application.CreateForm (TLandBank, LandBank);
  LandBank.qryCadastro.Open;

  // Empreend
  if Viab_Empreend = nil then
    Application.CreateForm (TViab_Empreend, Viab_Empreend);
  Viab_Empreend.qryCadastro.Open;

  // Estudo
  qryCadastro.Open;

  {// Agrupamentos
  if Viab_Config_Agrupamentos = nil then
    Application.CreateForm (TViab_Config_Agrupamentos, Viab_Config_Agrupamentos);
  Viab_Config_Agrupamentos.qryCadastro.Open;    }

  // Tipos
  if Viab_Tipos = nil then
    begin
      sqlx := 'select * from VIAB_TIPOS order by DESCRICAO';
      Application.CreateForm (TViab_Tipos, Viab_Tipos);
    end;
  Viab_Tipos.qryCadastro.Open;

  // Config
  if Viab_Config = nil then
    Application.CreateForm (TViab_Config, Viab_Config);
  Viab_Config.qryCadastro.Open;

  // ParamVendas
  if Viab_ParamVendas = nil then
    Application.CreateForm (TViab_ParamVendas, Viab_ParamVendas);
  Viab_ParamVendas.qryCadastro.IndexFieldNames := 'id_estudo';
  Viab_ParamVendas.qryCadastro.Open;

  // Veloc
  if Viab_Veloc = nil then
    Application.CreateForm (TViab_Veloc, Viab_Veloc);
  Viab_Veloc.qryCadastro.IndexFieldNames := 'agrupamento,veloc_inicio';
  Viab_Veloc.qryCadastro.Open;

  // Curvas
  if Viab_Curvas = nil then
    begin
      sqlx := 'select * from VIAB_CURVAS order by DESCRICAO';
      Application.CreateForm (TViab_Curvas, Viab_Curvas);
    end;
  Viab_Curvas.qryCadastro.Open;

  // Constru
  if Viab_Constru = nil then
    Application.CreateForm (TViab_Constru, Viab_Constru);
  Viab_Constru.qryCadastro.Open;

 // Custo_Adm
  {if Aco_Custo_Adm = nil then
    begin
      sqlx := 'select * from aco_custo_adm order by MES';
      Application.CreateForm (TAco_Custo_Adm, Aco_Custo_Adm);
    end;
  Aco_Custo_Adm.qryCadastro.Open;  }

 // Custos
  if Viab_Custos = nil then
    begin
      sqlx := 'select * from viab_custos order by DESCRICAO';
      Application.CreateForm (TViab_Custos, Viab_Custos);
    end;
  Viab_Custos.qryCadastro.Open;

  // Viab Distribuicao
  if Viab_Distribuicao = nil then
    Application.CreateForm (TViab_Distribuicao, Viab_Distribuicao);

  // Empreendimentos
  if Empreendimentos = nil then
    Application.CreateForm (TEmpreendimentos, Empreendimentos);
  //Empreendimentos.Compatibilidade;
  Empreendimentos.qryCadastro.Open;

  //Viab_Distribuicao.qryCadastro.Open;
  Viab_Distribuicao.qryCadastro.IndexFieldNames := 'custo,custo_inicio';
  Viab_Distribuicao.qryCadastro.Open;
  Viab_Distribuicao.qryCustos.Open;

  All_Empreendimentos.Execute;

end;

procedure TViab_Estudo.GRID_ConfigDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
const IsChecked : array[0..1] of Integer =
      (DFCS_BUTTONCHECK, DFCS_BUTTONCHECK or DFCS_CHECKED);
var
  DrawState: Integer;
  DrawRect: TRect;
begin
  if (gdFocused in State) then
    begin
      if (Column.Field.FieldName = ck_Fechado.DataField) then begin
          ck_Fechado.Left := Rect.Left + GRID_Config.Left + 2;
          ck_Fechado.Top := Rect.Top + GRID_Config.top + 2;
          ck_Fechado.Width := Rect.Right - Rect.Left;
          ck_Fechado.Height := Rect.Bottom - Rect.Top;
          ck_Fechado.Visible := True;
          end;
      if (Column.Field.FieldName = ck_GE.DataField) then begin
          ck_GE.Left := Rect.Left + GRID_Config.Left + 2;
          ck_GE.Top := Rect.Top + GRID_Config.top + 2;
          ck_GE.Width := Rect.Right - Rect.Left;
          ck_GE.Height := Rect.Bottom - Rect.Top;
          ck_GE.Visible := True;
          end
    end
  else
    begin
        if (Column.Field.FieldName = ck_Fechado.DataField) then begin
            DrawRect:=Rect;
            InflateRect(DrawRect,-1,-1);
            DrawState := ISChecked[Column.Field.AsInteger];
            GRID_Config.Canvas.FillRect(Rect);
            DrawFrameControl(GRID_Config.Canvas.Handle, DrawRect,
              DFC_BUTTON, DrawState);
            end;
        if (Column.Field.FieldName = ck_GE.DataField) then begin
            DrawRect:=Rect;
            InflateRect(DrawRect,-1,-1);
            DrawState := ISChecked[Column.Field.AsInteger];
            GRID_Config.Canvas.FillRect(Rect);
            DrawFrameControl(GRID_Config.Canvas.Handle, DrawRect,
              DFC_BUTTON, DrawState);
            end;
    end;
  ShowScrollBar(GRID_Config.Handle,SB_HORZ,False);
  ShowScrollBar(GRID_Config.Handle,SB_VERT,True);
end;

procedure TViab_Estudo.GRID_ConstruDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  ShowScrollBar(GRID_Constru.Handle,SB_HORZ,False);
  ShowScrollBar(GRID_Constru.Handle,SB_VERT,True);
end;

procedure TViab_Estudo.GRID_CustosDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  ShowScrollBar(GRID_Custos.Handle,SB_HORZ,False);
  ShowScrollBar(GRID_Custos.Handle,SB_VERT,True);
end;

procedure TViab_Estudo.GRID_VelocDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
  ShowScrollBar(GRID_Veloc.Handle,SB_HORZ,False);
  ShowScrollBar(GRID_Veloc.Handle,SB_VERT,True);
end;

procedure TViab_Estudo.Imp_CustoExecute(Sender: TObject);
var
 I : Integer;
 CDS : TClientDataSet;
begin
  with qryAuxiliar do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select * from VIAB_CUSTOS where ID_CUSTO = :ID_CUSTO');
      ParamByName('ID_CUSTO').AsInteger := id_cod;
      Open
    end;

  CDS := TClientDataSet.Create(nil);

  with CDS do
    begin
      FieldDefs.Clear;
      FieldDefs.Add('mes',ftInteger);
      FieldDefs.Add('mex',ftString,40,false);
      FieldDefs.Add('valor',ftFloat);
      FieldDefs.Add('valor_VP',ftFloat);
      FieldDefs.Add('area',ftFloat);
      FieldDefs.Add('custo_m2',ftFloat);
      CreateDataSet;
      Open;
      EmptyDataSet;
       for I := 0 to Length(Fluxo_Fin[0]) - 1 do
        begin
          Append;
          FieldByName('mes').AsInteger := I;
          FieldByName('mex').AsString := Fluxo_Fin[0,I].mex;
          FieldByName('valor').AsFloat := Fluxo_Fin[id_cod,I].valor;
          FieldByName('valor_VP').AsFloat := Fluxo_Fin[id_cod,I].VP;
          FieldByName('area').AsFloat := Fluxo_Fin[id_cod,I].area;
          FieldByName('custo_m2').AsFloat := Fluxo_Fin[id_cod,I].custo_m2;
          Post;
        end;
    end;

  GCC_RAVE.DSC.DataSet := CDS;
  with GCC_RAVE.PROJ do
    begin
      Close;
      ProjectFile := path_relat + 'Viab_Custo.rav';
      Open;
      SetParam('nome',empreendimento.Text);
      SetParam('planilha',planilha.Text);
      SetParam('custox',qryAuxiliar.FieldByName('DESCRICAO').AsString);
      SetParam('area_real_total',FormatFloat('#,0.00',Area_Real_Final));
      if id_cod = 4 then ExecuteReport('rep_Custo_Adm')
      else ExecuteReport('rep_Custo');
    end;
  CDS.Free;
end;

procedure TViab_Estudo.Imp_Custos_AllExecute(Sender: TObject);
var
 I, J, K : Integer;
 CDS : TClientDataSet;
begin
  CDS := TClientDataSet.Create(nil);
  with CDS do
    begin
      //FieldDefs.Clear;
      FieldDefs.Add('mes',ftInteger);
      FieldDefs.Add('mex',ftString,40,false);
      FieldDefs.Add('construcao',ftFloat);
      FieldDefs.Add('projetos',ftFloat);
      FieldDefs.Add('tx_adm',ftFloat);
      FieldDefs.Add('assistencia',ftFloat);
      FieldDefs.Add('marketing',ftFloat);
      FieldDefs.Add('corretagem',ftFloat);
      FieldDefs.Add('impostos',ftFloat);
      FieldDefs.Add('ter_itbi',ftFloat);
      FieldDefs.Add('ter_desemb',ftFloat);
      FieldDefs.Add('ter_corret',ftFloat);
      FieldDefs.Add('indices',ftFloat);
      FieldDefs.Add('despesas',ftFloat);
      FieldDefs.Add('total',ftFloat);
      CreateDataSet;
      Open;
      EmptyDataSet;

      for I := 0 to Length(Fluxo_Fin[0]) - 1 do
        begin
          Append;

          FieldByName('mes').AsInteger := I;
          FieldByName('mex').AsString := Fluxo_Fin[0,I].mex;
          FieldByName('construcao').AsFloat := Fluxo_Fin[2,I].valor;
          FieldByName('projetos').AsFloat := Fluxo_Fin[3,I].valor;
          FieldByName('tx_adm').AsFloat := Fluxo_Fin[4,I].valor;
          FieldByName('assistencia').AsFloat := Fluxo_Fin[5,I].valor;
          FieldByName('marketing').AsFloat := Fluxo_Fin[6,I].valor;
          FieldByName('corretagem').AsFloat := Fluxo_Fin[7,I].valor;
          FieldByName('impostos').AsFloat := Fluxo_Fin[8,I].valor;
          FieldByName('ter_itbi').AsFloat := Fluxo_Fin[9,I].valor;
          FieldByName('ter_desemb').AsFloat := Fluxo_Fin[10,I].valor;
          FieldByName('ter_corret').AsFloat := Fluxo_Fin[11,I].valor;
          FieldByName('indices').AsFloat := Fluxo_Fin[12,I].valor;
          FieldByName('despesas').AsFloat := Fluxo_Fin[13,I].valor;

          Fvalor := 0;
          for J := 2 to 13 do Fvalor := Fvalor + Fluxo_Fin[J,I].valor;
          FieldByName('total').AsFloat := Fvalor;

          Post;
        end;
    end;
  GCC_RAVE.DSC.DataSet := CDS;
  with GCC_RAVE.PROJ do
    begin
      Close;
      ProjectFile := path_relat + 'Viab_Custos_All.rav';
      StoreRAV := True;
      Open;
      SetParam('nome',empreendimento.Text);
      SetParam('planilha',planilha.Text);
      ExecuteReport('rep_Custos_All');
    end;
  CDS.Free;

end;

procedure TViab_Estudo.Imp_Custo_Adm_Areas2Execute(Sender: TObject);
var
 I, emp, mes, qt_emp : Integer;
 colx : String;
 CDS : TClientDataSet;
 E_mes, Custo_m2, Custo_Adm_Valor : Real;
begin
  {qt_emp := Length(Rel_Custo_Adm);
  Custo_Adm_Valor := Aco_Custo_Adm.qryCadastro.FieldByName('VALOR').AsFloat;

  CDS := TClientDataSet.Create(nil);
  with CDS do
    begin
      FieldDefs.Clear;
      FieldDefs.Add('mes',ftInteger);
      FieldDefs.Add('mex',ftString,40,false);
      FieldDefs.Add('total',ftFloat);
      FieldDefs.Add('custo_m2',ftFloat);
      for I := 0 to Length(Rel_Custo_Adm) - 1 do
        begin
          colx := Rel_Custo_Adm[I].nome;
          FieldDefs.Add(colx,ftFloat);
        end;
      CreateDataSet;
      Open;
      EmptyDataSet;
       for emp := 0 to Length(Rel_Custo_Adm) - 1 do
        begin
          for mes := 0 to Length(Rel_Custo_Adm_Meses[emp]) - 1 do
            begin
              Append;
              FieldByName('mes').AsInteger := mes;
              FieldByName('mex').AsString := 'XXX/0000';

              E_mes := 0;
              for I := 0 to Length(Rel_Custo_Adm_Meses) - 1 do
                E_mes := E_mes + Rel_Custo_Adm_Meses[emp,mes];
              FieldByName('total').AsFloat := E_mes;

              if E_mes > 1 then Custo_m2 := Custo_Adm_Valor / E_mes
              else Custo_m2 := Custo_Adm_Valor;
              FieldByName('custo_m2').AsFloat := Custo_m2;

              for I := 0 to Length(Rel_Custo_Adm) - 1 do
                begin
                  colx := Rel_Custo_Adm[I].nome;
                  FieldByName(colx).AsFloat := E_mes;
                end;
              Post;
            end;
        end;
    end;


  CDS.Free;}
end;

procedure TViab_Estudo.Imp_ExcelExecute(Sender: TObject);
var
  Planilha : OLEvariant;
  I, J, K, pagina, linha, bloco, coluna, status, und_qtde, gar_qtde, dep_qtde,
  inicio, fim, checaLinha : Integer;
  intervalo, validade, nomearq, SH : String;
  totalJuros, totalLinha : Real;
  qr : TZquery;
  mostrarTotaisResumo : boolean;
begin
  Planilha := CreateOleObject('Excel.Application');
  Planilha.Workbooks.Add;
  Planilha.Caption := 'Estudo de Viabilidade';
  Planilha.DisplayAlerts := False;
  Planilha.Visible := True;
  Planilha.ActiveSheet.PageSetup.Zoom := 65;
  Planilha.ActiveSheet.PageSetup.Orientation := 2;

  Planilha.ActiveSheet.PageSetup.TopMargin    := 25;
  Planilha.ActiveSheet.PageSetup.LeftMargin    := 40;
  Planilha.ActiveSheet.PageSetup.RightMArgin    := 30;
  Planilha.ActiveSheet.PageSetup.BottomMargin    := 30;

  Planilha.Range['A1'].ColumnWidth := 8;
  Planilha.Range['B1'].ColumnWidth := 10;
  Planilha.Range['C1: AA1'].ColumnWidth := 15;

  linha := 1;
  Planilha.Range['A1:E1'].Merge;
  Planilha.cells[linha,1] := 'COTA Empreendimentos Imobiliários Ltda';
  linha := linha + 1;
  Planilha.Range['A2:Z2'].Merge;

  if multi then
    Planilha.cells[linha,1] := 'Fluxo Financeiro : ' + nomeConsolidado
  else
    Planilha.cells[linha,1] := 'Fluxo Financeiro - ' + empreendimento.Text;

//  Planilha.Range['A1:A2'].HorizontalAlignment := 2;

//  Planilha.Range['A' + intToStr(linha) + ':O' + intToStr(linha + 1)].Font.Bold := 1;
//  Planilha.Range['A' + intToStr(linha) + ':O' + intToStr(linha + 1)].Borders.LineStyle := 1;
//  Planilha.Range['A' + intToStr(linha) + ':O' + intToStr(linha)].Interior.Color := clSilver;

  linha := linha + 2;
  Planilha.Range['A' + intToStr(linha) + ':AA' + intToStr(linha + 1)].HorizontalAlignment := 3;

  Planilha.Range['A' + intToStr(linha) + ':B' + intToStr(linha + 1)].Merge;
  Planilha.Range['A' + intToStr(linha) + ':B' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['A' + intToStr(linha) + ':B' + intToStr(linha + 1)].Borders.LineStyle := 1;
  Planilha.Range['A' + intToStr(linha)].VerticalAlignment := 2;
  Planilha.cells[linha,1] := 'Mês';

  Planilha.Range['C' + intToStr(linha) + ':C' + intToStr(linha + 1)].Merge;
  Planilha.Range['C' + intToStr(linha) + ':C' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['C' + intToStr(linha) + ':C' + intToStr(linha + 1)].Borders.LineStyle := 1;
  Planilha.Range['C' + intToStr(linha)].VerticalAlignment := 2;
  Planilha.cells[linha,3] := 'Receita';

  Planilha.Range['D' + intToStr(linha) + ':D' + intToStr(linha + 1)].Merge;
  Planilha.Range['D' + intToStr(linha) + ':D' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['D' + intToStr(linha) + ':D' + intToStr(linha + 1)].Borders.LineStyle := 1;
  Planilha.Range['D' + intToStr(linha)].VerticalAlignment := 2;
  Planilha.cells[linha,4] := 'Juros';

  Planilha.Range['E' + intToStr(linha) + ':E' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['E' + intToStr(linha) + ':E' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['E' + intToStr(linha) + ':E' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['E' + intToStr(linha) + ':E' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['E' + intToStr(linha) + ':E' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,5] := 'Total da';
  Planilha.cells[linha + 1,5] := 'Receita';


  Planilha.Range['F' + intToStr(linha) + ':F' + intToStr(linha + 1)].Merge;
  Planilha.Range['F' + intToStr(linha) + ':F' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['F' + intToStr(linha) + ':F' + intToStr(linha + 1)].Borders.LineStyle := 1;
  Planilha.Range['F' + intToStr(linha)].VerticalAlignment := 2;
  Planilha.cells[linha,6] := 'Construção';

  Planilha.Range['G' + intToStr(linha) + ':G' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['G' + intToStr(linha) + ':G' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['G' + intToStr(linha) + ':G' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['G' + intToStr(linha) + ':G' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['G' + intToStr(linha) + ':G' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,7] := 'Projetos/';
  Planilha.cells[linha + 1,7] := 'Aprovação';

  Planilha.Range['H' + intToStr(linha) + ':J' + intToStr(linha)].Merge;
  Planilha.Range['H' + intToStr(linha) + ':J' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['H' + intToStr(linha) + ':J' + intToStr(linha + 1)].Borders.LineStyle := 1;
  Planilha.cells[linha,8] := 'Terreno';
  Planilha.cells[linha + 1,8] := 'Desembolso';
  Planilha.cells[linha + 1,9] := 'Corretagem';
  Planilha.cells[linha + 1,10] := 'ITBI';

  Planilha.Range['K' + intToStr(linha) + ':K' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['K' + intToStr(linha) + ':K' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['K' + intToStr(linha) + ':K' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['K' + intToStr(linha) + ':K' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['K' + intToStr(linha) + ':K' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,11] := 'Índice Constr.';
  Planilha.cells[linha + 1,11] := 'Solo Criado';

  Planilha.Range['L' + intToStr(linha) + ':L' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['L' + intToStr(linha) + ':L' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['L' + intToStr(linha) + ':L' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['L' + intToStr(linha) + ':L' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['L' + intToStr(linha) + ':L' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,12] := 'Despesas';
  Planilha.cells[linha + 1,12] := 'Diversas';

  Planilha.Range['M' + intToStr(linha) + ':M' + intToStr(linha + 1)].Merge;
  Planilha.Range['M' + intToStr(linha) + ':M' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['M' + intToStr(linha) + ':M' + intToStr(linha + 1)].Borders.LineStyle := 1;
  Planilha.Range['M' + intToStr(linha)].VerticalAlignment := 2;
  Planilha.cells[linha,13] := 'Marketing';

  Planilha.Range['N' + intToStr(linha) + ':N' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['N' + intToStr(linha) + ':N' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['N' + intToStr(linha) + ':N' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['N' + intToStr(linha) + ':N' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['N' + intToStr(linha) + ':N' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,14] := 'Corretagem';
  Planilha.cells[linha + 1,14] := 's/ Vendas';

  Planilha.Range['O' + intToStr(linha) + ':O' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['O' + intToStr(linha) + ':O' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['O' + intToStr(linha) + ':O' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['O' + intToStr(linha) + ':O' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['O' + intToStr(linha) + ':O' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,15] := 'Impostos';
  Planilha.cells[linha + 1,15] := 'Federais';

  Planilha.Range['P' + intToStr(linha) + ':P' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['P' + intToStr(linha) + ':P' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['P' + intToStr(linha) + ':P' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['P' + intToStr(linha) + ':P' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['P' + intToStr(linha) + ':P' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,16] := 'Assistência';
  Planilha.cells[linha + 1,16] := 'Técnica';

  Planilha.Range['Q' + intToStr(linha) + ':Q' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['Q' + intToStr(linha) + ':Q' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['Q' + intToStr(linha) + ':Q' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['Q' + intToStr(linha) + ':Q' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['Q' + intToStr(linha) + ':Q' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,17] := 'Taxa de';
  Planilha.cells[linha + 1,17] := 'Administração';

  Planilha.Range['R' + intToStr(linha) + ':R' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['R' + intToStr(linha) + ':R' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['R' + intToStr(linha) + ':R' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['R' + intToStr(linha) + ':R' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['R' + intToStr(linha) + ':R' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,18] := 'Total dos';
  Planilha.cells[linha + 1,18] := 'Custos';

  Planilha.Range['S' + intToStr(linha) + ':U' + intToStr(linha)].Merge;
  Planilha.Range['S' + intToStr(linha) + ':U' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['S' + intToStr(linha) + ':U' + intToStr(linha + 1)].Borders.LineStyle := 1;
  Planilha.cells[linha,19] := 'Financiamento à Produção';
  Planilha.cells[linha + 1,19] := 'Receita';
  Planilha.cells[linha + 1,20] := 'Desembolso';
  Planilha.cells[linha + 1,21] := 'Juros';

  Planilha.Range['V' + intToStr(linha) + ':V' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['V' + intToStr(linha) + ':V' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['V' + intToStr(linha) + ':V' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['V' + intToStr(linha) + ':V' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['V' + intToStr(linha) + ':V' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,22] := 'Capital Próprio';
  Planilha.cells[linha + 1,22] := 'Juros';

  Planilha.Range['W' + intToStr(linha) + ':W' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['W' + intToStr(linha) + ':W' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['W' + intToStr(linha) + ':W' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['W' + intToStr(linha) + ':W' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['W' + intToStr(linha) + ':W' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,23] := 'Disponibilidade';
  Planilha.cells[linha + 1,23] := 'no mês';

  Planilha.Range['X' + intToStr(linha) + ':Z' + intToStr(linha)].Merge;
  Planilha.Range['X' + intToStr(linha) + ':Z' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['X' + intToStr(linha) + ':Z' + intToStr(linha + 1)].Borders.LineStyle := 1;
  Planilha.cells[linha,24] := 'Capital Próprio';
  Planilha.cells[linha + 1,24] := 'Desembolso';
  Planilha.cells[linha + 1,25] := 'Aporte';
  Planilha.cells[linha + 1,26] := 'Saldo';

  Planilha.Range['AA' + intToStr(linha) + ':AA' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['AA' + intToStr(linha) + ':AA' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['AA' + intToStr(linha) + ':AA' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['AA' + intToStr(linha) + ':AA' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['AA' + intToStr(linha) + ':AA' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,27] := 'Saldo';
  Planilha.cells[linha + 1,27] := 'no mês';

  linha := linha + 1;
  inicio := linha + 1;

  //ShowMessage(inttostr(Length(Fluxo_Fin[0])));

  for J := 0 to Length(Fluxo_Fin[0]) - 1 do
    begin


      totalLinha := 0;
      for K := 3 to 26 do
        totalLinha := totalLinha + Fluxo_Fin[K,J].valor;

//      totalLinha := 1;

      if totalLinha <> 0 then
        begin
        
      linha := linha + 1;
      Planilha.cells[linha,1] := J;
      Planilha.cells[linha,2] := '''' + Fluxo_Fin[0,J].mex;


      Planilha.cells[linha,3] := Fluxo_Fin[1,J].valor;   //parcelas
      Planilha.cells[linha,4] := Fluxo_Fin[1,J].juros;   //juros cliente
      Planilha.cells[linha,5] := '=SUM(C' + intToStr(linha) + ':D' + intToStr(linha) + ')';


      Planilha.cells[linha,6] := Fluxo_Fin[2,J].valor;   //custo construcao
      Planilha.cells[linha,7] := Fluxo_Fin[3,J].valor;   //projetos

      Planilha.cells[linha,8] := Fluxo_Fin[10,J].valor;  //terr desemb
      Planilha.cells[linha,9] := Fluxo_Fin[11,J].valor;  //terr corretagem
      Planilha.cells[linha,10] := Fluxo_Fin[9,J].valor;   //terr itbi

      Planilha.cells[linha,11] := Fluxo_Fin[12,J].valor;   //indices constru
      Planilha.cells[linha,12] := Fluxo_Fin[13,J].valor;  //desp diversas
      Planilha.cells[linha,13] := Fluxo_Fin[6,J].valor;   //marketing
      Planilha.cells[linha,14] := Fluxo_Fin[7,J].valor;   //corret s/ vendas
      Planilha.cells[linha,15] := Fluxo_Fin[8,J].valor;   //impostos
      Planilha.cells[linha,16] := Fluxo_Fin[5,J].valor;   //assist tecnics
      Planilha.cells[linha,17] := Fluxo_Fin[4,J].valor;   //tx administracao

//      Planilha.cells[linha,16] := Fluxo_Fin[32,J].valor;   //total custos
      Planilha.cells[linha,18] := '=SUM(F' + intToStr(linha) + ':Q' + intToStr(linha) + ')';

      Planilha.cells[linha,19] := Fluxo_Fin[33,J].valor;   //fin prod - receita
      Planilha.cells[linha,20] := Fluxo_Fin[34,J].valor;   //fin prod - desemb
      Planilha.cells[linha,21] := Fluxo_Fin[35,J].valor;   //fin prod - juros

      Planilha.cells[linha,22] := Fluxo_Fin[36,J].valor;   //cap prop - juros

      Planilha.cells[linha,23] := Fluxo_Fin[37,J].valor;   //disponibilidade mes

      Planilha.cells[linha,24] := Fluxo_Fin[38,J].valor;   //cap prop - desemb
      Planilha.cells[linha,25] := Fluxo_Fin[39,J].valor;   //cap prop - aporte
      Planilha.cells[linha,26] := Fluxo_Fin[40,J].valor;   //cap prop - saldo

      Planilha.cells[linha,27] := Fluxo_Fin[41,J].valor;   //fluxo - saldo



      Planilha.Range['C' + intToStr(linha) + ':AA' + intToStr(linha)].HorizontalAlignment := 4;
      Planilha.Range['C' + intToStr(linha) + ':AA' + intToStr(linha)].NumberFormat := '#.##0,00  ';
      fim := linha;
    end;
    end;

      linha := linha + 2;

    Planilha.Range['C' + intToStr(linha)].formula := '=SUM(C' + intToStr(inicio) + ':C' + intToStr(fim) + ')';
    Planilha.Range['D' + intToStr(linha)].formula := '=SUM(D' + intToStr(inicio) + ':D' + intToStr(fim) + ')';
    Planilha.Range['E' + intToStr(linha)].formula := '=SUM(E' + intToStr(inicio) + ':E' + intToStr(fim) + ')';
    Planilha.Range['F' + intToStr(linha)].formula := '=SUM(F' + intToStr(inicio) + ':F' + intToStr(fim) + ')';
    Planilha.Range['G' + intToStr(linha)].formula := '=SUM(G' + intToStr(inicio) + ':G' + intToStr(fim) + ')';
    Planilha.Range['H' + intToStr(linha)].formula := '=SUM(H' + intToStr(inicio) + ':H' + intToStr(fim) + ')';
    Planilha.Range['I' + intToStr(linha)].formula := '=SUM(I' + intToStr(inicio) + ':I' + intToStr(fim) + ')';
    Planilha.Range['J' + intToStr(linha)].formula := '=SUM(J' + intToStr(inicio) + ':J' + intToStr(fim) + ')';
    Planilha.Range['K' + intToStr(linha)].formula := '=SUM(K' + intToStr(inicio) + ':K' + intToStr(fim) + ')';
    Planilha.Range['L' + intToStr(linha)].formula := '=SUM(L' + intToStr(inicio) + ':L' + intToStr(fim) + ')';
    Planilha.Range['M' + intToStr(linha)].formula := '=SUM(M' + intToStr(inicio) + ':M' + intToStr(fim) + ')';
    Planilha.Range['N' + intToStr(linha)].formula := '=SUM(N' + intToStr(inicio) + ':N' + intToStr(fim) + ')';
    Planilha.Range['O' + intToStr(linha)].formula := '=SUM(O' + intToStr(inicio) + ':O' + intToStr(fim) + ')';
    Planilha.Range['P' + intToStr(linha)].formula := '=SUM(P' + intToStr(inicio) + ':P' + intToStr(fim) + ')';
    Planilha.Range['Q' + intToStr(linha)].formula := '=SUM(Q' + intToStr(inicio) + ':Q' + intToStr(fim) + ')';
    Planilha.Range['R' + intToStr(linha)].formula := '=SUM(R' + intToStr(inicio) + ':R' + intToStr(fim) + ')';
//    Planilha.Range['S' + intToStr(linha)].formula := '=SUM(S' + intToStr(inicio) + ':S' + intToStr(fim) + ')';
//    Planilha.Range['T' + intToStr(linha)].formula := '=SUM(T' + intToStr(inicio) + ':T' + intToStr(fim) + ')';
//    Planilha.Range['U' + intToStr(linha)].formula := '=SUM(U' + intToStr(inicio) + ':U' + intToStr(fim) + ')';
//    Planilha.Range['V' + intToStr(linha)].formula := '=SUM(V' + intToStr(inicio) + ':V' + intToStr(fim) + ')';
//    Planilha.Range['W' + intToStr(linha)].formula := '=SUM(W' + intToStr(inicio) + ':W' + intToStr(fim) + ')';
//    Planilha.Range['X' + intToStr(linha)].formula := '=SUM(X' + intToStr(inicio) + ':X' + intToStr(fim) + ')';
//    Planilha.Range['Y' + intToStr(linha)].formula := '=SUM(Y' + intToStr(inicio) + ':Y' + intToStr(fim) + ')';

    Planilha.Range['C' + intToStr(linha) + ':R' + intToStr(linha)].Font.Bold := 1;
    Planilha.Range['C' + intToStr(linha) + ':R' + intToStr(linha)].Borders.LineStyle := 1;

    //Totais - Resumo  mostrarTotaisResumo

    if ((idEstudo < 42) or
            (idEstudo > 52)) then
        begin
              linha := linha + 2;

              Planilha.cells[linha,3] := 'Totais';
              Planilha.cells[linha,5] := 'a VP';
              Planilha.cells[linha,7] := 'Sem Juros Cliente';
              Planilha.cells[linha,9] := 'Com Juros Cliente';
              Planilha.Range['C' + intToStr(linha) + ':R' + intToStr(linha)].Font.Bold := 1;
              Planilha.Range['D' + intToStr(linha) + ':R' + intToStr(linha)].HorizontalAlignment := 3;

              linha := linha + 1;

              Planilha.cells[linha,3] := 'Totais das Receitas';
              Planilha.cells[linha,5] := Rel_Res[11].VP;
              Planilha.cells[linha,7] := Rel_Res[11].atual;
              Planilha.cells[linha,9] := Rel_Res[11].atual + Rel_Res[11].juros;

              linha := linha + 1;

              Planilha.cells[linha,3] := 'Totais dos Custos';
              Planilha.cells[linha,5] := Rel_Res[70].VP;
              Planilha.cells[linha,7] := Rel_Res[70].atual;
              Planilha.cells[linha,9] := Rel_Res[70].juros;

              Planilha.Range['E' + intToStr(linha - 1) + ':I' + intToStr(linha)].HorizontalAlignment := 4;
              Planilha.Range['E' + intToStr(linha - 1) + ':I' + intToStr(linha)].NumberFormat := '#.##0,00  ';
        end;

      {
      SetParam('totVP_10',FormatFloat('#,0.00',Rel_Res[11].VP));
      SetParam('totVP_70',FormatFloat('#,0.00',Rel_Res[70].VP));
      SetParam('totVP_80',FormatFloat('#,0.00',Rel_Res[80].VP));
      SetParam('totVP_90',FormatFloat('#,0.00',Rel_Res[90].VP));
      SetParam('totsem_10',FormatFloat('#,0.00',Rel_Res[11].atual));
      SetParam('totsem_70',FormatFloat('#,0.00',Rel_Res[70].atual));
      SetParam('totsem_80',FormatFloat('#,0.00',Rel_Res[80].atual));
      SetParam('totsem_90',FormatFloat('#,0.00',Rel_Res[90].atual));
      SetParam('totcom_10',FormatFloat('#,0.00',Rel_Res[11].atual + Rel_Res[11].juros));
      SetParam('totcom_70',FormatFloat('#,0.00',Rel_Res[70].juros));
      SetParam('totcom_80',FormatFloat('#,0.00',Rel_Res[80].juros));
      SetParam('totcom_90',FormatFloat('#,0.00',Rel_Res[90].juros));
      }

  if not multi then
    begin



  if idEstudo = 31 then    //tijucas
    begin
      linha := linha + 5;
      Planilha.cells[linha,2] := 'Observações :';
      Planilha.Range['B' + intToStr(linha)].Font.Bold := 1;

      linha := linha + 2;
      Planilha.cells[linha,2] := 'A área privativa lançada nesta projeção corresponde a área privativa líquida sem a permuta de serviços e investidor.';

      linha := linha + 2;
      Planilha.cells[linha,2] := 'O custo de administração da carteira, no valor de R$ 15.000,00 ao mês, está apropriado nos Custos Diversos.';

      linha := linha + 2;
      Planilha.cells[linha,2] := 'A área permutada está distribuída conforme abaixo :';

      linha := linha + 1;
      Planilha.cells[linha,2] := 'CARMELA (Investidor)';
      Planilha.cells[linha,4] := '6820';
      Planilha.cells[linha,5] := 'm2';

      linha := linha + 1;
      Planilha.cells[linha,2] := 'JAVALI (Serviços)';
      Planilha.cells[linha,4] := '859.06';
      Planilha.cells[linha,5] := 'm2';

      linha := linha + 1;
      Planilha.cells[linha,2] := 'TOPOSOLO (Serviços)';
      Planilha.cells[linha,4] := '4507.52';
      Planilha.cells[linha,5] := 'm2';

      linha := linha + 1;
      Planilha.cells[linha,2] := 'Área Permutada Total';
      Planilha.Range['B' + intToStr(linha) + ':D' + intToStr(linha)].Borders[8].LineStyle := 1;
      Planilha.Range['D' + intToStr(linha)].formula := '=SUM(D' + intToStr(linha - 3) + ':D' + intToStr(linha -1) + ')';
      Planilha.Range['D' + intToStr(linha - 3) + ':D' + intToStr(linha)].HorizontalAlignment := 4;
      Planilha.Range['D' + intToStr(linha - 3) + ':D' + intToStr(linha)].NumberFormat := '#.##0,00  ';
      Planilha.cells[linha,5] := 'm2';

      linha := linha + 3;
      Planilha.cells[linha,2] := 'Área Privativa Lançada';
      Planilha.cells[linha,4] := '304979.23';
      Planilha.cells[linha,5] := 'm2';

      linha := linha + 1;
      Planilha.cells[linha,2] := 'Área Privativa Permutada';
      Planilha.cells[linha,4] := '12186.58';
      Planilha.cells[linha,5] := 'm2';

      linha := linha + 1;
      Planilha.cells[linha,2] := 'Área Privativa Total';
      Planilha.cells[linha,4] := '317165.81';
      Planilha.cells[linha,5] := 'm2';

      Planilha.Range['D' + intToStr(linha - 2) + ':D' + intToStr(linha)].HorizontalAlignment := 4;
      Planilha.Range['D' + intToStr(linha - 2) + ':D' + intToStr(linha)].NumberFormat := '#.##0,00  ';




    end;

  if idEstudo = 49 then    //tijucas II
    begin
      linha := linha + 5;
      Planilha.cells[linha,2] := 'Observações :';
      Planilha.Range['B' + intToStr(linha)].Font.Bold := 1;

      linha := linha + 2;
      Planilha.cells[linha,2] := 'A área privativa lançada nesta projeção corresponde a área privativa líquida sem a permuta de serviços e investidor.';

      linha := linha + 2;
      Planilha.cells[linha,2] := 'O custo de administração da carteira, no valor de R$ 15.000,00 ao mês, está apropriado nos Custos Diversos.';

      linha := linha + 2;
      Planilha.cells[linha,2] := 'A área permutada está distribuída conforme abaixo :';

      linha := linha + 1;
      Planilha.cells[linha,2] := 'Investidor';
      Planilha.cells[linha,4] := '6820';
      Planilha.cells[linha,5] := 'm2';

      linha := linha + 1;
      Planilha.cells[linha,2] := 'TOPOSOLO (Serviços)';
      Planilha.cells[linha,4] := '4507.52';
      Planilha.cells[linha,5] := 'm2';

      linha := linha + 1;
      Planilha.cells[linha,2] := 'Área Permutada Total';
      Planilha.Range['B' + intToStr(linha) + ':D' + intToStr(linha)].Borders[8].LineStyle := 1;
      Planilha.Range['D' + intToStr(linha)].formula := '=SUM(D' + intToStr(linha - 2) + ':D' + intToStr(linha -1) + ')';
      Planilha.Range['D' + intToStr(linha - 2) + ':D' + intToStr(linha)].HorizontalAlignment := 4;
      Planilha.Range['D' + intToStr(linha - 2) + ':D' + intToStr(linha)].NumberFormat := '#.##0,00  ';
      Planilha.cells[linha,5] := 'm2';

      linha := linha + 3;
      Planilha.cells[linha,2] := 'Área Privativa Lançada';
      Planilha.cells[linha,4] := '305838.29';
      Planilha.cells[linha,5] := 'm2';

      linha := linha + 1;
      Planilha.cells[linha,2] := 'Área Privativa Permutada';
      Planilha.cells[linha,4] := '11327.52';
      Planilha.cells[linha,5] := 'm2';

      linha := linha + 1;
      Planilha.cells[linha,2] := 'Área Privativa Total';
      Planilha.Range['B' + intToStr(linha) + ':D' + intToStr(linha)].Borders[8].LineStyle := 1;
      Planilha.cells[linha,4] := '317165.81';
      Planilha.cells[linha,5] := 'm2';

      Planilha.Range['D' + intToStr(linha - 5) + ':D' + intToStr(linha)].HorizontalAlignment := 4;
      Planilha.Range['D' + intToStr(linha - 2) + ':D' + intToStr(linha)].NumberFormat := '#.##0,00  ';




    end;

  if ((idEstudo = 32) or (idEstudo = 38) or (idEstudo = 39) or (idEstudo = 40)) then     //atiradores
    begin
      linha := linha + 5;
      Planilha.cells[linha,2] := 'Observações :';
      Planilha.Range['B' + intToStr(linha)].Font.Bold := 1;

      linha := linha + 2;
      Planilha.cells[linha,2] := 'O valor do Estudo de Impacto de Vizinhança (EIV) está apropriado nos custos de Projetos.';

    end;

  if ((idEstudo = 42) or (idEstudo = 43) or (idEstudo = 44) or (idEstudo = 45)) then     //atiradores II
    begin
      linha := linha + 5;
      Planilha.cells[linha,2] := 'Observações :';
      Planilha.Range['B' + intToStr(linha)].Font.Bold := 1;

      linha := linha + 2;
      Planilha.cells[linha,2] := 'O valor do Estudo de Impacto de Vizinhança (EIV) está apropriado nos custos de Projetos (R$ 800.000,00).';

    end;

  if idEstudo = 33 then     //bliss
    begin
      linha := linha + 5;
      Planilha.cells[linha,2] := 'Observações :';
      Planilha.Range['B' + intToStr(linha)].Font.Bold := 1;

      linha := linha + 2;
      Planilha.cells[linha,2] := 'O custo total de construção é de R$ 29.009.459,00, onde R$ 11.053.549,00 já foram realizados, ficando um saldo de R$ 17.858.729,98.';

      linha := linha + 2;
      Planilha.cells[linha,2] := 'A área privativa lançada nesta projeção corresponde a área privativa líquida sem a permuta.';

      linha := linha + 2;
      Planilha.cells[linha,2] := 'Nas Despesas Diversas também está apropriado o valor de R$ 5.635.906,00, referente ao pagamento ao investidor.';

      linha := linha + 2;
      Planilha.cells[linha,2] := 'A área de construção (equivalente) é igual a 11.450,46 m2 com custo do m2 de R$ 2.533,55.';


    end;

   if idEstudo = 46 then     //bliss II
    begin
      linha := linha + 5;
      Planilha.cells[linha,2] := 'Observações :';
      Planilha.Range['B' + intToStr(linha)].Font.Bold := 1;

      linha := linha + 2;
      Planilha.cells[linha,2] := 'A área privativa lançada nesta projeção corresponde a área privativa líquida sem a permuta.';

      linha := linha + 2;
      Planilha.cells[linha,2] := 'Nas Despesas Diversas também está apropriado o valor de R$ 6.444.077,00, referente ao pagamento ao investidor.';

      linha := linha + 2;
      Planilha.cells[linha,2] := 'Esta obra está com 41,85% executada, com orçamento total de R$ 33.064.718,63 e um saldo a realizar de R$ 19.227.133,00.';


    end;

  if idEstudo = 34 then     //biguaçu
    begin
      linha := linha + 5;
      Planilha.cells[linha,2] := 'Observações :';
      Planilha.Range['B' + intToStr(linha)].Font.Bold := 1;

      linha := linha + 2;
      Planilha.cells[linha,2] := 'O custo de administração da carteira, no valor de R$ 15.000,00 ao mês, está apropriado nos Custos Diversos.';

      linha := linha + 2;
      Planilha.cells[linha,2] := 'O valor do Estudo de Impacto de Vizinhança (EIV) está apropriado nos custos de Projetos.';

    end;

  if idEstudo = 47 then     //biguaçu II
    begin
      linha := linha + 5;
      Planilha.cells[linha,2] := 'Observações :';
      Planilha.Range['B' + intToStr(linha)].Font.Bold := 1;

      linha := linha + 2;
      Planilha.cells[linha,2] := 'O custo de administração da carteira, no valor de R$ 15.000,00 ao mês, está apropriado nos Custos Diversos.';

      linha := linha + 2;
      Planilha.cells[linha,2] := 'O valor do Estudo de Impacto de Vizinhança (EIV) está apropriado nos custos de Projetos (R$ 500.000,00).';

      linha := linha + 2;
      Planilha.cells[linha,2] := 'O valor da construção da Escola do Mar está apropriado nos custos de Projetos (R$ 250.000,00).';

    end;

  if idEstudo = 35 then     //angeloni
    begin
      linha := linha + 5;
      Planilha.cells[linha,2] := 'Observações :';
      Planilha.Range['B' + intToStr(linha)].Font.Bold := 1;

      linha := linha + 2;
      Planilha.cells[linha,2] := 'A área privativa lançada de 4.259,00 m2, nesta projeção, corresponde a área privativa vendável (sem a permuta).';

      linha := linha + 2;
      Planilha.cells[linha,2] := 'O valor do Estudo de Impacto de Vizinhança (EIV) está apropriado nos custos de Projetos.';

      linha := linha + 2;
      Planilha.cells[linha,2] := 'Este empreendimento compreende : ';
      linha := linha + 1;
      Planilha.cells[linha,2] := ' - 1 terreno de propriedade da COTA (São Francisco)';
      linha := linha + 1;
      Planilha.cells[linha,2] := ' - 1 terreno de propriedade do ANGELONI (permuta)';

    end;

  if idEstudo = 48 then     //angeloni II
    begin
      linha := linha + 5;
      Planilha.cells[linha,2] := 'Observações :';
      Planilha.Range['B' + intToStr(linha)].Font.Bold := 1;

      linha := linha + 2;
      Planilha.cells[linha,2] := 'A área privativa lançada de 4.259,00 m2, nesta projeção, corresponde a área privativa vendável.';

      linha := linha + 2;
      Planilha.cells[linha,2] := 'O valor do Estudo de Impacto de Vizinhança (EIV) está apropriado nos custos de Projetos (R$ 800.000,00).';

      linha := linha + 2;
      Planilha.cells[linha,2] := 'Este empreendimento compreende : ';
      linha := linha + 1;
      Planilha.cells[linha,2] := ' - 1 terreno de propriedade da COTA (São Francisco) com área de 557,40 m2';
      linha := linha + 1;
      Planilha.cells[linha,2] := ' - 1 terreno de propriedade do ANGELONI (permuta) com área de 1.352,95 m2';
      linha := linha + 1;
      Planilha.cells[linha,2] := ' - Custo da permuta = 3 subsolos de garagem + 5 apartamentos.';

    end;


  if (idEstudo = 36) or (idEstudo = 37) then     //tijucas
    begin
      linha := linha + 5;
      Planilha.cells[linha,2] := 'Observações :';
      Planilha.Range['B' + intToStr(linha)].Font.Bold := 1;

      linha := linha + 2;
      Planilha.cells[linha,2] := 'O custo de administração da carteira, no valor de R$ 15.000,00 ao mês, está apropriado nos Custos Diversos.';

    end;

  if (idEstudo = 50) or (idEstudo = 51) then     //tijucas II
    begin
      linha := linha + 5;
      Planilha.cells[linha,2] := 'Observações :';
      Planilha.Range['B' + intToStr(linha)].Font.Bold := 1;

      linha := linha + 2;
      Planilha.cells[linha,2] := 'O custo de administração da carteira, no valor de R$ 15.000,00 ao mês, está apropriado nos Custos Diversos.';

    end;

  if (idEstudo = 52) then     //afonso pena II
    begin
      linha := linha + 5;
      Planilha.cells[linha,2] := 'Observações :';
      Planilha.Range['B' + intToStr(linha)].Font.Bold := 1;

      linha := linha + 2;
      Planilha.cells[linha,2] := 'O valor do Estudo de Impacto de Vizinhança (EIV) está apropriado nos custos de Projetos (R$ 600.000,00).';

    end;

  {

  Planilha.Worksheets[2].Activate;
  Planilha.Range['A1'].ColumnWidth := 40;
  Planilha.Range['B1: E1'].ColumnWidth := 10;

  linha := 1;
  Planilha.cells[linha, 1] := 'Custo';
  Planilha.cells[linha, 2] := '%';
  Planilha.Range['C' + intToStr(linha) + ':D' + intToStr(linha)].Merge;
  Planilha.Range['A' + intToStr(linha) + ':E' + intToStr(linha)].Font.Bold := 1;
  Planilha.Range['A' + intToStr(linha) + ':E' + intToStr(linha)].Borders.LineStyle := 1;
  Planilha.cells[linha, 3] := 'A partir de ';
  Planilha.cells[linha, 5] := 'Qtde';
//  Planilha.cells[linha, 5] := 'Mês';

  Planilha.Range['B' + intToStr(linha) + ':AA' + intToStr(linha)].HorizontalAlignment := 3;

//  linha := linha + 1;


  qr := DM.getQuery;
  with qr do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select');
      SQL.Add('cus.descricao, dist.custo_inicio, dist.custo_qtde, dist.custo_perc');
      SQL.Add('from viab_distribuicao dist');
      SQL.Add('left join viab_custos cus');
      SQL.Add('on cus.id_custo = dist.id_custo');
      SQL.Add('where dist.id_estudo = :idEstudo');
      SQL.Add('order by dist.id_custo, dist.custo_inicio');
      ParamByName('idEstudo').AsInteger := idEstudo;
      Open;
      First;
      inicio := linha + 1;
      while not EOF do
        begin
          linha := linha + 1;
          Planilha.cells[linha, 1] :=  FieldByName('descricao').AsString;
          Planilha.cells[linha, 2] :=  FieldByName('custo_perc').AsFloat;
          Planilha.cells[linha, 3] :=  FieldByName('custo_inicio').AsInteger;
          Planilha.cells[linha, 4] := '''' + Fluxo_Fin[0,FieldByName('custo_inicio').AsInteger].mex;
          Planilha.cells[linha, 5] :=  FieldByName('custo_qtde').AsInteger;

          Planilha.Range['B' + intToStr(linha) + ':AA' + intToStr(linha)].HorizontalAlignment := 3;
          Next;
        end;

    end;

    Planilha.Range['A' + intToStr(inicio) + ':E' + intToStr(linha)].Borders[9].LineStyle := 1;

    Planilha.Worksheets[1].Activate;
    }
    end;



  DM.freeQuery(qr);


end;


procedure TViab_Estudo.Imp_FluxoExecute(Sender: TObject);
var
  CDS : TClientDataSet;
  totsem_70, 
  I : Integer;
//  vViab_Excel : TViab_Excel;
begin
  CDS := TClientDataSet.Create(nil);
  with CDS do
    begin
      FieldDefs.Clear;
      FieldDefs.Add('mes',ftInteger);
      FieldDefs.Add('mex',ftString,40,false);
      FieldDefs.Add('receitas',ftFloat);
      FieldDefs.Add('custos',ftFloat);
      FieldDefs.Add('prod_rec',ftFloat);
      FieldDefs.Add('prod_desemb',ftFloat);
      FieldDefs.Add('prod_juros',ftFloat);
      FieldDefs.Add('capgiro_juros',ftFloat);
      FieldDefs.Add('disponivel',ftFloat);
      FieldDefs.Add('capgiro_desemb',ftFloat);
      FieldDefs.Add('capgiro_aporte',ftFloat);
      FieldDefs.Add('capgiro_saldo',ftFloat);
      FieldDefs.Add('saldo_mes',ftFloat);
      CreateDataSet;
      Open;
      EmptyDataSet;
      if Length(Fluxo_Fin) > 0 then
      for I := 0 to Length(Fluxo_Fin[0]) - 1 do
        begin
          Append;
          FieldByName('mes').AsInteger := I;
          FieldByName('receitas').AsFloat := Fluxo_Fin[31,I].valor;
          FieldByName('custos').AsFloat := Fluxo_Fin[32,I].valor;
          FieldByName('prod_rec').AsFloat := Fluxo_Fin[33,I].valor;
          FieldByName('prod_desemb').AsFloat := Fluxo_Fin[34,I].valor;
          FieldByName('prod_juros').AsFloat := Fluxo_Fin[35,I].valor;
          FieldByName('capgiro_juros').AsFloat := Fluxo_Fin[36,I].valor;
          FieldByName('disponivel').AsFloat := Fluxo_Fin[37,I].valor;
          FieldByName('capgiro_desemb').AsFloat := Fluxo_Fin[38,I].valor;
          FieldByName('capgiro_aporte').AsFloat := Fluxo_Fin[39,I].valor;
          FieldByName('capgiro_saldo').AsFloat := Fluxo_Fin[40,I].valor;
          FieldByName('saldo_mes').AsFloat := Fluxo_Fin[41,I].valor;
          Post;
        end;
    end;

//  vViab_Excel := TViab_Excel.Create;
//  vViab_Excel.Fluxo(CDS);
//  fREEaNDnIL(vViab_Excel);

  GCC_RAVE.DSC.DataSet := CDS;
  with GCC_RAVE.PROJ do
    begin
      Close;
      ProjectFile := path_relat + 'Viab_Fluxo.rav';
      Open;
      SetParam('nome',empreendimento.Text);
      SetParam('planilha',planilha.Text);
      SetParam('totVP_10',FormatFloat('#,0.00',Rel_Res[11].VP));
      SetParam('totVP_70',FormatFloat('#,0.00',Rel_Res[70].VP));
      SetParam('totVP_80',FormatFloat('#,0.00',Rel_Res[80].VP));
      SetParam('totVP_90',FormatFloat('#,0.00',Rel_Res[90].VP));
      SetParam('totsem_10',FormatFloat('#,0.00',Rel_Res[11].atual));
      SetParam('totsem_70',FormatFloat('#,0.00',Rel_Res[70].atual));
      SetParam('totsem_80',FormatFloat('#,0.00',Rel_Res[80].atual));
      SetParam('totsem_90',FormatFloat('#,0.00',Rel_Res[90].atual));
      SetParam('totcom_10',FormatFloat('#,0.00',Rel_Res[11].atual + Rel_Res[11].juros));
      SetParam('totcom_70',FormatFloat('#,0.00',Rel_Res[70].juros));
      SetParam('totcom_80',FormatFloat('#,0.00',Rel_Res[80].juros));
      SetParam('totcom_90',FormatFloat('#,0.00',Rel_Res[90].juros));
      ExecuteReport('rep_Fluxo');
    end;
  CDS.Free;
end;

procedure TViab_Estudo.Imp_ParametrosExecute(Sender: TObject);
var
  CDS2, CDS3 : TClientDataSet;
  I  : Integer;
  etapa_configx, etapa_construx, curvax, custox, tipox : String;
begin
  CDS2 := TClientDataSet.Create(nil);

  with CDS2 do
    begin
      FieldDefs.Clear;
      FieldDefs.Add('etapa_constru',ftString,40,false);
      FieldDefs.Add('etapa_config',ftString,40,false);
      FieldDefs.Add('curva_desc',ftString,40,false);
      FieldDefs.Add('perc',ftFloat);
      FieldDefs.Add('mes_inicial',ftInteger);
      CreateDataSet;
      Open;
      EmptyDataSet;



          // curvax
          with qryAuxiliar do
            begin
              Close;
              SQL.Clear;
              SQL.Add('select * from VIAB_CURVAS where ID_CURVA = :ID_CURVA');
              ParamByName('ID_CURVA').AsInteger := Viab_Constru.qryCadastro.FieldByName('ID_CURVA').AsInteger;
              Open;
              curvax := FieldByName('DESCRICAO').AsString;
            end;

        with CDS2 do
          begin
            Append;
            FieldByName('etapa_constru').AsString := etapa_construx;
            FieldByName('etapa_config').AsString := etapa_configx;
            FieldByName('curva_desc').AsString := curvax;
            FieldByName('perc').AsFloat := Viab_Constru.qryCadastro.FieldByName('CONSTRU_PERC').AsFloat;
            FieldByName('mes_inicial').AsInteger := Viab_Constru.qryCadastro.FieldByName('CONSTRU_INICIO').AsInteger;
            Post;
          end;

  CDS3 := TClientDataSet.Create(nil);

  with CDS3 do
    begin
      FieldDefs.Clear;
      FieldDefs.Add('custo_desc',ftString,40,false);
      FieldDefs.Add('perc',ftFloat);
      FieldDefs.Add('qtde_meses',ftInteger);
      FieldDefs.Add('mes_inicial',ftInteger);
      CreateDataSet;
      Open;
      EmptyDataSet;

      with Viab_Distribuicao.qryCadastro do
        begin
          // etapa_construx
          First;
          while not EOF do
            begin
              with qryAuxiliar do
                begin
                  Close;
                  SQL.Clear;
                  SQL.Add('select * from VIAB_CUSTOS where ID_CUSTO = :ID_CUSTO');
                  ParamByName('ID_CUSTO').AsInteger := Viab_Custos.qryCadastro.FieldByName('ID_CUSTO').AsInteger;
                  Open;
                  custox := FieldByName('DESCRICAO').AsString;
                end;

              with CDS3 do
                begin
                  Append;
                  FieldByName('custo_desc').AsString := custox;
                  FieldByName('perc').AsFloat := Viab_Distribuicao.qryCadastro.FieldByName('CUSTO_PERC').AsFloat;
                  FieldByName('qtde_meses').AsInteger := Viab_Distribuicao.qryCadastro.FieldByName('CUSTO_QTDE').AsInteger;
                  FieldByName('mes_inicial').AsInteger := Viab_Distribuicao.qryCadastro.FieldByName('CUSTO_INICIO').AsInteger;
                  Post;
                end;
            Next;
            end;
        end;
    end;

    end;
  GCC_RAVE.DSC.DataSet := qryCadastro;
  GCC_RAVE.DSC2.DataSet := CDS2;
  GCC_RAVE.DSC3.DataSet := CDS3;
  with GCC_RAVE.PROJ do
    begin
      Close;
      ProjectFile := path_relat + 'Viab_Param_Custos.rav';
      Open;
      SetParam('nome',empreendimento.text);
      SetParam('planilha',planilha.text);
      if VB_Tipo_Preco_Venda = 1 then SetParam('tipo','Área Real')
      else SetParam('tipo','Área Privativa');
      ExecuteReport('rep_QuadroCustos');
    end;
  CDS2.Free;
  CDS3.Free;

end;

procedure TViab_Estudo.Imp_ResumoExecute(Sender: TObject);
var
titulo01,xx,Fpermu01,Fpermu02,Fpermu11,Fpermu12,Fpermu21,Fpermu22 : String;
area01, preco01, ycustom2, precoVenda,Total_s_Juros, construcaoTotal : real;
CustoRaso, Terr_Area, Terr_Valor, Terr_precom2 : Real;

totVP_10, totVP_70, totVP_80, totVP_90,
totsem_10,totsem_70, totsem_80, totsem_90,
totcom_10, totcom_70, totcom_80, totcom_90 : Real;

I, J : Integer;
CDS : TClientDataSet;
Terreno_Area : Real;
//totnao : String;
begin
  {with qryAuxiliar do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select * from VIAB_LANDBANK where ID_TERRENO = ' + #39 +
              Viab_Empreend.qryCadastro.FieldByName('ID_TERRENO').AsString + #39);
      Open;
    end;
  Terreno_Area := qryAuxiliar.FieldByName('AREA').AsFloat;}

  CDS := TClientDataSet.Create(nil);

  with CDS do
    begin
      FieldDefs.Clear;
      FieldDefs.Add('no_emp',ftString,40,false);
      FieldDefs.Add('descricao',ftString,40,false);
      FieldDefs.Add('planilha',ftString,40,false);
      CreateDataSet;
      Open;
      EmptyDataSet;
      Append;

      FieldByName('no_emp').AsString :=
      Viab_Empreend.qryCadastro.FieldByName('NOME').AsString;

      FieldByName('descricao').AsString :=
      Viab_Empreend.qryCadastro.FieldByName('DESCRICAO').AsString;

      FieldByName('planilha').AsString :=
      qryCadastro.FieldByName('DESCRICAO').AsString;

      Post;
    end;

  //====================================================

  GCC_RAVE.DSC.DataSet := CDS;
  with GCC_RAVE.PROJ do
    begin
      Close;
      ProjectFile := path_relat + 'Viab_Resumo.rav';
      Open;

      SetParam('basex',Mex(VB_Dt_Base,0,1));
      SetParam('prelancx',Mex(VB_Dt_Base,VB_Pre_Lancamento,1));
      SetParam('lancax',Mex(VB_Dt_Base,VB_Lancamento,1));

      // linha 01
      yCustom2 := VB_Custo_M2_Valor;
      //custom2 =preco do m2 médio das unidades

      titulo01 := 'Área Real';
      //area01 := yEficreal;
      case VB_Tipo_Preco_Venda of
          1: begin
            titulo01 := 'Área Real Média (unid.)';
            area01 := Areal_Media_unid;
            preco01 := Areal_Media_unid;
            end;
          2: begin
            titulo01 := 'Área Priv. Média (unid.)';
            area01 := Apriv_Media_unid;
            preco01 := Apriv_Media_unid;
            end;
      end;
      SetParam('titulo01',titulo01);
      SetParam('area01',FormatFloat('#,0.0000',area01));
      SetParam('precom2',FormatFloat('#,0.0000',Preco_Medio_m2));
      //precoVenda := Round(area01 * ym2PrecoMedio *100)/100;
      SetParam('precovenda',FormatFloat('#,0.0000',Preco_Medio_Unid));
      SetParam('undAvenda',FloatToStr(und_Avenda));
      SetParam('garAvenda',FloatToStr(gar_Avenda));
      //Total_s_Juros := precoVenda * (yundTotal + ygarTotal);
      SetParam('Total_s_Juros',FormatFloat('#,0.00',Rec_Liq));

      // linha 02
      SetParam('undEficiencia',FormatFloat('#,0.00',Eficiencia));

      SetParam('areaRealTotal',FormatFloat('#,0.00',Area_Real_Final));
      SetParam('areaPrivTotal',FormatFloat('#,0.00',Area_Priv_Final));
      SetParam('areaTotalEquiv',FormatFloat('#,0.00',Area_Total_Equivalente));

      SetParam('Realm2',FormatFloat('#,0.00',Custo_M2_Real));
      SetParam('Privm2',FormatFloat('#,0.00',Custo_M2_Priv));
      SetParam('Equivm2',FormatFloat('#,0.00',Custo_M2_Equiv));

      SetParam('txAdm',FormatFloat('#,0.00',VB_Perc_tx_Adm));
      SetParam('txAssist',FormatFloat('#,0.00',VB_Perc_Assistencia));
      construcaoTotal :=  Custo_Construcao + Custo_Tx_Adm + Custo_Tx_Assist;
      SetParam('construcaoTotal',FormatFloat('#,0.00',construcaoTotal));
      {
      // linha 03
      if Forma_Permuta.ItemIndex = 0 then
        begin
          Fpermu01 := '';
          Fpermu02 := '';
          Fpermu11 := 'Unidades no Local';
          Fpermu12 := undRecPermu_Perc.Caption + ' %';
          Fpermu21 := '';
          Fpermu22 := '';
        end
      else
        begin
          Fpermu01 := '% Sobre a Receita';
          Fpermu02 := FormatFloat('#,0.00',STF(Forma_Permuta_Receita.Text));
          Fpermu11 := 'Sobre % da Comissão';
          Fpermu12 := FormatFloat('#,0.00',STF(Forma_Permuta_Comissao.Text));
          Fpermu21 := 'Sobre % do Marketing';
          Fpermu22 := FormatFloat('#,0.00',STF(Forma_Permuta_Marketing.Text));
        end;
        }
      SetParam('Fpermu01',Fpermu01);
      SetParam('Fpermu02',Fpermu02);
      SetParam('Fpermu11',Fpermu11);
      SetParam('Fpermu12',Fpermu12);
      SetParam('Fpermu21',Fpermu21);
      SetParam('Fpermu22',Fpermu22);

      SetParam('undTotal',undTotal.Caption);
      SetParam('undPermu',undPermu.Caption);
      SetParam('undImob',undImob.Caption);
      SetParam('undAvenda',undAvenda.Caption);

      SetParam('garTotal',garTotal.Caption);
      SetParam('garPermu',garPermu.Caption);
      SetParam('garImob',garImob.Caption);
      SetParam('garAvenda',garAvenda.Caption);

      SetParam('undArealTotal',undArealTotal.Caption);
      SetParam('undArealPermu',undArealPermu.Caption);
      SetParam('undArealImob',undArealImob.Caption);
      SetParam('undArealAvenda',undArealAvenda.Caption);

      SetParam('undAprivTotal',undAprivTotal.Caption);
      SetParam('undAprivPermu',undAprivPermu.Caption);
      SetParam('undAprivImob',undAprivImob.Caption);
      SetParam('undAprivAvenda',undAprivAvenda.Caption);

      SetParam('undRecTotal',undRecTotal.Caption);
      SetParam('undRecPermu',undRecPermu.Caption);
      SetParam('undRecImob',undRecImob.Caption);
      SetParam('undRecLiq',undRecLiq.Caption);

      SetParam('undRecTotal_Perc',undRecTotal_Perc.Caption);
      SetParam('undRecPermu_Perc',undRecPermu_Perc.Caption);
      SetParam('undRecImob_Perc',undRecImob_Perc.Caption);
      SetParam('undRecLiq_Perc',undRecLiq_Perc.Caption);

      CustoRaso := 0;
      if ((und_Total + gar_Total)>0) then
        CustoRaso :=Round(Custo_Construcao / (und_Total + gar_Total) * 100)/100 ;
      SetParam('CustoRaso',FormatFloat('#,0.00',CustoRaso));

      Terr_PrecoM2 := 0;
      if VB_Terreno_Area > 0 then  Terr_PrecoM2 := Round(Terreno_Desemb / VB_Terreno_Area * 100)/100;

      //Custo Raso = CU_construção / undTotal

      SetParam('Terr_Area',FormatFloat('#,0.00',VB_Terreno_Area) + ' m2');
      SetParam('Terr_Valor','R$   ' + FormatFloat('#,0.00',Terreno_Desemb));
      SetParam('Terr_PrecoM2','R$   ' + FormatFloat('#,0.00',Terr_PrecoM2));

      Resumo;

      totVP_10 := Rel_Res[11].VP;
      totVP_70 := Rel_Res[70].VP;
      totVP_80 := Rel_Res[80].VP;
      totVP_90 := Rel_Res[90].VP;

      totsem_10 := Rel_Res[11].atual;
      totsem_70 := Rel_Res[70].atual;
      totsem_80 := Rel_Res[80].atual;
      totsem_90 := Rel_Res[90].atual;

      totcom_10 := Rel_Res[11].atual + Rel_Res[11].juros;
      totcom_70 := Rel_Res[70].juros;
      totcom_80 := Rel_Res[80].juros;
      totcom_90 := Rel_Res[90].juros;

      if Tipo_Resumo = 1 then
        begin
          Rel_Res[11].vp := Round(Rel_Res[11].vp * VB_Investidor_Partic) / 100;

          Rel_Res[21].vp := Round(Rel_Res[21].vp * VB_Investidor_Partic) / 100;
          Rel_Res[22].vp := Round(Rel_Res[22].vp * VB_Investidor_Partic) / 100;
          Rel_Res[23].vp := Round(Rel_Res[23].vp * VB_Investidor_Partic) / 100;
          Rel_Res[24].vp := Round(Rel_Res[24].vp * VB_Investidor_Partic) / 100;

          Rel_Res[31].vp := Round(Rel_Res[31].vp * VB_Investidor_Partic) / 100;
          Rel_Res[32].vp := Round(Rel_Res[32].vp * VB_Investidor_Partic) / 100;
          Rel_Res[33].vp := Round(Rel_Res[33].vp * VB_Investidor_Partic) / 100;

          Rel_Res[41].vp := Round(Rel_Res[41].vp * VB_Investidor_Partic) / 100;
          Rel_Res[42].vp := Round(Rel_Res[42].vp * VB_Investidor_Partic) / 100;
          Rel_Res[43].vp := Round(Rel_Res[43].vp * VB_Investidor_Partic) / 100;
          Rel_Res[44].vp := Round(Rel_Res[44].vp * VB_Investidor_Partic) / 100;

          Rel_Res[51].vp := Round(Rel_Res[51].vp * VB_Investidor_Partic) / 100;
          //Rel_Res[52].vp := Round(Rel_Res[52].vp * VB_Investidor_Partic) / 100;
          //Rel_Res[53].vp := Round(Rel_Res[53].vp * VB_Investidor_Partic) / 100;

          Rel_Res[61].vp := Round(Rel_Res[61].vp * VB_Investidor_Partic) / 100;
          Rel_Res[62].vp := Round(Rel_Res[62].vp * VB_Investidor_Partic) / 100;
          Rel_Res[63].vp := Round(Rel_Res[63].vp * VB_Investidor_Partic) / 100;
          Rel_Res[64].vp := Round(Rel_Res[64].vp * VB_Investidor_Partic) / 100;
          //---
          Rel_Res[11].atual := Round(Rel_Res[11].atual * VB_Investidor_Partic) / 100;

          Rel_Res[21].atual := Round(Rel_Res[21].atual * VB_Investidor_Partic) / 100;
          Rel_Res[22].atual := Round(Rel_Res[22].atual * VB_Investidor_Partic) / 100;
          Rel_Res[23].atual := Round(Rel_Res[23].atual * VB_Investidor_Partic) / 100;
          Rel_Res[24].atual := Round(Rel_Res[24].atual * VB_Investidor_Partic) / 100;

          Rel_Res[31].atual := Round(Rel_Res[31].atual * VB_Investidor_Partic) / 100;
          Rel_Res[32].atual := Round(Rel_Res[32].atual * VB_Investidor_Partic) / 100;
          Rel_Res[33].atual := Round(Rel_Res[33].atual * VB_Investidor_Partic) / 100;

          Rel_Res[41].atual := Round(Rel_Res[41].atual * VB_Investidor_Partic) / 100;
          Rel_Res[42].atual := Round(Rel_Res[42].atual * VB_Investidor_Partic) / 100;
          Rel_Res[43].atual := Round(Rel_Res[43].atual * VB_Investidor_Partic) / 100;
          Rel_Res[44].atual := Round(Rel_Res[44].atual * VB_Investidor_Partic) / 100;

          Rel_Res[51].atual := Round(Rel_Res[51].atual * VB_Investidor_Partic) / 100;
          //Rel_Res[52].atual := Round(Rel_Res[52].atual * VB_Investidor_Partic) / 100;
          //Rel_Res[53].atual := Round(Rel_Res[53].atual * VB_Investidor_Partic) / 100;

          Rel_Res[61].atual := Round(Rel_Res[61].atual * VB_Investidor_Partic) / 100;
          Rel_Res[62].atual := Round(Rel_Res[62].atual * VB_Investidor_Partic) / 100;
          Rel_Res[63].atual := Round(Rel_Res[63].atual * VB_Investidor_Partic) / 100;
          Rel_Res[64].atual := Round(Rel_Res[64].atual * VB_Investidor_Partic) / 100;
          //---
          Rel_Res[11].juros := Round(Rel_Res[11].juros * VB_Investidor_Partic) / 100;
          Rel_Res[33].juros := Round(Rel_Res[33].juros * VB_Investidor_Partic) / 100;

          totVP_10 := Rel_Res[11].VP;
          totVP_70 := 0;
          for I := 21 to 59 do totVP_70 := totVP_70 + Rel_Res[I].VP;
          totVP_80 := (totVP_10 - totVP_70);
          if totVP_10 > 0 then totVP_90 := totVP_80 / totVP_10 * 100
          else totVP_90 := 0;

          totsem_10 := Rel_Res[11].atual;
          totsem_70 := 0;
          for I := 21 to 59 do totsem_70 := totsem_70 + Rel_Res[I].atual;
          totsem_70 := totsem_70 + Rel_Res[62].atual + Rel_Res[64].atual;
          totsem_80 := (totsem_10 - totsem_70);
          if totsem_10 > 0 then totsem_90 := totsem_80 / totsem_10 * 100
          else totsem_90 := 0;

          totcom_10 := (totsem_10 + Rel_Res[11].juros);
          totcom_70 := totsem_70 + Rel_Res[33].juros;
          totcom_80 := (totcom_10 - totcom_70);
          if totcom_10 > 0 then totcom_90 := totcom_80 / totcom_10 * 100
          else totcom_90 := 0;
        end;

      SetParam('label_01','Total a V.P.');
      SetParam('label_02','(R$)');
      SetParam('label_03','%');

      //VP

      SetParam('Item_totVP_10',FormatFloat('#,0.00',Rel_Res[11].VP));
      SetParam('Item_totVP_11',FormatFloat('#,0.00',Rel_Res[11].VP));

      SetParam('Item_totVP_20',FormatFloat('#,0.00',Rel_Res[21].VP +
                                                    Rel_Res[22].VP +
                                                    Rel_Res[23].VP +
                                                    Rel_Res[24].VP));
      SetParam('Item_totVP_21',FormatFloat('#,0.00',Rel_Res[21].VP));
      SetParam('Item_totVP_22',FormatFloat('#,0.00',Rel_Res[22].VP));
      SetParam('Item_totVP_23',FormatFloat('#,0.00',Rel_Res[23].VP));
      SetParam('Item_totVP_24',FormatFloat('#,0.00',Rel_Res[24].VP));

      SetParam('Item_totVP_30',FormatFloat('#,0.00',Rel_Res[31].VP +
                                                    Rel_Res[32].VP +
                                                    Rel_Res[33].VP));
      SetParam('Item_totVP_31',FormatFloat('#,0.00',Rel_Res[31].VP));
      SetParam('Item_totVP_32',FormatFloat('#,0.00',Rel_Res[32].VP));
      SetParam('Item_totVP_33',FormatFloat('#,0.00',Rel_Res[33].VP));

      SetParam('Item_totVP_40',FormatFloat('#,0.00',Rel_Res[41].VP +
                                                    Rel_Res[42].VP +
                                                    Rel_Res[43].VP +
                                                    Rel_Res[44].VP));
      SetParam('Item_totVP_41',FormatFloat('#,0.00',Rel_Res[41].VP));
      SetParam('Item_totVP_42',FormatFloat('#,0.00',Rel_Res[42].VP));
      SetParam('Item_totVP_43',FormatFloat('#,0.00',Rel_Res[43].VP));
      SetParam('Item_totVP_44',FormatFloat('#,0.00',Rel_Res[44].VP));

      SetParam('Item_totVP_50',FormatFloat('#,0.00',Rel_Res[51].VP));
      SetParam('Item_totVP_51',FormatFloat('#,0.00',Rel_Res[51].VP));
      //SetParam('Item_totVP_52',FormatFloat('#,0.00',Rel_Res[52].VP));
      //SetParam('Item_totVP_53',FormatFloat('#,0.00',Rel_Res[53].VP));

      SetParam('Item_totVP_60',FormatFloat('#,0.00',Rel_Res[61].VP +
                                                    Rel_Res[63].VP));
      SetParam('Item_totVP_61',FormatFloat('#,0.00',Rel_Res[61].VP));
      SetParam('Item_totVP_62',FormatFloat('#,0.00',Rel_Res[62].VP));
      SetParam('Item_totVP_63',FormatFloat('#,0.00',Rel_Res[63].VP));
      SetParam('Item_totVP_64',FormatFloat('#,0.00',Rel_Res[64].VP));

      SetParam('Item_totVP_65',FormatFloat('#,0.00',0));
      SetParam('Item_totVP_66',FormatFloat('#,0.00',0));

      SetParam('Item_totVP_70',FormatFloat('#,0.00',totVP_70));
      SetParam('Item_totVP_80',FormatFloat('#,0.00',totVP_80));
      SetParam('Item_totVP_90',FormatFloat('#,0.00',totVP_90));


      // sem juros Cliente

      SetParam('Item_totsem_10',FormatFloat('#,0.00',Rel_Res[11].atual));
      SetParam('Item_totsem_11',FormatFloat('#,0.00',Rel_Res[11].atual));

      SetParam('Item_totsem_20',FormatFloat('#,0.00',Rel_Res[21].atual +
                                                     Rel_Res[22].atual +
                                                     Rel_Res[23].atual +
                                                     Rel_Res[24].atual));
      SetParam('Item_totsem_21',FormatFloat('#,0.00',Rel_Res[21].atual));
      SetParam('Item_totsem_22',FormatFloat('#,0.00',Rel_Res[22].atual));
      SetParam('Item_totsem_23',FormatFloat('#,0.00',Rel_Res[23].atual));
      SetParam('Item_totsem_24',FormatFloat('#,0.00',Rel_Res[24].atual));

      SetParam('Item_totsem_30',FormatFloat('#,0.00',Rel_Res[31].atual +
                                                     Rel_Res[32].atual +
                                                     Rel_Res[33].atual));
      SetParam('Item_totsem_31',FormatFloat('#,0.00',Rel_Res[31].atual));
      SetParam('Item_totsem_32',FormatFloat('#,0.00',Rel_Res[32].atual));
      SetParam('Item_totsem_33',FormatFloat('#,0.00',Rel_Res[33].atual));

      SetParam('Item_totsem_40',FormatFloat('#,0.00',Rel_Res[41].atual +
                                                     Rel_Res[42].atual +
                                                     Rel_Res[43].atual +
                                                     Rel_Res[44].atual));
      SetParam('Item_totsem_41',FormatFloat('#,0.00',Rel_Res[41].atual));
      SetParam('Item_totsem_42',FormatFloat('#,0.00',Rel_Res[42].atual));
      SetParam('Item_totsem_43',FormatFloat('#,0.00',Rel_Res[43].atual));
      SetParam('Item_totsem_44',FormatFloat('#,0.00',Rel_Res[44].atual));

      SetParam('Item_totsem_50',FormatFloat('#,0.00',Rel_Res[51].atual));
      SetParam('Item_totsem_51',FormatFloat('#,0.00',Rel_Res[51].atual));
      //SetParam('Item_totsem_52',FormatFloat('#,0.00',Rel_Res[52].atual));
      //SetParam('Item_totsem_53',FormatFloat('#,0.00',Rel_Res[53].atual));

      SetParam('Item_totsem_60',FormatFloat('#,0.00',Rel_Res[62].atual +
                                                     Rel_Res[64].atual));
      SetParam('Item_totsem_61',FormatFloat('#,0.00',Rel_Res[61].atual));
      SetParam('Item_totsem_62',FormatFloat('#,0.00',Rel_Res[62].atual));
      SetParam('Item_totsem_63',FormatFloat('#,0.00',Rel_Res[63].atual));
      SetParam('Item_totsem_64',FormatFloat('#,0.00',Rel_Res[64].atual));

      Rel_Res[66].atual := 0;
       for J := 0 to (Length(Fluxo_Fin[31]) - 1) do
          Rel_Res[66].atual := MAX(Rel_Res[66].atual,Fluxo_Fin[39,J].valor);
//          Rel_Res[66].atual := MAX(Rel_Res[66].atual,Fluxo_Fin[21,J].valor + Fluxo_Fin[39,J].valor);

      SetParam('Item_totsem_65',FormatFloat('#,0.00',Rel_Res[61].atual + Rel_Res[63].atual));
      SetParam('Item_totsem_66',FormatFloat('#,0.00',Rel_Res[66].atual));

      SetParam('Item_totsem_70',FormatFloat('#,0.00',totsem_70));
      SetParam('Item_totsem_80',FormatFloat('#,0.00',totsem_80));
      SetParam('Item_totsem_90',FormatFloat('#,0.00',totsem_90));

      // com juros Cliente

      SetParam('Item_totcom_10',FormatFloat('#,0.00',Rel_Res[11].atual + Rel_Res[11].juros));
      SetParam('Item_totcom_11',FormatFloat('#,0.00',Rel_Res[11].atual + Rel_Res[11].juros));

      SetParam('Item_totcom_30',FormatFloat('#,0.00',Rel_Res[31].atual +
                                                     Rel_Res[32].atual +
                                                     Rel_Res[33].atual +
                                                     Rel_Res[33].juros));

      SetParam('Item_totcom_33',FormatFloat('#,0.00',Rel_Res[33].atual + Rel_Res[33].juros));

      SetParam('Item_totcom_70',FormatFloat('#,0.00',totcom_70));
      SetParam('Item_totcom_80',FormatFloat('#,0.00',totcom_80));
      SetParam('Item_totcom_90',FormatFloat('#,0.00',totcom_90));

      //

      if Tipo_Resumo = 0 then
        begin
          if VB_Perc_Tx_Adm_ck = 1 then SetParam('item_totnao_22','*');
          if VB_Perc_Tx_Adm_ck = 1 then SetParam('item_totnao_23','*');
          if VB_Perc_Assistencia_ck = 1 then SetParam('item_totnao_24','*');

          if VB_Perc_Marketing_ck = 1 then SetParam('item_totnao_31','*');
          if VB_Perc_Corretagem_ck = 1 then SetParam('item_totnao_32','*');
          if VB_Perc_Impostos_ck = 1 then SetParam('item_totnao_33','*');

          if VB_Perc_ITBI_ck = 1 then SetParam('item_totnao_41','*');
          if VB_CU_Terreno_Desemb_ck = 1 then SetParam('item_totnao_42','*');
          if VB_CU_Terreno_Cor_ck = 1 then SetParam('item_totnao_43','*');
          if VB_CU_Indices_ck = 1 then SetParam('item_totnao_44','*');

          if VB_Perc_Despesas_ck = 1 then SetParam('item_totnao_51','*');
          ExecuteReport('rep_Resumo');
        end
      else
        ExecuteReport('rep_Resumo_Invest');

{//Para PDF direto

with DM01.RvSys_Resumo do
  begin
    DefaultDest := rdFile;
    DoNativeOutput := false;
    RenderObject := DM01.RvRenderPDF1;
    OutputFileName := 'c:\a_a\aaaaa.pdf';
    SystemSetups := SystemSetups - [ssAllowSetup];
    Execute;      }
  end;


end;

procedure TViab_Estudo.Imp_Resumo_UrbanismoExecute(Sender: TObject);
var
titulo01,xx,Fpermu01,Fpermu02,Fpermu11,Fpermu12,Fpermu21,Fpermu22 : String;
area01, preco01, ycustom2, precoVenda,Total_s_Juros, construcaoTotal : real;
CustoRaso, Terr_Area, Terr_Valor, Terr_precom2 : Real;

totVP_10, totVP_70, totVP_80, totVP_90,
totsem_10,totsem_70, totsem_80, totsem_90,
totcom_10, totcom_70, totcom_80, totcom_90 : Real;

I, J : Integer;
CDS : TClientDataSet;
Terreno_Area : Real;
//totnao : String;
begin
  {with qryAuxiliar do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select * from VIAB_LANDBANK where ID_TERRENO = ' + #39 +
              Viab_Empreend.qryCadastro.FieldByName('ID_TERRENO').AsString + #39);
      Open;
    end;
  Terreno_Area := qryAuxiliar.FieldByName('AREA').AsFloat;}

  CDS := TClientDataSet.Create(nil);

  with CDS do
    begin
      FieldDefs.Clear;
      FieldDefs.Add('no_emp',ftString,40,false);
      FieldDefs.Add('descricao',ftString,40,false);
      FieldDefs.Add('planilha',ftString,40,false);
      CreateDataSet;
      Open;
      EmptyDataSet;
      Append;

      FieldByName('no_emp').AsString := 'EMREENDIMENTO EXEMPLO';
      //Viab_Empreend.qryCadastro.FieldByName('NOME').AsString;

      FieldByName('descricao').AsString := 'Loteamento com 100 lotes de 360 m2';
      //Viab_Empreend.qryCadastro.FieldByName('DESCRICAO').AsString;

      FieldByName('planilha').AsString := 'ESTUDO EXEMPLO';
      //qryCadastro.FieldByName('DESCRICAO').AsString;

      Post;
    end;

  //====================================================

  GCC_RAVE.DSC.DataSet := CDS;
  with GCC_RAVE.PROJ do
    begin
      Close;
      ProjectFile := path_relat + 'Viab_Resumo_Urbanismo.rav';
      Open;

      SetParam('basex',Mex(VB_Dt_Base,0,1));
      SetParam('prelancx',Mex(VB_Dt_Base,VB_Pre_Lancamento,1));
      SetParam('lancax',Mex(VB_Dt_Base,VB_Lancamento,1));

      // linha 01
      yCustom2 := VB_Custo_M2_Valor;
      //custom2 =preco do m2 médio das unidades

      titulo01 := 'Área Real';
      //area01 := yEficreal;
      case VB_Tipo_Preco_Venda of
          1: begin
            titulo01 := 'Área Real Média (unid.)';
            area01 := Areal_Media_unid;
            preco01 := Areal_Media_unid;
            end;
          2: begin
            titulo01 := 'Área Liq. Lote (unid.)';
            area01 := Apriv_Media_unid;
            preco01 := Apriv_Media_unid;
            end;
      end;
      SetParam('titulo01',titulo01);
      SetParam('area01',FormatFloat('#,0.0000',area01));
      SetParam('precom2',FormatFloat('#,0.0000',Preco_Medio_m2));
      //precoVenda := Round(area01 * ym2PrecoMedio *100)/100;
      SetParam('precovenda',FormatFloat('#,0.0000',Preco_Medio_Unid));
      SetParam('undAvenda',FloatToStr(und_Avenda));
      SetParam('garAvenda',FloatToStr(gar_Avenda));
      //Total_s_Juros := precoVenda * (yundTotal + ygarTotal);
      SetParam('Total_s_Juros',FormatFloat('#,0.00',Rec_Liq));

      // linha 02
      SetParam('undEficiencia',FormatFloat('#,0.00',Eficiencia));

      SetParam('areaRealTotal',FormatFloat('#,0.00',Area_Real_Final));
      SetParam('areaPrivTotal',FormatFloat('#,0.00',Area_Priv_Final));
      SetParam('areaTotalEquiv',FormatFloat('#,0.00',Area_Total_Equivalente));

      SetParam('Realm2',FormatFloat('#,0.00',Custo_M2_Real));
      SetParam('Privm2',FormatFloat('#,0.00',Custo_M2_Priv));
      SetParam('Equivm2',FormatFloat('#,0.00',Custo_M2_Equiv));

      SetParam('txAdm',FormatFloat('#,0.00',VB_Perc_tx_Adm));
      SetParam('txAssist',FormatFloat('#,0.00',VB_Perc_Assistencia));
      construcaoTotal :=  Custo_Construcao + Custo_Tx_Adm + Custo_Tx_Assist;
      SetParam('construcaoTotal',FormatFloat('#,0.00',construcaoTotal));
      {
      // linha 03
      if Forma_Permuta.ItemIndex = 0 then
        begin
          Fpermu01 := '';
          Fpermu02 := '';
          Fpermu11 := 'Unidades no Local';
          Fpermu12 := undRecPermu_Perc.Caption + ' %';
          Fpermu21 := '';
          Fpermu22 := '';
        end
      else
        begin
          Fpermu01 := '% Sobre a Receita';
          Fpermu02 := FormatFloat('#,0.00',STF(Forma_Permuta_Receita.Text));
          Fpermu11 := 'Sobre % da Comissão';
          Fpermu12 := FormatFloat('#,0.00',STF(Forma_Permuta_Comissao.Text));
          Fpermu21 := 'Sobre % do Marketing';
          Fpermu22 := FormatFloat('#,0.00',STF(Forma_Permuta_Marketing.Text));
        end;
        }
      SetParam('Fpermu01',Fpermu01);
      SetParam('Fpermu02',Fpermu02);
      SetParam('Fpermu11',Fpermu11);
      SetParam('Fpermu12',Fpermu12);
      SetParam('Fpermu21',Fpermu21);
      SetParam('Fpermu22',Fpermu22);

      SetParam('undTotal',undTotal.Caption);
      SetParam('undPermu',undPermu.Caption);
      SetParam('undImob',undImob.Caption);
      SetParam('undAvenda',undAvenda.Caption);

      SetParam('garTotal',garTotal.Caption);
      SetParam('garPermu',garPermu.Caption);
      SetParam('garImob',garImob.Caption);
      SetParam('garAvenda',garAvenda.Caption);

      SetParam('undArealTotal',undArealTotal.Caption);
      SetParam('undArealPermu',undArealPermu.Caption);
      SetParam('undArealImob',undArealImob.Caption);
      SetParam('undArealAvenda',undArealAvenda.Caption);

      SetParam('undAprivTotal',undAprivTotal.Caption);
      SetParam('undAprivPermu',undAprivPermu.Caption);
      SetParam('undAprivImob',undAprivImob.Caption);
      SetParam('undAprivAvenda',undAprivAvenda.Caption);

      SetParam('undRecTotal',undRecTotal.Caption);
      SetParam('undRecPermu',undRecPermu.Caption);
      SetParam('undRecImob',undRecImob.Caption);
      SetParam('undRecLiq',undRecLiq.Caption);

      SetParam('undRecTotal_Perc',undRecTotal_Perc.Caption);
      SetParam('undRecPermu_Perc',undRecPermu_Perc.Caption);
      SetParam('undRecImob_Perc',undRecImob_Perc.Caption);
      SetParam('undRecLiq_Perc',undRecLiq_Perc.Caption);

      CustoRaso := 0;
      if ((und_Total + gar_Total)>0) then
        CustoRaso :=Round(Custo_Construcao / (und_Total + gar_Total) * 100)/100 ;
      SetParam('CustoRaso',FormatFloat('#,0.00',CustoRaso));

      Terr_PrecoM2 := 0;
      if VB_Terreno_Area > 0 then  Terr_PrecoM2 := Round(Terreno_Desemb / VB_Terreno_Area * 100)/100;

      //Custo Raso = CU_construção / undTotal

      SetParam('Terr_Area',FormatFloat('#,0.00',VB_Terreno_Area) + ' m2');
      SetParam('Terr_Valor','R$   ' + FormatFloat('#,0.00',Terreno_Desemb));
      SetParam('Terr_PrecoM2','R$   ' + FormatFloat('#,0.00',Terr_PrecoM2));

      Resumo;

      totVP_10 := Rel_Res[11].VP;
      totVP_70 := Rel_Res[70].VP;
      totVP_80 := Rel_Res[80].VP;
      totVP_90 := Rel_Res[90].VP;

      totsem_10 := Rel_Res[11].atual;
      totsem_70 := Rel_Res[70].atual;
      totsem_80 := Rel_Res[80].atual;
      totsem_90 := Rel_Res[90].atual;

      totcom_10 := Rel_Res[11].atual + Rel_Res[11].juros;
      totcom_70 := Rel_Res[70].juros;
      totcom_80 := Rel_Res[80].juros;
      totcom_90 := Rel_Res[90].juros;

      if Tipo_Resumo = 1 then
        begin
          Rel_Res[11].vp := Round(Rel_Res[11].vp * VB_Investidor_Partic) / 100;

          Rel_Res[21].vp := Round(Rel_Res[21].vp * VB_Investidor_Partic) / 100;
          Rel_Res[22].vp := Round(Rel_Res[22].vp * VB_Investidor_Partic) / 100;
          Rel_Res[23].vp := Round(Rel_Res[23].vp * VB_Investidor_Partic) / 100;
          Rel_Res[24].vp := Round(Rel_Res[24].vp * VB_Investidor_Partic) / 100;

          Rel_Res[31].vp := Round(Rel_Res[31].vp * VB_Investidor_Partic) / 100;
          Rel_Res[32].vp := Round(Rel_Res[32].vp * VB_Investidor_Partic) / 100;
          Rel_Res[33].vp := Round(Rel_Res[33].vp * VB_Investidor_Partic) / 100;

          Rel_Res[41].vp := Round(Rel_Res[41].vp * VB_Investidor_Partic) / 100;
          Rel_Res[42].vp := Round(Rel_Res[42].vp * VB_Investidor_Partic) / 100;
          Rel_Res[43].vp := Round(Rel_Res[43].vp * VB_Investidor_Partic) / 100;
          Rel_Res[44].vp := Round(Rel_Res[44].vp * VB_Investidor_Partic) / 100;

          Rel_Res[51].vp := Round(Rel_Res[51].vp * VB_Investidor_Partic) / 100;
          //Rel_Res[52].vp := Round(Rel_Res[52].vp * VB_Investidor_Partic) / 100;
          //Rel_Res[53].vp := Round(Rel_Res[53].vp * VB_Investidor_Partic) / 100;

          Rel_Res[61].vp := Round(Rel_Res[61].vp * VB_Investidor_Partic) / 100;
          Rel_Res[62].vp := Round(Rel_Res[62].vp * VB_Investidor_Partic) / 100;
          Rel_Res[63].vp := Round(Rel_Res[63].vp * VB_Investidor_Partic) / 100;
          Rel_Res[64].vp := Round(Rel_Res[64].vp * VB_Investidor_Partic) / 100;
          //---
          Rel_Res[11].atual := Round(Rel_Res[11].atual * VB_Investidor_Partic) / 100;

          Rel_Res[21].atual := Round(Rel_Res[21].atual * VB_Investidor_Partic) / 100;
          Rel_Res[22].atual := Round(Rel_Res[22].atual * VB_Investidor_Partic) / 100;
          Rel_Res[23].atual := Round(Rel_Res[23].atual * VB_Investidor_Partic) / 100;
          Rel_Res[24].atual := Round(Rel_Res[24].atual * VB_Investidor_Partic) / 100;

          Rel_Res[31].atual := Round(Rel_Res[31].atual * VB_Investidor_Partic) / 100;
          Rel_Res[32].atual := Round(Rel_Res[32].atual * VB_Investidor_Partic) / 100;
          Rel_Res[33].atual := Round(Rel_Res[33].atual * VB_Investidor_Partic) / 100;

          Rel_Res[41].atual := Round(Rel_Res[41].atual * VB_Investidor_Partic) / 100;
          Rel_Res[42].atual := Round(Rel_Res[42].atual * VB_Investidor_Partic) / 100;
          Rel_Res[43].atual := Round(Rel_Res[43].atual * VB_Investidor_Partic) / 100;
          Rel_Res[44].atual := Round(Rel_Res[44].atual * VB_Investidor_Partic) / 100;

          Rel_Res[51].atual := Round(Rel_Res[51].atual * VB_Investidor_Partic) / 100;
          //Rel_Res[52].atual := Round(Rel_Res[52].atual * VB_Investidor_Partic) / 100;
          //Rel_Res[53].atual := Round(Rel_Res[53].atual * VB_Investidor_Partic) / 100;

          Rel_Res[61].atual := Round(Rel_Res[61].atual * VB_Investidor_Partic) / 100;
          Rel_Res[62].atual := Round(Rel_Res[62].atual * VB_Investidor_Partic) / 100;
          Rel_Res[63].atual := Round(Rel_Res[63].atual * VB_Investidor_Partic) / 100;
          Rel_Res[64].atual := Round(Rel_Res[64].atual * VB_Investidor_Partic) / 100;
          //---
          Rel_Res[11].juros := Round(Rel_Res[11].juros * VB_Investidor_Partic) / 100;
          Rel_Res[33].juros := Round(Rel_Res[33].juros * VB_Investidor_Partic) / 100;

          totVP_10 := Rel_Res[11].VP;
          totVP_70 := 0;
          for I := 21 to 59 do totVP_70 := totVP_70 + Rel_Res[I].VP;
          totVP_80 := (totVP_10 - totVP_70);
          if totVP_10 > 0 then totVP_90 := totVP_80 / totVP_10 * 100
          else totVP_90 := 0;

          totsem_10 := Rel_Res[11].atual;
          totsem_70 := 0;
          for I := 21 to 59 do totsem_70 := totsem_70 + Rel_Res[I].atual;
          totsem_70 := totsem_70 + Rel_Res[62].atual + Rel_Res[64].atual;
          totsem_80 := (totsem_10 - totsem_70);
          if totsem_10 > 0 then totsem_90 := totsem_80 / totsem_10 * 100
          else totsem_90 := 0;

          totcom_10 := (totsem_10 + Rel_Res[11].juros);
          totcom_70 := totsem_70 + Rel_Res[33].juros;
          totcom_80 := (totcom_10 - totcom_70);
          if totcom_10 > 0 then totcom_90 := totcom_80 / totcom_10 * 100
          else totcom_90 := 0;
        end;

      SetParam('label_01','Total a V.P.');
      SetParam('label_02','(R$)');
      SetParam('label_03','%');

      //VP

      SetParam('Item_totVP_10',FormatFloat('#,0.00',Rel_Res[11].VP));
      SetParam('Item_totVP_11',FormatFloat('#,0.00',Rel_Res[11].VP));

      SetParam('Item_totVP_20',FormatFloat('#,0.00',Rel_Res[21].VP +
                                                    Rel_Res[22].VP +
                                                    Rel_Res[23].VP +
                                                    Rel_Res[24].VP));
      SetParam('Item_totVP_21',FormatFloat('#,0.00',Rel_Res[21].VP));
      SetParam('Item_totVP_22',FormatFloat('#,0.00',Rel_Res[22].VP));
      SetParam('Item_totVP_23',FormatFloat('#,0.00',Rel_Res[23].VP));
      SetParam('Item_totVP_24',FormatFloat('#,0.00',Rel_Res[24].VP));

      SetParam('Item_totVP_30',FormatFloat('#,0.00',Rel_Res[31].VP +
                                                    Rel_Res[32].VP +
                                                    Rel_Res[33].VP));
      SetParam('Item_totVP_31',FormatFloat('#,0.00',Rel_Res[31].VP));
      SetParam('Item_totVP_32',FormatFloat('#,0.00',Rel_Res[32].VP));
      SetParam('Item_totVP_33',FormatFloat('#,0.00',Rel_Res[33].VP));

      SetParam('Item_totVP_40',FormatFloat('#,0.00',Rel_Res[41].VP +
                                                    Rel_Res[42].VP +
                                                    Rel_Res[43].VP +
                                                    Rel_Res[44].VP));
      SetParam('Item_totVP_41',FormatFloat('#,0.00',Rel_Res[41].VP));
      SetParam('Item_totVP_42',FormatFloat('#,0.00',Rel_Res[42].VP));
      SetParam('Item_totVP_43',FormatFloat('#,0.00',Rel_Res[43].VP));
      SetParam('Item_totVP_44',FormatFloat('#,0.00',Rel_Res[44].VP));

      SetParam('Item_totVP_50',FormatFloat('#,0.00',Rel_Res[51].VP));
      SetParam('Item_totVP_51',FormatFloat('#,0.00',Rel_Res[51].VP));
      //SetParam('Item_totVP_52',FormatFloat('#,0.00',Rel_Res[52].VP));
      //SetParam('Item_totVP_53',FormatFloat('#,0.00',Rel_Res[53].VP));

      SetParam('Item_totVP_60',FormatFloat('#,0.00',Rel_Res[61].VP +
                                                    Rel_Res[63].VP));
      SetParam('Item_totVP_61',FormatFloat('#,0.00',Rel_Res[61].VP));
      SetParam('Item_totVP_62',FormatFloat('#,0.00',Rel_Res[62].VP));
      SetParam('Item_totVP_63',FormatFloat('#,0.00',Rel_Res[63].VP));
      SetParam('Item_totVP_64',FormatFloat('#,0.00',Rel_Res[64].VP));

      SetParam('Item_totVP_65',FormatFloat('#,0.00',0));
      SetParam('Item_totVP_66',FormatFloat('#,0.00',0));

      SetParam('Item_totVP_70',FormatFloat('#,0.00',totVP_70));
      SetParam('Item_totVP_80',FormatFloat('#,0.00',totVP_80));
      SetParam('Item_totVP_90',FormatFloat('#,0.00',totVP_90));


      // sem juros Cliente

      SetParam('Item_totsem_10',FormatFloat('#,0.00',Rel_Res[11].atual));
      SetParam('Item_totsem_11',FormatFloat('#,0.00',Rel_Res[11].atual));

      SetParam('Item_totsem_20',FormatFloat('#,0.00',Rel_Res[21].atual +
                                                     Rel_Res[22].atual +
                                                     Rel_Res[23].atual +
                                                     Rel_Res[24].atual));
      SetParam('Item_totsem_21',FormatFloat('#,0.00',Rel_Res[21].atual));
      SetParam('Item_totsem_22',FormatFloat('#,0.00',Rel_Res[22].atual));
      SetParam('Item_totsem_23',FormatFloat('#,0.00',Rel_Res[23].atual));
      SetParam('Item_totsem_24',FormatFloat('#,0.00',Rel_Res[24].atual));

      SetParam('Item_totsem_30',FormatFloat('#,0.00',Rel_Res[31].atual +
                                                     Rel_Res[32].atual +
                                                     Rel_Res[33].atual));
      SetParam('Item_totsem_31',FormatFloat('#,0.00',Rel_Res[31].atual));
      SetParam('Item_totsem_32',FormatFloat('#,0.00',Rel_Res[32].atual));
      SetParam('Item_totsem_33',FormatFloat('#,0.00',Rel_Res[33].atual));

      SetParam('Item_totsem_40',FormatFloat('#,0.00',Rel_Res[41].atual +
                                                     Rel_Res[42].atual +
                                                     Rel_Res[43].atual +
                                                     Rel_Res[44].atual));
      SetParam('Item_totsem_41',FormatFloat('#,0.00',Rel_Res[41].atual));
      SetParam('Item_totsem_42',FormatFloat('#,0.00',Rel_Res[42].atual));
      SetParam('Item_totsem_43',FormatFloat('#,0.00',Rel_Res[43].atual));
      SetParam('Item_totsem_44',FormatFloat('#,0.00',Rel_Res[44].atual));

      SetParam('Item_totsem_50',FormatFloat('#,0.00',Rel_Res[51].atual));
      SetParam('Item_totsem_51',FormatFloat('#,0.00',Rel_Res[51].atual));
      //SetParam('Item_totsem_52',FormatFloat('#,0.00',Rel_Res[52].atual));
      //SetParam('Item_totsem_53',FormatFloat('#,0.00',Rel_Res[53].atual));

      SetParam('Item_totsem_60',FormatFloat('#,0.00',Rel_Res[62].atual +
                                                     Rel_Res[64].atual));
      SetParam('Item_totsem_61',FormatFloat('#,0.00',Rel_Res[61].atual));
      SetParam('Item_totsem_62',FormatFloat('#,0.00',Rel_Res[62].atual));
      SetParam('Item_totsem_63',FormatFloat('#,0.00',Rel_Res[63].atual));
      SetParam('Item_totsem_64',FormatFloat('#,0.00',Rel_Res[64].atual));

      Rel_Res[66].atual := 0;
       for J := 0 to (Length(Fluxo_Fin[31]) - 1) do
          Rel_Res[66].atual := MAX(Rel_Res[66].atual,Fluxo_Fin[39,J].valor);
//          Rel_Res[66].atual := MAX(Rel_Res[66].atual,Fluxo_Fin[21,J].valor + Fluxo_Fin[39,J].valor);

      SetParam('Item_totsem_65',FormatFloat('#,0.00',Rel_Res[61].atual + Rel_Res[63].atual));
      SetParam('Item_totsem_66',FormatFloat('#,0.00',Rel_Res[66].atual));

      SetParam('Item_totsem_70',FormatFloat('#,0.00',totsem_70));
      SetParam('Item_totsem_80',FormatFloat('#,0.00',totsem_80));
      SetParam('Item_totsem_90',FormatFloat('#,0.00',totsem_90));

      // com juros Cliente

      SetParam('Item_totcom_10',FormatFloat('#,0.00',Rel_Res[11].atual + Rel_Res[11].juros));
      SetParam('Item_totcom_11',FormatFloat('#,0.00',Rel_Res[11].atual + Rel_Res[11].juros));

      SetParam('Item_totcom_30',FormatFloat('#,0.00',Rel_Res[31].atual +
                                                     Rel_Res[32].atual +
                                                     Rel_Res[33].atual +
                                                     Rel_Res[33].juros));

      SetParam('Item_totcom_33',FormatFloat('#,0.00',Rel_Res[33].atual + Rel_Res[33].juros));

      SetParam('Item_totcom_70',FormatFloat('#,0.00',totcom_70));
      SetParam('Item_totcom_80',FormatFloat('#,0.00',totcom_80));
      SetParam('Item_totcom_90',FormatFloat('#,0.00',totcom_90));

      //

      if Tipo_Resumo = 0 then
        begin
          if VB_Perc_Tx_Adm_ck = 1 then SetParam('item_totnao_22','*');
          if VB_Perc_Tx_Adm_ck = 1 then SetParam('item_totnao_23','*');
          if VB_Perc_Assistencia_ck = 1 then SetParam('item_totnao_24','*');

          if VB_Perc_Marketing_ck = 1 then SetParam('item_totnao_31','*');
          if VB_Perc_Corretagem_ck = 1 then SetParam('item_totnao_32','*');
          if VB_Perc_Impostos_ck = 1 then SetParam('item_totnao_33','*');

          if VB_Perc_ITBI_ck = 1 then SetParam('item_totnao_41','*');
          if VB_CU_Terreno_Desemb_ck = 1 then SetParam('item_totnao_42','*');
          if VB_CU_Terreno_Cor_ck = 1 then SetParam('item_totnao_43','*');
          if VB_CU_Indices_ck = 1 then SetParam('item_totnao_44','*');

          if VB_Perc_Despesas_ck = 1 then SetParam('item_totnao_51','*');
          ExecuteReport('rep_Resumo');
        end
      else
        ExecuteReport('rep_Resumo_Invest');

{//Para PDF direto

with DM01.RvSys_Resumo do
  begin
    DefaultDest := rdFile;
    DoNativeOutput := false;
    RenderObject := DM01.RvRenderPDF1;
    OutputFileName := 'c:\a_a\aaaaa.pdf';
    SystemSetups := SystemSetups - [ssAllowSetup];
    Execute;      }
  end;

end;

procedure TViab_Estudo.Imp_TabelaExecute(Sender: TObject);
var
  CDS2, CDS3, CDS4 : TClientDataSet;
  I, q_total : Integer;
  etapax, agrupamentox, tipo_descx, tipox : String;
  Eatotal, E_areal, E_apriv,
  tb_total, tb_ato, tb_parc, tb_ref, tb_cha, tb_poup, tb_fin,
  E_total, E_ato, E_parc, E_ref, E_cha, E_poup, E_fin  : Real;
begin

  CDS2 := TClientDataSet.Create(nil);  //Config

  with CDS2 do
    begin
      FieldDefs.Clear;
      FieldDefs.Add('etapa_config',ftString,40,false);
      FieldDefs.Add('agrupamento',ftString,40,false);
      FieldDefs.Add('tipo_desc',ftString,40,false);
      FieldDefs.Add('total',ftInteger);
      FieldDefs.Add('permu',ftInteger);
      FieldDefs.Add('imob',ftInteger);
      FieldDefs.Add('areal',ftFloat);
      FieldDefs.Add('apriv',ftFloat);
      FieldDefs.Add('valor_m2',ftFloat);
      FieldDefs.Add('fechado',ftString,1,false);
      FieldDefs.Add('ge',ftString,1,false);
      CreateDataSet;
      Open;
      EmptyDataSet;

      with Viab_Config.qryCadastro do
        begin
          First;
          while not EOF do
            begin

              with qryAuxiliar do  // agrupamento
                begin
                  Close;
                  SQL.Clear;
                  SQL.Add('select * from VIAB_AGRUPAMENTOS where ID_AGRUPAMENTO = :ID_AGRUPAMENTO');
                  ParamByName('ID_AGRUPAMENTO').AsInteger := Viab_Config.qryCadastro.FieldByName('ID_AGRUPAMENTO').AsInteger;
                  Open;
                  agrupamentox := FieldByName('DESCRICAO').AsString;
                end;
              with qryAuxiliar do  // tipo_descx
                begin
                  Close;
                  SQL.Clear;
                  SQL.Add('select * from VIAB_TIPOS where ID_TIPO = :ID_TIPO order by DESCRICAO');
                  ParamByName('ID_TIPO').AsInteger := Viab_Config.qryCadastro.FieldByName('ID_TIPO').AsInteger;
                  Open;
                  tipo_descx := FieldByName('DESCRICAO').AsString;
                end;
              with CDS2 do
                begin
                  Append;
                  FieldByName('etapa_config').AsString := etapax;
                  FieldByName('agrupamento').AsString := agrupamentox;
                  FieldByName('tipo_desc').AsString := tipo_descx;
                  FieldByName('total').AsInteger := Viab_Config.qryCadastro.FieldByName('CONFIG_QTDE_TOTAL').AsInteger;
                  FieldByName('permu').AsInteger := Viab_Config.qryCadastro.FieldByName('CONFIG_QTDE_PERMU').AsInteger;
                  FieldByName('imob').AsInteger := Viab_Config.qryCadastro.FieldByName('CONFIG_QTDE_IMOB').AsInteger;
                  FieldByName('areal').AsFloat := Viab_Config.qryCadastro.FieldByName('CONFIG_AREA_REAL').AsFloat;
                  FieldByName('apriv').AsFloat := Viab_Config.qryCadastro.FieldByName('CONFIG_AREA_PRIV').AsFloat;
                  FieldByName('valor_m2').AsFloat := Viab_Config.qryCadastro.FieldByName('CONFIG_VALOR_M2').AsFloat;
                  FieldByName('fechado').AsString := Viab_Config.qryCadastro.FieldByName('CONFIG_FECHADO').AsString;
                  FieldByName('ge').AsString := Viab_Config.qryCadastro.FieldByName('CONFIG_GE').AsString;
                  Post;
                end;
              Next;
            end;
        end;
    end;

  //

  CDS3 := TClientDataSet.Create(nil);  //Veloc

  with CDS3 do
    begin
      FieldDefs.Clear;
      FieldDefs.Add('etapa_veloc',ftString,40,false);
      FieldDefs.Add('agrupamento',ftString,40,false);
      FieldDefs.Add('perc',ftFloat);
      FieldDefs.Add('qtde_meses',ftInteger);
      FieldDefs.Add('mes_inicial',ftInteger);
      CreateDataSet;
      Open;
      EmptyDataSet;

      with Viab_Veloc.qryCadastro do
        begin
          First;
          while not EOF do
            begin

              with qryAuxiliar do  // agrupamento
                begin
                  Close;
                  SQL.Clear;
                  SQL.Add('select * from VIAB_AGRUPAMENTOS where ID_AGRUPAMENTO = :ID_AGRUPAMENTO');
                  ParamByName('ID_AGRUPAMENTO').AsInteger := Viab_Veloc.qryCadastro.FieldByName('ID_AGRUPAMENTO').AsInteger;
                  Open;
                  agrupamentox := FieldByName('DESCRICAO').AsString;
                end;

              with CDS3 do
                begin
                  Append;
                  FieldByName('etapa_veloc').AsString := etapax;
                  FieldByName('agrupamento').AsString := agrupamentox;
                  FieldByName('perc').AsFloat := Viab_Veloc.qryCadastro.FieldByName('VELOC_PERC').AsFloat;
                  FieldByName('qtde_meses').AsInteger := Viab_Veloc.qryCadastro.FieldByName('VELOC_QTDE').AsInteger;
                  FieldByName('mes_inicial').AsInteger := Viab_Veloc.qryCadastro.FieldByName('VELOC_INICIO').AsInteger;
                  Post;
                end;
                
            Next;
            end;
        end;
    end;

  //

  CDS4 := TClientDataSet.Create(nil);

  with CDS4 do
    begin
      FieldDefs.Clear;
      FieldDefs.Add('etapa_veloc',ftString,40,false);
      FieldDefs.Add('tipo_desc',ftString,40,false);
      FieldDefs.Add('area_total',ftFloat);
      FieldDefs.Add('area_priv',ftFloat);
      FieldDefs.Add('valor_total',ftFloat);
      FieldDefs.Add('ato',ftFloat);
      FieldDefs.Add('parc',ftFloat);
      FieldDefs.Add('ref',ftFloat);
      FieldDefs.Add('cha',ftFloat);
      FieldDefs.Add('poup',ftFloat);
      FieldDefs.Add('fin',ftFloat);
      CreateDataSet;
      Open;
      EmptyDataSet;
      E_areal := 0;
      E_apriv := 0;
      E_total := 0;
      E_ato := 0;
      E_parc := 0;
      E_ref := 0;
      E_cha := 0;
      E_poup := 0;
      E_fin := 0;

      with Viab_Veloc.qryCadastro do
        begin
          First;
          while not EOF do
            begin

              // get tipos e valores
              with qryAuxiliar do
                begin
                  Close;
                  SQL.Clear;
                  SQL.Add('select * from VIAB_CONFIG where ID_AGRUPAMENTO = :ID_AGRUPAMENTO');
                  ParamByName('ID_AGRUPAMENTO').AsInteger := Viab_Veloc.qryCadastro.FieldByName('ID_AGRUPAMENTO').AsInteger;
                  Open;
                  First;
                  while not EOF do
                    begin
                      with qryAuxiliar2 do
                        begin
                          Close;
                          SQL.Clear;
                          SQL.Add('select * from VIAB_CONFIG where AGRUPAMENTO = :AGRUPAMENTO');
                          ParamByName('AGRUPAMENTO').AsInteger := qryAuxiliar.FieldByName('ID_AGRUPAMENTO').AsInteger;
                          Open;
                          // get tipox
                          with qryAuxiliar3 do
                            begin
                              Close;
                              SQL.Clear;
                              SQL.Add('select * from VIAB_TIPOS where ID_TIPO = :ID_TIPO order by DESCRICAO');
                              ParamByName('ID_TIPO').AsInteger := qryAuxiliar2.FieldByName('ID_TIPO').AsInteger;
                              Open;
                              tipo_descx := FieldByName('DESCRICAO').AsString;
                            end;

                          q_total := FieldByName('CONFIG_QTDE_TOTAL').AsInteger -
                                     FieldByName('CONFIG_QTDE_PERMU').AsInteger -
                                     FieldByName('CONFIG_QTDE_IMOB').AsInteger;

                          if FieldByName('CONFIG_FECHADO').AsInteger = 1 then
                            tb_total := FieldByName('CONFIG_VALOR_M2').AsFloat * q_total
                          else
                            if VB_Tipo_Preco_Venda = 1 then
                              begin
                              tb_total := FieldByName('CONFIG_VALOR_M2').AsFloat *
                                          FieldByName('CONFIG_AREA_REAL').AsFloat * q_total;
                              end
                            else
                              begin
                                tb_total := FieldByName('CONFIG_VALOR_M2').AsFloat *
                                            FieldByName('CONFIG_AREA_PRIV').AsFloat * q_total;
                              end;

                          tb_total := tb_total * Viab_Veloc.qryCadastro.FieldByName('VELOC_PERC').AsFloat / 100;

                          tb_ato := Round(tb_total * VB_ato_Perc) / 100;
                          if VB_ato_Qtde > 1 then  tb_ato := Round(tb_ato / VB_ato_Qtde * 100) / 100;

                          tb_parc := Round(tb_total * VB_parc_Perc) / 100;
                          if VB_parc_Qtde > 1 then  tb_parc := Round(tb_parc / VB_parc_Qtde * 100) / 100;

                          tb_ref := Round(tb_total * VB_ref_Perc) / 100;
                          if VB_ref_Qtde > 1 then  tb_ref := Round(tb_ref / VB_ref_Qtde * 100) / 100;

                          tb_cha := Round(tb_total * VB_cha_Perc) / 100;

                          tb_poup := (tb_ato * VB_ato_Qtde) + (tb_parc * VB_parc_Qtde) +
                                     (tb_ref * VB_ref_Qtde) + tb_cha;

                          tb_fin := Round(tb_total * VB_fin_Parc_Perc) / 100;

                          tb_total := tb_poup + tb_fin;

                          with CDS4 do
                            begin
                              Append;
                              FieldByName('etapa_veloc').AsString := etapax;
                              FieldByName('tipo_desc').AsString := tipo_descx;
                              FieldByName('area_total').AsFloat := qryAuxiliar2.FieldByName('CONFIG_AREA_REAL').AsFloat;
                              FieldByName('area_priv').AsFloat := qryAuxiliar2.FieldByName('CONFIG_AREA_PRIV').AsFloat;
                              FieldByName('valor_total').AsFloat := tb_total;
                              FieldByName('ato').AsFloat := tb_ato;
                              FieldByName('parc').AsFloat := tb_parc;
                              FieldByName('ref').AsFloat := tb_ref;
                              FieldByName('cha').AsFloat := tb_cha;
                              FieldByName('poup').AsFloat := tb_poup;
                              FieldByName('fin').AsFloat := tb_fin;
                              Post;
                            end;
                          E_areal := E_areal + qryAuxiliar2.FieldByName('CONFIG_AREA_REAL').AsFloat;
                          E_apriv := E_apriv + qryAuxiliar2.FieldByName('CONFIG_AREA_PRIV').AsFloat;
                          E_total := E_total + tb_Total;
                          E_ato := E_ato + tb_ato;
                          E_parc := E_parc + tb_parc;
                          E_ref := E_ref + tb_ref;
                          E_cha := E_cha + tb_cha;
                          E_poup := E_poup + tb_poup;
                          E_fin := E_fin + tb_fin;
                        end;
                    Next
                    end;
                end;
            Next;
            end;
        end;
    end;

    //

    GCC_RAVE.DSC.DataSet := qryCadastro;
    GCC_RAVE.DSC2.DataSet := CDS2;
    GCC_RAVE.DSC3.DataSet := CDS3;
    GCC_RAVE.DSC4.DataSet := CDS4;

    with GCC_RAVE.PROJ do
      begin
        Close;
        ProjectFile := path_relat + 'Viab_Tabela.rav';
        Open;
        SetParam('nome',empreendimento.text);
        SetParam('planilha',planilha.text);
        if VB_Tipo_Preco_Venda = 1 then SetParam('tipo','Área Real')
        else SetParam('tipo','Área Privativa');
        SetParam('E_areal',FormatFloat('#,0.0000',E_areal));
        SetParam('E_apriv',FormatFloat('#,0.0000',E_apriv));
        SetParam('E_total',FormatFloat('#,0.00',E_total));
        SetParam('E_ato',FormatFloat('#,0.00',E_ato));
        SetParam('E_parc',FormatFloat('#,0.00',E_parc));
        SetParam('E_ref',FormatFloat('#,0.00',E_ref));
        SetParam('E_cha',FormatFloat('#,0.00',E_cha));
        SetParam('E_poup',FormatFloat('#,0.00',E_poup));
        SetParam('E_fin',FormatFloat('#,0.00',E_fin));
        ExecuteReport('rep_Tabela');
      end;

    CDS2.Free;
    CDS3.Free;
    CDS4.Free;
end;

procedure TViab_Estudo.Imp_VendasExecute(Sender: TObject);
var
  I : Integer;
  total, valor, valor_acum, perc, perc_acum : Real;
  CDS : TClientDataSet;
begin
  CDS := TClientDataSet.Create(nil);

  with CDS do
    begin
      FieldDefs.Clear;
      FieldDefs.Add('mes',ftInteger);
      FieldDefs.Add('mex',ftString,40,false);
      FieldDefs.Add('valor',ftFloat);
      FieldDefs.Add('perc',ftFloat);
      FieldDefs.Add('valor_acum',ftFloat);
      FieldDefs.Add('perc_acum',ftFloat);
      CreateDataSet;
      Open;
      EmptyDataSet;
      total := 0;
      for I := 0 to Length(Fluxo_Fin[0]) - 1 do total := total + Fluxo_Fin[0,I].valor;

      for I := 0 to Length(Fluxo_Fin[0]) - 1 do
        begin
          append;
          FieldByName('mes').AsInteger := I;
          FieldByName('mex').AsString := Fluxo_Fin[0,I].mex;
          valor := Fluxo_Fin[0,I].valor;
          FieldByName('valor').AsFloat := valor;
          perc := 0;
          if total > 0 then perc := valor / total * 100;
          FieldByName('perc').AsFloat := perc;
          valor_acum := valor_acum + valor;
          FieldByName('valor_acum').AsFloat := valor_acum;
          perc_acum := perc_acum + perc;
          FieldByName('perc_acum').AsFloat := perc_acum;
          Post;
        end;
    end;
  GCC_RAVE.DSC.DataSet := CDS;
  with GCC_RAVE.PROJ do
    begin
      Close;
      ProjectFile := path_relat + 'Viab_Vendas.rav';
      Open;
      SetParam('nome',empreendimento.text);
      SetParam('planilha',planilha.text);
      //SetParam('E_areal',E_areal);
      ExecuteReport('rep_Vendas');
    end;
  CDS.Free;
end;

procedure TViab_Estudo.inicio_construcaoExit(Sender: TObject);
begin
  inherited;
  Planilha_Mostrar.Execute;
end;

procedure TViab_Estudo.inicio_construcaoKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  Veloc_Periodos.Execute;
end;

procedure TViab_Estudo.JvDBMaskEdit2Exit(Sender: TObject);
begin
  Dt_Base_Exit;
  Veloc_Periodos.Execute;
end;

procedure TViab_Estudo.lancamentoKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  Veloc_Periodos.Execute;
end;

procedure TViab_Estudo.mnu_CustosClick(Sender: TObject);
begin
  Imp_Custos_All.Execute;
end;

procedure TViab_Estudo.mnu_QuadrosClick(Sender: TObject);
begin
  Imp_Parametros.Execute;
end;

procedure TViab_Estudo.mnu_ResumoClick(Sender: TObject);
begin
  Tipo_Resumo := 0;
  //Imp_Resumo_Urbanismo.Execute;
  Imp_Resumo.Execute;
end;

procedure TViab_Estudo.mnu_Resumo_InvestClick(Sender: TObject);
begin
  Tipo_Resumo := 1;
  Imp_Resumo.Execute;
end;

procedure TViab_Estudo.mnu_TabelaClick(Sender: TObject);
begin
  Imp_Tabela.Execute;

end;

procedure TViab_Estudo.mnu_TiposClick(Sender: TObject);
begin
  Tabelax := 'viab_tipos';
  id_cod := 3;
  sqlx := 'select * from ' + Tabelax + ' order by DESCRICAO';

  if Viab_Tipos = nil then
    Application.CreateForm(TViab_Tipos,Viab_Tipos);
  Viab_Tipos.ShowModal;
end;

procedure TViab_Estudo.mnu_VendasClick(Sender: TObject);
begin
  Imp_vendas.Execute;

end;

procedure TViab_Estudo.Mostra_Custo_Adm_AreasExecute(Sender: TObject);
var
  Planilha : OLEvariant;
  I, J, ln, ln2, col : Integer;
  mex, letra1, letra2 : String;
  custo_adm, vl_m2 : Real;
begin
  Planilha := CreateOleObject('Excel.Application');
  Planilha.Workbooks.Add;
  Planilha.Caption := 'Custo Administrativo';
  Planilha.DisplayAlerts := False;
  Planilha.Visible := True;
  Planilha.WorkBooks[1].Sheets['Plan1'].PageSetup.Orientation := 2;

  //linha 01

  ln := 3;
  Planilha.cells[ln,1] := 'Mês';
  Planilha.cells[ln,2] := 'Custo Administrativo';
  Planilha.cells[ln,3] := 'Área Total';
  Planilha.cells[ln,4] := 'Custo do m2';
  Planilha.Range['A3','Z3'].Orientation := 90;

  //formata numeros

  ln2 := Length(vViab_Soma_Area_Admin.periodo[0].meses) + ln + 1;
  Planilha.Range['B5','BA144' + IntToStr(ln)].NumberFormat := '#.##0,00';
  col := Length(vViab_Soma_Area_Admin.periodo[0].meses) + 2;
  Planilha.Range['B4','BA144' + IntToStr(col)].ColumnWidth := 13;

  //colunas mes + custo adm + area total + vl m2

  ln := 5;
  col := 1;
  custo_adm := 300000;

  for I := 0 to Length(vViab_Soma_Area_Admin.periodo[0].meses) - 1 do
    begin
      Planilha.cells[ln + I,1] := vViab_Soma_Area_Admin.periodo[0].meses[I].mex;
      Planilha.cells[ln + I,2] := custo_adm;
      Planilha.cells[ln + I,3] := vViab_Soma_Area_Admin.periodo[0].meses[I].area;
      if vViab_Soma_Area_Admin.periodo[0].meses[I].area > 0 then
        vl_m2 := custo_adm / vViab_Soma_Area_Admin.periodo[0].meses[I].area
      else
        vl_m2 := custo_adm;

      vViab_Soma_Area_Admin.periodo[0].meses[I].vl_m2 := vl_m2;
      Planilha.cells[ln + I,4] := vl_m2;
    end;

  col := 5;
  for I := 1 to Length(vViab_Soma_Area_Admin.periodo) - 1 do
    begin
      ln := 3;
      Planilha.cells[ln,col] := vViab_Soma_Area_Admin.periodo[I].nome;
      letra1 := Copy('ABCDEFGHIJKLMNOPQRSTUVWXYZ',col,1) + inttostr(ln);
      letra2 := Copy('ABCDEFGHIJKLMNOPQRSTUVWXYZ',col + 1,1) + inttostr(ln);
      Planilha.Range[letra1,letra2].Merge;
      Planilha.Range['A1','Z4'].VerticalAlignment := 2;  // 1=Top - 2=Center - 3=Bottom
      Planilha.Range['A1','Z4'].HorizontalAlignment := 3;  // 3=Center - 4=Right
      ln := 4;
      Planilha.cells[ln,col] := 'Área';
      Planilha.cells[ln,col + 1] := 'Custo Adm';
      for J := 0 to Length(vViab_Soma_Area_Admin.periodo[I].meses) - 1 do
        begin
          Planilha.cells[ln + J + 1,col] := vViab_Soma_Area_Admin.periodo[I].meses[J].area;
          Planilha.cells[ln + J + 1,col + 1] := vViab_Soma_Area_Admin.periodo[I].meses[J].area *
                                                vViab_Soma_Area_Admin.periodo[0].meses[J].vl_m2;
        end;
      col := col + 2;
    end;





  {validade := 'A presente tabela  é  válida para o mês de ' + Hojex(1) + '.' ;

  Planilha.WorkBooks[1].Sheets['Vilas (01)'].Activate;
  Planilha.cells[2,5] := 'TABELA DE VENDAS (' + TVx.tabela_desc + ')';
  Planilha.cells[10,9] := IntToStr(TVx.parc_qtde) + ' PARCELAS';
  Planilha.cells[10,10] := IntToStr(TVx.ref_qtde) + ' REFORÇOS';
  if TVx.ref_interv = 6 then Planilha.cells[12,9] := 'SEMESTRAIS'
  else Planilha.cells[11,10] := 'ANUAIS';  }

end;

procedure TViab_Estudo.Config_MostrarExecute(Sender: TObject);
var
  xxx : string;
  qr : TZquery;
begin

  //Tabelas

  {with Viab_Config_Agrupamentos.qryCadastro do begin
    Close;
    SQL.Clear;
    SQL.Add('select * from VIAB_AGRUPAMENTOS where ID_ESTUDO = ' + #39 +
          qryCadastro.FieldByName('ID_ESTUDO').AsString + #39);
    Open;
  end;  }

  with Viab_Tipos.qryCadastro do begin
    Close;
    SQL.Clear;
    SQL.Add('select * from VIAB_TIPOS order by DESCRICAO');
    Open;
  end;

  with Viab_Config.qryCadastro do begin
    Close;
    SQL.Clear;
    SQL.Add('select * from VIAB_CONFIG where ID_ESTUDO = :ID_ESTUDO order by AGRUPAMENTO,ID_TIPO');
    ParamByName('ID_ESTUDO').AsInteger := qryCadastro.FieldByName('ID_ESTUDO').AsInteger;
    Open;
  end;

  //Display


  Calc_Config(Viab_Empreend.qryCadastro.FieldByName('ID_EMPREENDIMENTO').AsInteger);


  //primeira coluna

  undTotal.Caption := FormatFloat('#,0.00',und_Total);
  undPermu.Caption := FormatFloat('#,0.00',und_Permu);
  undImob.Caption := FormatFloat('#,0.00',und_Imob);
  undAvenda.Caption := FormatFloat('#,0.00',und_Avenda);

  garTotal.Caption := FormatFloat('#,0.00',gar_Total);
  garPermu.Caption := FormatFloat('#,0.00',gar_Permu);
  garImob.Caption := FormatFloat('#,0.00',gar_Imob);
  garAvenda.Caption := FormatFloat('#,0.00',gar_Avenda);

  //terceira coluna

  undArealTotal.Caption := FormatFloat('#,0.00',Areal_Total);
  undArealPermu.Caption := FormatFloat('#,0.00',Areal_Permu);
  undArealImob.Caption := FormatFloat('#,0.00',Areal_Imob);
  undArealAvenda.Caption := FormatFloat('#,0.00',Areal_Avenda);

  undAprivTotal.Caption := FormatFloat('#,0.00',Apriv_Total);
  undAprivPermu.Caption := FormatFloat('#,0.00',Apriv_Permu);
  undAprivImob.Caption := FormatFloat('#,0.00',Apriv_Imob);
  undAprivAvenda.Caption := FormatFloat('#,0.00',Apriv_Avenda);

  //segunda coluna

  undRecTotal.Caption := FormatFloat('#,0.00',Rec_Total);
  undRecPermu.Caption := FormatFloat('#,0.00',Rec_Permu);
  undRecImob.Caption := FormatFloat('#,0.00',Rec_Imob);
  undRecLiq.Caption := FormatFloat('#,0.00',Rec_Liq);

  undRecTotal_Perc.Caption := FormatFloat('#,0.00',RecPerc_Total);
  undRecPermu_Perc.Caption := FormatFloat('#,0.00',RecPerc_Permu);
  undRecImob_Perc.Caption := FormatFloat('#,0.00',RecPerc_Imob);
  undRecLiq_Perc.Caption := FormatFloat('#,0.00',RecPerc_Liq);

  //em baixo

  undEficiencia.Caption := FormatFloat('#,0.00',Eficiencia);
  undPrecoMedio.Caption := FormatFloat('#,0.0000',Preco_Medio_Unid);
  m2PrecoMedio.Caption := FormatFloat('#,0.0000',Preco_Medio_M2);
  ArealMedia.Caption := FormatFloat('#,0.0000',Areal_Media_Unid);
  AprivMedia.Caption := FormatFloat('#,0.0000',Apriv_Media_Unid);


  if STF(ed_Area_Real_Total.Text) > 0 then
      Area_Real_Final := STF(ed_Area_Real_Total.Text)
  else
      Area_Real_Final := Areal_Total;

  if STF(ed_Area_Priv_Total.Text) > 0 then
      Area_Priv_Final := STF(ed_Area_Priv_Total.Text)
  else
      Area_Priv_Final := Apriv_Total;
end;

procedure TViab_Estudo.Constru_MostrarExecute(Sender: TObject);
begin

  //Tabelas

  with Viab_Constru.qryCadastro do begin
    Close;
    SQL.Clear;
    SQL.Add('select * from VIAB_CONSTRU where ID_ESTUDO = :ID_ESTUDO order by CONSTRU_INICIO');
    ParamByName('ID_ESTUDO').AsInteger := qryCadastro.FieldByName('ID_ESTUDO').AsInteger;
    Open;
  end;

  //Display

  Calc_Construcao;

  ed_Area_Total_Equivalente.Text := FloatToStr(Area_Total_Equivalente);
  ed_Custo_M2.Text := FormatFloat('#,0.00',VB_Historico_Valor_Indice * VB_Historico_Valor_Cub);
  ca_Real.Caption := FormatFloat('#,0.00',Area_Real_Final);
  ca_Realm2.Caption := FormatFloat('#,0.00',Custo_M2_Real);
  ca_Priv.Caption := FormatFloat('#,0.00',Area_Priv_Final);
  ca_Privm2.Caption := FormatFloat('#,0.00',Custo_M2_Priv);
  ca_Equiv.Caption := FormatFloat('#,0.00',Area_Total_Equivalente);
  ca_Equivm2.Caption := FormatFloat('#,0.00',Custo_M2_Equiv);
  ca_construcao.Caption := FormatFloat('#,0.00',Custo_Construcao);

  ed_Terreno_Desemb.Text := FloatToStr(Terreno_Desemb);

end;

procedure TViab_Estudo.Distrib_MostrarExecute(Sender: TObject);
begin

  //Tabelas



  with Viab_Distribuicao.qryCadastro do begin
    Close;
    SQL.Clear;
    SQL.Add('select * from VIAB_DISTRIBUICAO where ID_ESTUDO = :ID_ESTUDO order by ID_CUSTO');
    ParamByName('ID_ESTUDO').AsInteger := qryCadastro.FieldByName('ID_ESTUDO').AsInteger;
    Open;
  end;

  //Viab_Distribuicao.qryCustos.Refresh;

  //Display

  Calc_Custos;

end;

procedure TViab_Estudo.DBEdit19KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  Veloc_Periodos.Execute;
end;

procedure TViab_Estudo.DBEdit20KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  Veloc_Periodos.Execute;
end;

procedure TViab_Estudo.DBEdit21Exit(Sender: TObject);
begin
  inherited;
  Planilha_Mostrar.Execute;
end;

procedure TViab_Estudo.DBEdit21KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  Veloc_Periodos.Execute;
end;

procedure TViab_Estudo.DBEdit22Exit(Sender: TObject);
begin
  inherited;
  Planilha_Mostrar.Execute;
end;

procedure TViab_Estudo.DBEdit22KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  Veloc_Periodos.Execute;
end;

procedure TViab_Estudo.dta_baseExit(Sender: TObject);
begin
  Veloc_Periodos.Execute;
end;

procedure TViab_Estudo.dta_baseKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
  var
    datax : String;
  begin
  if Key = VK_RETURN then
    begin
      if (Dt_Base.Text='') or (length(Dt_Base.Text)<6)  then
        datax :=  FormatDateTime('mmyyyy', Now);

        qryCadastro.FieldByName('DT_BASE').AsString := datax;
    end;

end;

procedure TViab_Estudo.dta_baseKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = 13 then
    Veloc_Periodos.Execute;

end;

procedure TViab_Estudo.dt_baseExit(Sender: TObject);
begin
  Dt_Base_Exit;
  Veloc_Periodos.Execute;
end;

procedure TViab_Estudo.dt_baseKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  datax : String;
begin
    if (Key = VK_RETURN) or (Key = VK_TAB) then
    begin
      Dt_Base_Exit;
    end;

end;

procedure TViab_Estudo.ed_Area_Total_Equiv_PercExit(Sender: TObject);
begin
  inherited;
  Planilha_Mostrar.Execute;
end;

procedure TViab_Estudo.ed_Terreneiro_InvestExit(Sender: TObject);
begin
  Terreneiro_Calc.Execute;
end;

procedure TViab_Estudo.ed_Terreneiro_Valor_m2Exit(Sender: TObject);
begin
  Terreneiro_Calc.Execute;
end;

procedure TViab_Estudo.Planilha_LimparExecute(Sender: TObject);
begin
  //primeira coluna

  undTotal.Caption := '';
  undPermu.Caption := '';
  undImob.Caption := '';
  undAvenda.Caption := '';

  garTotal.Caption := '';
  garPermu.Caption := '';
  garImob.Caption := '';
  garAvenda.Caption := '';

  //terceira coluna

  undArealTotal.Caption := '';
  undArealPermu.Caption := '';
  undArealImob.Caption := '';
  undArealAvenda.Caption := '';

  undAprivTotal.Caption := '';
  undAprivPermu.Caption := '';
  undAprivImob.Caption := '';
  undAprivAvenda.Caption := '';

  //segunda coluna

  undRecTotal.Caption := '';
  undRecPermu.Caption := '';
  undRecImob.Caption := '';
  undRecLiq.Caption := '';

  undRecTotal_Perc.Caption := '';
  undRecPermu_Perc.Caption := '';
  undRecImob_Perc.Caption := '';
  undRecLiq_Perc.Caption := '';

  //em baixo

  undEficiencia.Caption := '';
  undPrecoMedio.Caption := '';
  m2PrecoMedio.Caption := '';
  ArealMedia.Caption := '';
  AprivMedia.Caption := '';

  //Periodos

  basex.Caption := '';
  basey.Caption := '';
  prelancx.Caption := '';
  prelancy.Caption := '';
  lancax.Caption := '';
  lancay.Caption := '';
  iniciox.Caption := '';
  inicioy.Caption := '';
  tempox.Caption := '';
  tempoy.Caption := '';

  basex2.Caption := '';
  basey2.Caption := '';
  prelancx2.Caption := '';
  prelancy2.Caption := '';
  lancax2.Caption := '';
  lancay2.Caption := '';
  iniciox2.Caption := '';
  inicioy2.Caption := '';
  tempox2.Caption := '';
  tempoy2.Caption := '';

  //Tx percentuais

  //param_Total.Caption := '';

  tx_VP_am.Caption := '';
  tx_securitizacao_am.Caption := '';

  tx_finProducao_am.Caption := '';
  tx_CapGiro_am.Caption := '';

  // Construcao

  ed_Area_Total_Equivalente.Text := '';
  ca_Real.Caption := '';
  ca_Realm2.Caption := '';
  ca_Priv.Caption := '';
  ca_Privm2.Caption := '';
  ca_Equiv.Caption := '';
  ca_Equivm2.Caption := '';
  ca_construcao.Caption := '';
  cu_construcao.Caption := '';

  ca_receita.caption := '';
  ca_custos.caption := '';
  ca_lucro_valor.caption := '';
  ca_lucro_perc.caption := '';
  m2_total.caption := '';
  vl_FinProducao.caption := '';
  vl_CapGiro.caption := '';

  Cu_Construcao.Caption := '';
  Cu_ITBI.Caption := '';
  Cu_Despesas.Caption := '';
  Cu_Marketing.Caption := '';
  Cu_Corretagem.Caption := '';
  Cu_Impostos.Caption := '';
  //Cu_Tx_Adm.Caption := '';
  Cu_Tx_Assist.Caption := '';


  ed_Terreno_Desemb.Text := '';
  ed_Terreneiro_Perc_Perm.Text := '';
  ed_Terreneiro_Perc_Custo.Text := '';

  Viab_Config.qryCadastro.EmptyDataSet;
  Viab_Veloc.qryCadastro.EmptyDataSet;
  Viab_Constru.qryCadastro.EmptyDataSet;
  Viab_Custos.qryCadastro.EmptyDataSet;

end;

procedure TViab_Estudo.Planilha_MostrarExecute(Sender: TObject);
var
  J : Integer;
begin
  Viab_Rotinas.IdEstudo := qryCadastro.FieldByName('id_estudo').AsInteger;
  if qryCadastro.RecordCount > 0 then
    begin
      CDS_Agrupamento.CDS_Agrupa.EmptyDataSet;
      res_tipo := 1;
      get_Estudo;
      Config_Mostrar.Execute;
      ParamVendas_Mostrar.Execute;
      Veloc_Mostrar.Execute;
      Constru_Mostrar.Execute;
      Distrib_Mostrar.Execute;
      Custo_Adm_Monta.Execute;
      Estudo_Monta;

      with qryCadastro do
        begin
          Edit;
          if FieldByName('TOTAL_GARAGENS').AsInteger = 2 then
            begin
              FieldByName('TOTAL_GARAGENS').AsInteger := CDS_Agrupamento.total_vagas;
              VB_Total_garagens := CDS_Agrupamento.total_vagas;
            end;
          FieldByName('MARGEM_NEGOCIAL').AsFloat := CDS_Agrupamento.total_mn;
          VB_Margen_Negocial := CDS_Agrupamento.total_mn;
          Post;
        end;

      Resumo_Mostrar.Execute;



      vl_FinProducao.caption := FormatFloat('#,0.00',Rel_Res[62].atual);
      vl_CapGiro.caption := FormatFloat('#,0.00',Rel_Res[64].atual);

      max_invest.Caption := FormatFloat('#,0.00',Rel_Res[61].atual + Rel_Res[63].atual);

      Rel_Res[66].atual := 0;
       for J := 0 to (Length(Fluxo_Fin[31]) - 1) do
          Rel_Res[66].atual := MAX(Rel_Res[66].atual,Fluxo_Fin[39,J].valor);
//          Rel_Res[66].atual := MAX(Rel_Res[66].atual,Fluxo_Fin[21,J].valor + Fluxo_Fin[39,J].valor);

      max_aporte.Caption := FormatFloat('#,0.00',Rel_Res[66].atual);


      Cu_Construcao.Caption := FormatFloat('#,0.00',Fluxo_Res[2].atual);
      Cu_ITBI.Caption := FormatFloat('#,0.00',Fluxo_Res[9].atual);
      Cu_Despesas.Caption := FormatFloat('#,0.00',Fluxo_Res[13].atual);
      Cu_Marketing.Caption := FormatFloat('#,0.00',Fluxo_Res[6].atual);
      Cu_Corretagem.Caption := FormatFloat('#,0.00',Fluxo_Res[7].atual);
      Cu_Impostos.Caption := FormatFloat('#,0.00',Fluxo_Res[8].atual);

      if VB_Tx_Adm_Area_Constr_ck = 1 then
        ed_Tx_Adm.Text := FormatFloat('#,0.00',Fluxo_Res[4].atual)
      else
        ed_Tx_Adm.Text := '0,00';

      Cu_Tx_Adm.Caption := FormatFloat('#,0.00',Fluxo_Res[4].atual);
      Cu_Tx_Assist.Caption := FormatFloat('#,0.00',Fluxo_Res[5].atual);
      Terreneiro_Calc.Execute;
      Paineis(True);
    end
  else
    begin
      Viab_Config.qryCadastro.EmptyDataSet;
      Viab_Veloc.qryCadastro.EmptyDataSet;
      Viab_Constru.qryCadastro.EmptyDataSet;
      Viab_Distribuicao.qryCadastro.EmptyDataSet;
      ca_receita.caption := '';
      ca_custos.caption := '';
      ca_lucro_valor.caption := '';
      ca_lucro_perc.caption := '';
      m2_total.caption := '';
      estudox.Text := '0';
      Paineis(False);
      Planilha_Limpar.Execute;
    end;
  estudox.Text := IntToStr(qryCadastro.RecordCount);
end;

procedure TViab_Estudo.Planilha_Salvar_ArredondamentoExecute(
  Sender: TObject);
begin

  // Projetos / Aprovação  (3)

  Custo_Valor := STF(ed_Projetos.Text);
  id_custo := 3;
  Inclui_Custo;

  // Terreno (Desembolso Líquido)  (10)

  Custo_Valor := STF(ed_Terreno_Valor.Text) - STF(ed_Terreneiro_Invest.Text);
  id_custo := 10;
  Inclui_Custo;

  // Terreno (Corretagem)  (11)

  Custo_Valor := STF(ed_Terreno_Corret.Text);
  id_custo := 11;
  Inclui_Custo;

  // Índices Construção / Solo Criado  (12)

  Custo_Valor := STF(ed_Indice.Text);
  id_custo := 12;
  Inclui_Custo;
  qryCadastro.Edit;
  qryCadastro.FieldByName('CU_PROJETOS').AsFloat := Fluxo_Res[3].atual;
  qryCadastro.FieldByName('CU_TERRENO_DESEMB').AsFloat := Fluxo_Res[10].atual;
  qryCadastro.FieldByName('CU_TERRENO_COR').AsFloat := Fluxo_Res[11].atual;
  qryCadastro.FieldByName('CU_INDICE').AsFloat := Fluxo_Res[12].atual;
  get_Estudo;
end;

procedure TViab_Estudo.pre_lancamentoKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  Veloc_Periodos.Execute;
end;

procedure TViab_Estudo.Veloc_MostrarExecute(Sender: TObject);
begin

  //Tabelas

  with Viab_Veloc.qryCadastro do begin
    Close;
    SQL.Clear;
    SQL.Add('select * from VIAB_VELOC where ID_ESTUDO = :ID_ESTUDO order by AGRUPAMENTO');
    ParamByName('ID_ESTUDO').AsInteger := qryCadastro.FieldByName('ID_ESTUDO').AsInteger;
    Open;
  end;

  //Display

  Veloc_SomarPercentuais.Execute;
  Veloc_Periodos.Execute;
end;

procedure TViab_Estudo.Veloc_PeriodosExecute(Sender: TObject);
var
  I, mais, p_qtde : Integer;
begin

  basex.Caption := '';
  basey.Caption := '';
  prelancx.Caption := '';
  prelancy.Caption := '';
  lancax.Caption := '';
  lancay.Caption := '';
  iniciox.Caption := '';
  inicioy.Caption := '';
  tempox.Caption := '';
  tempoy.Caption := '';

  I :=  StrToInt(Trim('0' + copy(Dt_Base.Text,1,2)));
  if (I>0) AND (I<13) then
    begin
      {mesex[0] := '   ';
      mesex[1] := 'JAN';
      mesex[2] := 'FEV';
      mesex[3] := 'MAR';
      mesex[4] := 'ABR';
      mesex[5] := 'MAI';
      mesex[6] := 'JUN';
      mesex[7] := 'JUL';
      mesex[8] := 'AGO';
      mesex[9] := 'SET';
      mesex[10] := 'OUT';
      mesex[11] := 'NOV';
      mesex[12] := 'DEZ';  }

      //Data Base

      mais := 0;
      basex.Caption := Mex(Dt_Base.Text,mais,1);
      basey.Caption := IntToStr(mais);

      //Pre-Lançamento

      mais := Zero(Pre_Lancamento.Text);
      prelancx.Caption := Mex(Dt_Base.Text,mais,1);
      prelancy.Caption := IntToStr(mais);

      //Lançamento

      mais := Zero(Lancamento.Text);
      lancax.Caption := Mex(Dt_Base.Text,mais,1);
      lancay.Caption := IntToStr(mais);

      //Inicio Construcao

      mais := Zero(Inicio_Construcao.Text);
      iniciox.Caption := Mex(Dt_Base.Text,mais,1);
      inicioy.Caption := IntToStr(mais);

      //Tempo Construcao

      mais := Round(STF(Inicio_Construcao.Text) + STF(Tempo_Construcao.Text) - 1);
      tempox.Caption := Mex(Dt_Base.Text,mais,1);
      tempoy.Caption := IntToStr(mais);

      if (qryCadastro.State in [dsEdit, dsInsert]) then
        begin
          p_qtde := Zero(Inicio_Construcao.Text) -
                    Zero(Lancamento.Text) +
                    Zero(Tempo_Construcao.Text);
          //parc_qtde.Text := IntToStr(p_qtde);
          qryCadastro.FieldByName('PARC_QTDE').AsInteger := p_qtde;
        end;

    end;

  basex2.Caption := basex.Caption;
  basey2.Caption := basey.Caption;
  prelancx2.Caption := prelancx.Caption ;
  prelancy2.Caption := prelancy.Caption ;
  lancax2.Caption := lancax.Caption;
  lancay2.Caption := lancay.Caption;
  iniciox2.Caption := iniciox.Caption;
  inicioy2.Caption := inicioy.Caption;
  tempox2.Caption := tempox.Caption;
  tempoy2.Caption := tempoy.Caption;
end;

procedure TViab_Estudo.Veloc_SomarPercentuaisExecute(Sender: TObject);
begin
  {
  param_Total.Caption := FormatFloat('#,0.0000',STF(ato_Perc.Text) +
                                                STF(parc_Perc.Text) +
                                                STF(ref_Perc.Text) +
                                                STF(cha_Perc.Text) +
                                                STF(fin_Perc.Text));

  tx_VP_am.Caption := FormatFloat('#,0.0000',Tx_AnoToMes(STF(tx_VP.Text)));
  tx_securitizacao_am.Caption := FormatFloat('#,0.0000',Tx_AnoToMes(STF(tx_Secur.Text)));

  tx_finProducao_am.Caption := FormatFloat('#,0.0000',Tx_AnoToMes(STF(tx_finProducao.Text)));
  tx_CapGiro_am.Caption := FormatFloat('#,0.0000',Tx_AnoToMes(STF(tx_CapGiro.Text)));
  }
end;

procedure TViab_Estudo.All1Click(Sender: TObject);
var
  II, I, J, idEmpreend : Integer;
begin
  Application.CreateForm(TViab_ResumoMulti,Viab_ResumoMulti);

  if Viab_ResumoMulti.ShowModal = MROK then
    begin
        if not (Viab_ResumoMulti.GRID.SelectedRows.Count > 0) then
          begin
            ShowMessage('Nenhum empreendimento selecionado.');
            Exit;
          end;
          with Viab_ResumoMulti.GRID.DataSource.DataSet do
            begin
              nomeConsolidado := '';
              multi := true;

              // Tamanho do fluxo consolidado

              tamanhoDesteFluxo := 0;
              dataBaseMenor := 999999;

              for II := 0 to Viab_ResumoMulti.GRID.SelectedRows.Count-1 do
                begin
                  GotoBookmark(Pointer(Viab_ResumoMulti.GRID.SelectedRows.Items[II]));
                  idEmpreend := Viab_ResumoMulti.qryID_VIAB_EMPREEND.AsInteger;
                  getTamanhoDoFluxo(idEmpreend);
                end;
              tamanhoDesteFluxo := tamanhoDesteFluxo + 72;

              // Monta e zera
              FillChar(Fluxo_FinMulti, SizeOf(Fluxo_FinMulti), #0);
              SetLength(Fluxo_FinMulti,46,tamanhoDesteFluxo);

              for I := 0 to 45 do
                for J := 0 to (tam_Fluxo_Fin - 1) do
                  begin
                    Fluxo_FinMulti[I,J].mey := 0;
                    Fluxo_FinMulti[I,J].mex := '';
                    Fluxo_FinMulti[I,J].valor := 0;
                    Fluxo_FinMulti[I,J].juros := 0;
                    Fluxo_FinMulti[I,J].vp := 0;
                    Fluxo_FinMulti[I,J].curva := 0;
                    Fluxo_FinMulti[I,J].area := 0;
                    Fluxo_FinMulti[I,J].custo_m2 := 0;
                  end;

              // Inclui mex

              dataBaseX := inttoStr(dataBaseMenor);
              dataBaseX := Copy(dataBaseX,5,2) + '/' + Copy(dataBaseX,1,4);
              for J := 0 to (tamanhoDesteFluxo - 1) do
                begin
                  Fluxo_FinMulti[0,J].mex := Mex(dataBaseX,J,1);
                  Fluxo_FinMulti[0,J].mey := Mes_mais(Zero(Copy(dataBaseX,4,4) + Copy(dataBaseX,1,2)),J);
                end;

              res11_vp := 0;
              res11_atual := 0;
              res11_juros := 0;
              res70_vp := 0;
              res70_atual := 0;
              res70_juros := 0;

              for II := 0 to Viab_ResumoMulti.GRID.SelectedRows.Count-1 do
                begin
                  GotoBookmark(Pointer(Viab_ResumoMulti.GRID.SelectedRows.Items[II]));
                  idEmpreend := Viab_ResumoMulti.qryID_VIAB_EMPREEND.AsInteger;
                  mesclar(idEmpreend);
                end;


            end;


            //----------------

            Fluxo_FinMulti[0,0].valor := 0;


            FillChar(Fluxo_Fin, SizeOf(Fluxo_Fin), #0);
            SetLength(Fluxo_Fin,46,tamanhoDesteFluxo);

            for I := 0 to 45 do
              for J := 0 to (tamanhoDesteFluxo - 1) do
                begin
                  Fluxo_Fin[I,J].mey := Fluxo_FinMulti[I,J].mey;
                  Fluxo_Fin[I,J].mex := Fluxo_FinMulti[I,J].mex;
                  Fluxo_Fin[I,J].valor := Fluxo_FinMulti[I,J].valor;
                  Fluxo_Fin[I,J].juros := Fluxo_FinMulti[I,J].juros;
                  Fluxo_Fin[I,J].vp := Fluxo_FinMulti[I,J].vp;
                  Fluxo_Fin[I,J].curva := Fluxo_FinMulti[I,J].curva;
                  Fluxo_Fin[I,J].area := Fluxo_FinMulti[I,J].area;
                  Fluxo_Fin[I,J].custo_m2 := Fluxo_FinMulti[I,J].custo_m2;
                end;

            Rel_Res[11].VP := res11_vp;
            Rel_Res[11].atual := res11_atual;
            Rel_Res[11].juros := res11_juros;

            Rel_Res[70].VP := res70_vp;
            Rel_Res[70].atual := res70_atual;
            Rel_Res[70].juros := res70_atual;

            Imp_Excel.Execute;

             with Viab_empreend.qryCadastro do
              begin
                Close;
                SQL.Clear;
                SQL.Add('select');
                SQL.Add('*');
                SQL.Add('from viab_empreendimentos');
                SQL.Add('order by nome');
                Open;
                Locate('id_viab_empreend',29,[]);
              end;
              All_Planilhas.Execute;

    end;

  FreeAndNil(Viab_ResumoMulti);
//  multi := true;
//  juntaAll;
end;

procedure TViab_Estudo.All_EmpreendimentosExecute(Sender: TObject);
begin
  Desabilitar;
  edicao.Enabled := True;
  with Viab_Empreend.qryCadastro do
    begin
      Refresh;
      btn_Novo.Enabled := False;

      if (RecordCount > 0) then
        begin
          btn_MostraEmpreend.Enabled := True;
          First;
          All_Planilhas.Execute;
        end;
    end;
end;

procedure TViab_Estudo.All_PlanilhasExecute(Sender: TObject);
begin
  Desabilitar;
  Hab_Botoes(False);
  edicao.Enabled := True;
  btn_MostraPlanilhas.Enabled := False;
  tabelax := 'viab_estudos';
  with qryCadastro do begin
    Close;
    SQL.Clear;
    SQL.Add('select * from VIAB_ESTUDOS where ID_VIAB_EMPREEND = :ID_VIAB_EMPREEND order by DESCRICAO');
    ParamByName('ID_VIAB_EMPREEND').AsInteger := Viab_Empreend.qryCadastro.FieldByName('ID_VIAB_EMPREEND').AsInteger;
    Open;
    if qryCadastro.RecordCount > 0 then
      begin
        First;
        Hab_Navegar;
        edicao.Enabled := True;
        btn_MostraPlanilhas.Enabled := True;
        Hab_Botoes(True);
      end;
    Planilha_Mostrar.Execute;
  end;

end;

procedure TViab_Estudo.ato_PercExit(Sender: TObject);
begin
  Veloc_SomarPercentuais.Execute;
end;

procedure TViab_Estudo.ato_PercKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  Veloc_SomarPercentuais.Execute;
end;

procedure TViab_Estudo.btn_CustosClick(Sender: TObject);
begin
  if qryCadastro.state in [dsInsert,dsEdit] then
      btn_salvar.Click;

  Tabelax := 'viab_custos';
  id_cod := 0;
  sqlx := 'select * from ' + Tabelax + ' order by DESCRICAO';

  if Viab_Custos = nil then
    Application.CreateForm(TViab_Custos,Viab_Custos);
  Viab_Custos.ShowModal;
end;

procedure TViab_Estudo.btn_AgrupamentosClick(Sender: TObject);
begin
  {if qryCadastro.state in [dsInsert,dsEdit] then
      btn_salvar.Click;
      
  Tabelax := 'viab_agrupamentos';
  id_cod := 0;
  sqlx := 'select * from ' + Tabelax +
          ' where ID_ESTUDO = ' + #39 +
          Viab_Estudo.qryCadastro.FieldByName('ID_ESTUDO').AsString + #39;
  if Viab_Config_Agrupamentos = nil then
    Application.CreateForm(TViab_Config_Agrupamentos,Viab_Config_Agrupamentos);

  Viab_Config_Agrupamentos.ShowModal;
  Config_Mostrar.Execute;
   }
end;

procedure TViab_Estudo.btn_AnteriorClick(Sender: TObject);
begin
  inherited;
  Planilha_Mostrar.Execute;
end;

procedure TViab_Estudo.btn_ConfigClick(Sender: TObject);
begin
  if qryCadastro.state in [dsInsert,dsEdit] then
      btn_salvar.Click;

  Tabelax := 'VIAB_CONFIG';
  id_cod := 0;
  Viab_Config.ShowModal;
  Viab_Config.Refresh;
  btn_Desfazer.Click;
  Planilha_Mostrar.Execute;
end;

procedure TViab_Estudo.btn_ConstrucaoClick(Sender: TObject);
begin
  id_cod := 2;
  Imp_Custo.Execute;
end;

procedure TViab_Estudo.btn_CorretagemClick(Sender: TObject);
begin
  id_cod := 7;
  Imp_Custo.Execute;
end;

procedure TViab_Estudo.btn_DesfazerClick(Sender: TObject);
begin
  inherited;
  edicao.Enabled := True;
  Paineis(False);
end;

procedure TViab_Estudo.btn_DespesasClick(Sender: TObject);
begin
  id_cod := 13;
  Imp_Custo.Execute;
end;

procedure TViab_Estudo.btn_DistribClick(Sender: TObject);
begin
  if qryCadastro.state in [dsInsert,dsEdit] then
      btn_salvar.Click;

  Tabelax := 'VIAB_DISTRIBUICAO';
  id_cod := 0;
  
  Viab_Distribuicao.ShowModal;
  Viab_Distribuicao.Refresh;
  btn_Desfazer.Click;
  Planilha_Salvar_Arredondamento.Execute;
  Planilha_Mostrar.Execute;
end;

procedure TViab_Estudo.btn_ExcluirClick(Sender: TObject);
var
  estudo, tabe : String;
begin
  Operacaox.Caption := 'EXCLUSÃO';
  if MessageDlg('Excluir Registro?',
                   mtConfirmation,[mbYes,mbNo],0) = mrYes then
    begin
      estudo := qryCadastro.FieldByName('ID_ESTUDO').AsString;
      Del_Auxiliares(estudo,'Viab_Agrupamentos');
      Del_Auxiliares(estudo,'Viab_Config');
      Del_Auxiliares(estudo,'Viab_Veloc');
      Del_Auxiliares(estudo,'Viab_Constru_Etapas');
      Del_Auxiliares(estudo,'Viab_Constru');
      Del_Auxiliares(estudo,'Viab_Distribuicao');
      qryCadastro.Delete;
      salvarx.Caption := 'N';
      salvarx.Visible := True;
      Operacaox.Visible := False;
      salvarx.Caption := 'N';
    end;
  Operacaox.Caption := '';


  edicao.Enabled := True;
  Paineis(False);
  All_Planilhas.Execute;
end;

procedure TViab_Estudo.btn_ImpostosClick(Sender: TObject);
begin
  id_cod := 8;
  Imp_Custo.Execute;
end;

procedure TViab_Estudo.btn_IndiceClick(Sender: TObject);
begin
  id_cod := 12;
  Imp_Custo.Execute;
end;

procedure TViab_Estudo.btn_ITBIClick(Sender: TObject);
begin
  id_cod := 9;
  Imp_Custo.Execute;
end;

procedure TViab_Estudo.btn_MarketingClick(Sender: TObject);
begin
  id_cod := 6;
  Imp_Custo.Execute;
end;

procedure TViab_Estudo.btn_MostraEmpreendClick(Sender: TObject);
begin
  Mostrar01('Mostra Empreendimentos','NOME','Nome',460,Viab_Empreend.DS);
  All_Planilhas.Execute;
end;

procedure TViab_Estudo.Paineis(status: Boolean);
begin
  if status = True then Planilha.ReadOnly := False
  else Planilha.ReadOnly := True;
  Edicao0.Enabled := status;
  Edicao1.Enabled := status;
  Edicao2.Enabled := status;
  Edicao3.Enabled := status;
  Edicao4.Enabled := status;
  Edicao5.Enabled := status;
end;


procedure TViab_Estudo.ParamVendas_MostrarExecute(Sender: TObject);
begin
  //Tabelas

  with Viab_ParamVendas.qryCadastro do begin
    Close;
    SQL.Clear;
    SQL.Add('select * from VIAB_PARAMVENDAS where ID_ESTUDO = :ID_ESTUDO order by ID_PARAMVENDAS');
    ParamByName('ID_ESTUDO').AsInteger := qryCadastro.FieldByName('ID_ESTUDO').AsInteger;
    Open;
    IndexFieldNames := 'ID_PARAMVENDAS';
    First;
  end;

  //Display

  //Veloc_SomarPercentuais.Execute;
  //Veloc_Periodos.Execute;

end;

procedure TViab_Estudo.parc_PercExit(Sender: TObject);
begin
  Veloc_SomarPercentuais.Execute;
end;

procedure TViab_Estudo.parc_PercKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  Veloc_SomarPercentuais.Execute;
end;

procedure TViab_Estudo.qryAuxiliarNewRecord(DataSet: TDataSet);
begin
  qryCadastro.FieldByName('INVESTIDOR_PARTICIP').AsInteger := 0;
  qryCadastro.FieldByName('INVESTIDOR_PARTICIP_CK').AsInteger := 0;
end;

procedure TViab_Estudo.qryCadastroBeforePost(DataSet: TDataSet);
begin
  inherited;
  qryCadastro.FieldByName('ID_VIAB_EMPREEND').AsInteger :=
  Viab_Empreend.qryCadastro.FieldByName('ID_VIAB_EMPREEND').AsInteger;
end;

procedure TViab_Estudo.ref_PercExit(Sender: TObject);
begin
  Veloc_SomarPercentuais.Execute;
end;

procedure TViab_Estudo.ref_PercKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  Veloc_SomarPercentuais.Execute;
end;

procedure TViab_Estudo.Resumo_MostrarExecute(Sender: TObject);
begin
  case res_tipo of
    1: begin
       ca_receita.caption := FormatFloat('#,0.00',Rel_Res[11].vp);
       ca_custos.caption := FormatFloat('#,0.00',Rel_Res[70].vp);
       ca_lucro_valor.caption := FormatFloat('#,0.00',Rel_Res[80].vp);
       ca_lucro_perc.caption := FormatFloat('#,0.00',Rel_Res[90].vp);
       m2_total.caption := FormatFloat('#,0.00',vViab_Soma_Area_Admin.area_total);
       res_titulo.Caption := 'Resultados a VP';
       end;
    2: begin
       ca_receita.caption := FormatFloat('#,0.00',Rel_Res[11].atual);
       ca_custos.caption := FormatFloat('#,0.00',Rel_Res[70].atual);
       ca_lucro_valor.caption := FormatFloat('#,0.00',Rel_Res[80].atual);
       ca_lucro_perc.caption := FormatFloat('#,0.00',Rel_Res[90].atual);
       m2_total.caption := FormatFloat('#,0.00',vViab_Soma_Area_Admin.area_total);
       res_titulo.Caption := 'Resultados Nominais';
       end;
  end;
end;

procedure TViab_Estudo.res_botaoClick(Sender: TObject);
begin
  if res_tipo = 1 then res_tipo := 2
  else res_tipo := 1;
  Resumo_Mostrar.Execute;
end;

procedure TViab_Estudo.res_vp_ckChange(Sender: TObject);
begin
  Planilha_Mostrar.Execute;

end;

procedure TViab_Estudo.res_vp_ckClick(Sender: TObject);
begin
  Resumo_Mostrar.Execute;

end;

procedure TViab_Estudo.SpeedButton2Click(Sender: TObject);
begin
  if Viab_Estudo_Parcelas = nil then
    Application.CreateForm(TViab_Estudo_Parcelas,Viab_Estudo_Parcelas);
  Viab_Estudo_Parcelas.ShowModal;
end;

procedure TViab_Estudo.SpeedButton4Click(Sender: TObject);
begin
  id_cod := 3;
  Imp_Custo.Execute;
end;

procedure TViab_Estudo.tempo_construcaoExit(Sender: TObject);
begin
  inherited;
  Planilha_Mostrar.Execute;
end;

procedure TViab_Estudo.tempo_construcaoKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  Veloc_Periodos.Execute;
end;

procedure TViab_Estudo.Terreneiro_CalcExecute(Sender: TObject);
begin
  if (Preco_Medio_m2 > 0) and (Rec_Total > 0) then
    begin
      Fvalor := STF(ed_Terreneiro_Invest.Text) /
                Preco_Medio_m2 *
                STF(ed_Terreneiro_Valor_m2.Text) /
                Rec_Total * 100

    end
  else
    Fvalor := 0;

  ed_Terreneiro_Perc_Perm.Text := FormatFloat('#,0.00',Fvalor);
  permu_totalx.Caption := FormatFloat('#,0.00',Fvalor + RecPerc_Permu);

  if (Custo_M2_Final > 0)  then
    Fvalor := ((STF(ed_Terreneiro_Valor_m2.Text) / Custo_M2_Final) - 1) * 100
  else
    Fvalor := 0;

  ed_Terreneiro_Perc_Custo.Text := FormatFloat('#,0.00',Fvalor);

end;

procedure TViab_Estudo.rg_custo_m2_tipoClick(Sender: TObject);
begin
  Constru_Mostrar.Execute;
end;

procedure TViab_Estudo.ToolButton3Click(Sender: TObject);
begin
  Paineis(True);
end;

procedure TViab_Estudo.Hab_Botoes(status : Boolean);
begin
  btn_Agrupamentos.Enabled := status;
  btn_Tipos.Enabled := status;
  btn_Config.Enabled := status;

  btn_Veloc.Enabled := status;
  
  btn_Curvas.Enabled := status;
  btn_Constru.Enabled := status;

  btn_Custos.Enabled := status;
  btn_Distrib.Enabled := status;

end;

procedure TViab_Estudo.Del_Auxiliares(estudo, tabela : String);
begin
  with qryAuxiliar do
    begin
      Close;
      SQL.Clear;
      SQL.Add('delete from ' + tabela + ' where ID_ESTUDO = ' + estudo);
      Open;
    end;
end;

procedure TViab_Estudo.Inc_Auxiliares(sqlx: String);
begin
  with qryAuxiliar do
    begin
      Close;
      SQL.Clear;
      SQL.Add(sqlx);
      Open
    end;
end;

function TViab_Estudo.incremento(campo, tabela:string) : String;
begin
with qryAuxiliar  do
  begin
       close;
       sql.clear;
       sql.add('select ' + Campo + ' from ' + tabela + ' where '
               + Campo + ' = (select max(' + Campo + ') from ' + tabela + ')');
       open;
       Result := IntToStr(Fields[id_cod].AsInteger + 1);
       close;
  end;

end;

procedure TViab_Estudo.Dt_Base_Exit;
var
  datax : String;
begin
  datax := Dt_Base.Text;

  if (Dt_Base.Text='') or (Length(Dt_Base.Text) < 6) then
    datax :=  FormatDateTime('mm/yyyy', Now);

  if Length(datax)=6   then
    datax := Copy(datax,1,2) + '/' + Copy(datax,3,4);

  Dt_Base.Text := datax;

  if not (qryCadastro.State in [dsEdit, dsInsert]) then
    qryCadastro.Edit;

  qryCadastro.FieldByName('DT_BASE').AsString := datax;

end;

procedure TViab_Estudo.juntaAll;
var
  I, J, tam : Integer;

begin
  inherited;
  nomeConsolidado := '';

  tamanhoDesteFluxo := 0;
  dataBaseMenor := 999999;

  getTamanhoDoFluxo(29);
  getTamanhoDoFluxo(30);
  getTamanhoDoFluxo(31);
  getTamanhoDoFluxo(32);
  getTamanhoDoFluxo(33);

  tamanhoDesteFluxo := tamanhoDesteFluxo + 2;

  FillChar(Fluxo_FinMulti, SizeOf(Fluxo_FinMulti), #0);
  SetLength(Fluxo_FinMulti,46,tamanhoDesteFluxo);

  for I := 0 to 45 do
    for J := 0 to (tam_Fluxo_Fin - 1) do
      begin
        Fluxo_FinMulti[I,J].mey := 0;
        Fluxo_FinMulti[I,J].mex := '';
        Fluxo_FinMulti[I,J].valor := 0;
        Fluxo_FinMulti[I,J].juros := 0;
        Fluxo_FinMulti[I,J].vp := 0;
        Fluxo_FinMulti[I,J].curva := 0;
        Fluxo_FinMulti[I,J].area := 0;
        Fluxo_FinMulti[I,J].custo_m2 := 0;
      end;

  // Inclui mex

  dataBaseX := inttoStr(dataBaseMenor);
  dataBaseX := Copy(dataBaseX,5,2) + '/' + Copy(dataBaseX,1,4);

  for J := 0 to (tamanhoDesteFluxo - 1) do
    begin
      Fluxo_FinMulti[0,J].mex := Mex(dataBaseX,J,1);
      Fluxo_FinMulti[0,J].mey := Mes_mais(Zero(Copy(dataBaseX,4,4) + Copy(dataBaseX,1,2)),J);
    end;

  res11_vp := 0;
  res11_atual := 0;
  res11_juros := 0;
  res70_vp := 0;
  res70_atual := 0;
  res70_juros := 0;

  mesclar(29);
  mesclar(30);
  mesclar(31);
  mesclar(32);
  mesclar(33);

  Fluxo_FinMulti[0,0].valor := 0;


  FillChar(Fluxo_Fin, SizeOf(Fluxo_Fin), #0);
  SetLength(Fluxo_Fin,46,tamanhoDesteFluxo);

  for I := 0 to 45 do
    for J := 0 to (tamanhoDesteFluxo - 1) do
      begin
        Fluxo_Fin[I,J].mey := Fluxo_FinMulti[I,J].mey;
        Fluxo_Fin[I,J].mex := Fluxo_FinMulti[I,J].mex;
        Fluxo_Fin[I,J].valor := Fluxo_FinMulti[I,J].valor;
        Fluxo_Fin[I,J].juros := Fluxo_FinMulti[I,J].juros;
        Fluxo_Fin[I,J].vp := Fluxo_FinMulti[I,J].vp;
        Fluxo_Fin[I,J].curva := Fluxo_FinMulti[I,J].curva;
        Fluxo_Fin[I,J].area := Fluxo_FinMulti[I,J].area;
        Fluxo_Fin[I,J].custo_m2 := Fluxo_FinMulti[I,J].custo_m2;
      end;

  Rel_Res[11].VP := res11_vp;
  Rel_Res[11].atual := res11_atual;
  Rel_Res[11].juros := res11_juros;

  Rel_Res[70].VP := res70_vp;
  Rel_Res[70].atual := res70_atual;
  Rel_Res[70].juros := res70_atual;

  Imp_Excel.Execute;

   with Viab_empreend.qryCadastro do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select');
      SQL.Add('*');
      SQL.Add('from viab_empreendimentos');
      SQL.Add('order by nome');
      Open;
      Locate('id_viab_empreend',29,[]);
    end;
    All_Planilhas.Execute;

end;

function TViab_Estudo.getMesParaInclusao : Integer;
var
  J, dataBaseY : Integer;
begin
  dataBaseY := (StrToInt(Copy(VB_Dt_Base,4,4)) * 100) + StrToInt(Copy(VB_Dt_Base,1,2));
  for J := 0 to Length(Fluxo_Fin[0]) - 1 do
    begin
      if Fluxo_FinMulti[0,J].mey = dataBaseY then
        begin
          result := J;
          exit;
        end;

    end;


end;

procedure TViab_Estudo.mesclar(idEmpreendimento : Integer);
var
  I, J, dataBaseY, indiceMes : Integer;
begin
  with Viab_empreend.qryCadastro do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select');
      SQL.Add('*');
      SQL.Add('from viab_empreendimentos');
      SQL.Add('where id_viab_empreend = :idEmpreendimento');
      ParamByName('idEmpreendimento').AsInteger := idEmpreendimento;
      Open;

      if nomeConsolidado = '' then
        nomeConsolidado := FieldByName('nome').AsString
      else
        nomeConsolidado := nomeConsolidado + ' / ' + FieldByName('nome').AsString

    end;

    All_Planilhas.Execute;

    indiceMes := getMesParaInclusao;

      for I := 0 to 45 do
        for J := 0 to (tam_Fluxo_Fin - 1) do
          begin
            Fluxo_FinMulti[I,J + indiceMes].valor := Fluxo_FinMulti[I,J + indiceMes].valor + Fluxo_Fin[I,J].valor;
            Fluxo_FinMulti[I,J + indiceMes].juros := Fluxo_FinMulti[I,J + indiceMes].juros + Fluxo_Fin[I,J].juros;
            Fluxo_FinMulti[I,J + indiceMes].vp := Fluxo_FinMulti[I,J + indiceMes].vp + Fluxo_Fin[I,J].vp;
            Fluxo_FinMulti[I,J + indiceMes].curva := Fluxo_FinMulti[I,J + indiceMes].curva + Fluxo_Fin[I,J].curva;
            Fluxo_FinMulti[I,J + indiceMes].area := Fluxo_FinMulti[I,J + indiceMes].area + Fluxo_Fin[I,J].area;
            Fluxo_FinMulti[I,J + indiceMes].custo_m2 := Fluxo_FinMulti[I,J + indiceMes].custo_m2 + Fluxo_Fin[I,J].custo_m2;
          end;


          res11_vp := res11_vp + Rel_Res[11].VP;
          res11_atual := res11_atual + Rel_Res[11].atual;
          res11_juros := res11_juros + Rel_Res[11].juros;

          res70_vp := res70_vp +  Rel_Res[70].VP;
          res70_atual := res70_atual + Rel_Res[70].atual;
          res70_juros := Rel_Res[70].juros;



end;

procedure TViab_Estudo.getTamanhoDoFluxo(idEmpreendimento : Integer);
begin
  with Viab_empreend.qryCadastro do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select');
      SQL.Add('*');
      SQL.Add('from viab_empreendimentos');
      SQL.Add('where id_viab_empreend = :idEmpreendimento');
      ParamByName('idEmpreendimento').AsInteger := idEmpreendimento;
      Open;
      All_Planilhas.Execute;
      tamanhoDesteFluxo := MAX(tamanhoDesteFluxo, Length(Fluxo_Fin[0]) - 1);
      dataBaseY := (StrToInt(Copy(VB_Dt_Base,4,4)) * 100) + StrToInt(Copy(VB_Dt_Base,1,2));
      dataBaseMenor := MIN(dataBaseMenor, dataBaseY);
    end;

end;



end.
