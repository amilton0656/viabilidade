unit VIAB_Rotinas;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, StdCtrls, Buttons, RpCon, RpConDS, RpDefine, RpRave, ExtCtrls,
  ActnList, Math, DB, DBClient, uViab_Soma_Area_Admin, ZDataSet;

type

  CDS_Agrup_Class = Class

    public
      CDS_Agrupa : TClientDataSet;


      Procedure Somar_Valores(Agrup : String;valor : Real);
      Procedure Trazer_Valores(Agrup : Integer);
      procedure AfterConstruction; override;
      procedure BeforeDestruction; override;
    var
      total_mn, valor : Real;
      total_vagas, qtde : Integer;
  end;

  //function Mex(data : String; mais : Integer) : String;
  procedure Get_Estudo;
  procedure Calc_Config(IdEmpeendimento : Integer);
  procedure Calc_Config1;
  procedure Calc_Config2(IdEmpeendimento : Integer);
  //function Area_Garagens(id_unid : Integer) : Real;
  procedure Calc_Construcao;
  procedure Calc_Custos; // Todos
  procedure Estudo_Monta;
  procedure Inclui_Custo; // Individual
  procedure Resumo;
  function Mes_mais(data, mais : Integer) : Integer;
  procedure Valor_Agrupamento(id_agrup : Integer);
  procedure Distribui_Receitas(I_mes : Integer; valorMes : Real);
  function Calc_Custo_Adm(valor, area : Real) : Real;

var
  IdEstudo : Integer;
  tamanhoFF : Integer;

  //Get Estudo

  VB_Descricao : String;

  VB_Tipo_Preco_Venda, VB_Total_garagens, VB_Investidor_Partic_ck : Integer;
  VB_Area_Real_Total, VB_Area_Priv_Total, VB_Terreno_Area, VB_Simulacao_Preco_m2,
  VB_Simulacao_Preco01_m2, VB_Simulacao_Preco02_m2, VB_Simulacao_Preco03_m2,
  VB_Simulacao_Preco04_m2, VB_Investidor_Partic : Real;

  VB_Receita_Tipo, VB_ato_Perc, VB_parc_Perc, VB_ref_Perc, VB_cha_Perc, VB_fin_Parc_Perc, VB_fin_Ref_Perc : Real;
  VB_ato_Qtde, VB_parc_Qtde, VB_parc_Apos, VB_ref_Qtde, VB_ref_Interv,
  VB_cha_Apos, VB_fin_Parc_Qtde, VB_fin_Parc_Apos, VB_fin_Ref_Qtde, VB_fin_Ref_Interv,
  VB_Fin_Inicio_ck : Integer;

  VB_Dt_Base : String;
  VB_Pre_Lancamento, VB_Lancamento, VB_Inicio_Construcao, VB_Tempo_Construcao : Integer;
  VB_Margen_Negocial : Real;

  VB_Area_Equivalente_Perc, VB_Custo_M2_Valor, VB_Historico_Valor_Indice, VB_Historico_Valor_CUB : Real;
  VB_Custo_M2_Tipo : Integer;

  VB_CU_Terreno_Valor, VB_CU_Terreno_Desemb, VB_CU_Terreno_Cor,
  VB_CU_Indices, VB_CU_Projetos   : Real;
  VB_CU_Terreno_Desemb_ck, VB_CU_Terreno_Cor_ck,
  VB_CU_Indices_ck, VB_CU_Projetos_ck, VB_ck_vpcomjuros : Integer;
  VB_Perc_ITBI, VB_Perc_Despesas, VB_Perc_Marketing, VB_Perc_Corretagem,
  VB_Perc_Impostos, VB_Perc_Tx_Adm, VB_Perc_Assistencia, VB_Terreno_Valor_ITBI : Real;
  VB_Perc_ITBI_ck, VB_Perc_Despesas_ck, VB_Perc_Marketing_ck, VB_Perc_Corretagem_ck,
  VB_Perc_Impostos_ck, VB_Perc_Tx_Adm_ck, VB_Tx_Adm_Area_Constr_ck, VB_Perc_Assistencia_ck : Integer;

  VB_Tx_VP, VB_Tx_Securitizacao, VB_Tx_Financ_Cliente,
  VB_Tx_Financ_Producao, VB_Tx_Cap_Giro : Real;
  VB_Tx_VP_ck, VB_Tx_Securitizacao_ck, VB_Tx_Financ_Cliente_ck,
  VB_Tx_Financ_Producao_ck, VB_Tx_Cap_Giro_ck : Integer;
  VB_Financ_Perc_Construido, VB_Financ_Perc_Vendido, VB_Financ_Perc_Financiado : Real;
  VB_Financ_Carencia, VB_Financ_Parcelas : Integer;
  VB_Terreneiro_Invest, VB_Terreneiro_Valor_m2, VB_Permu_Fin_Perc_Receita,
  VB_Permu_Fin_Perc_Comissao, VB_Permu_Fin_Perc_Marketing,
  VB_Area_Permutada : Real;


  //Calcula Tipos

  und_Total, und_Permu, und_Imob, und_Avenda, gar_Total,
  gar_Permu, gar_Imob, gar_Avenda : Real;

  Areal_Total, Areal_Permu, Areal_Imob, Areal_Avenda,
  Apriv_Total, Apriv_Permu, Apriv_Imob, Apriv_Avenda,
  Area_Real_Final, Area_Priv_Final, valorUND,
  Rec_Total, Rec_Permu, Rec_Imob, Rec_Liq, RecPerc_Total,
  RecPerc_Permu, RecPerc_Imob, RecPerc_Liq,
  Preco_Medio_M2, Preco_Medio_Unid, Areal_Media_unid,
  Apriv_Media_unid, Eficiencia, Area_Permutada : Real;

  Area_Real_Total, Area_Priv_Total, Area_Total_Equivalente,
  Custo_Construcao, Area_Construcao : Real;

  //Calcula Construcao

  Custo_M2_Real, Custo_M2_Priv, Custo_M2_Equiv, Custo_M2_Final,
  Custo_Terreno_ITBI, Custo_Despesas, Custo_Marketing,
  Custo_Corretagem, Custo_Impostos, Custo_Tx_Adm,
  Custo_Tx_Assist, Custo_total, Custo_Terreno_Desemb,
  Custo_Terreno_Cor, Custo_Indices, Custo_Projetos,
  Terreno_Desemb : Real;

  //Fluxo Financeiro

  tam_Construcao, tam_Chaves, tam_financ, tam_ParamVendas, tam_Velocidade,
  tam_Curvas, tam_Fluxo_Fin : Integer;

  //Monta

  id_custo : Integer;

  Valor_Mes, Custo_Valor, Res_Receita_Liq, Res_Custo_Total, Res_Lucro_Liq, Res_Lucro_Perc,
  vp_taxa, vp_potencia, vp_valor_futuro : Real;

  // Geral

  interno : Boolean;
  vViab_Soma_Area_Admin : TViab_Soma_Area_Admin;

implementation

uses GCC_Variaveis, GCC_Rotinas, Viab_CustosU, Viab_EstudoU, Viab_ConfigU,
  Viab_VelocU, Viab_ConstruU, Viab_DistribuicaoU, uDataModule,
  Viab_ParamVendasU, Viab_EmpreendU;

{function Mex(data : String; mais : Integer) : String;
var
  mesx, anox, res, dtbase : String;
  I, mesy, anoy : Integer;
begin
  res := '';
  dtbase := data;
  mesx := copy(dtbase,1,2);
  mesy := StrToInt('0' + mesx);
  anox := copy(dtbase,4,4);
  anoy := StrToInt('0' + anox);

  for I := 1 to mais do
    begin
      mesy := mesy + 1;
      if (mesy=13) then
        begin
          mesy := 1;
          anoy := anoy + 1;
        end;
  
    end;
  Result :=  mesex[mesy] + '/' + IntToStr(anoy);
end; }

procedure Get_Estudo;
begin
  with Viab_Estudo.qryCadastro do
    begin

        VB_Descricao := FieldByName('DESCRICAO').AsString;
        VB_Tipo_Preco_Venda := FieldByName('TIPO_PRECO_VENDA').AsInteger;
        VB_Area_Real_Total := FieldByName('AREA_REAL_TOTAL').AsFloat;
        VB_Area_Priv_Total := FieldByName('AREA_PRIV_TOTAL').AsFloat;
        VB_Terreno_Area := FieldByName('TERRENO_AREA').AsFloat;
        VB_Simulacao_Preco01_m2 := FieldByName('SIMULACAO_PRECO01_M2').AsFloat;
        VB_Simulacao_Preco02_m2 := FieldByName('SIMULACAO_PRECO02_M2').AsFloat;
        VB_Simulacao_Preco03_m2 := FieldByName('SIMULACAO_PRECO03_M2').AsFloat;
        VB_Simulacao_Preco04_m2 := FieldByName('SIMULACAO_PRECO04_M2').AsFloat;
        {case VB_Tipo_Preco_Venda of
            2: VB_Simulacao_Preco_m2 := VB_Simulacao_Preco02_m2;
            3: VB_Simulacao_Preco_m2 := VB_Simulacao_Preco03_m2;
            4: VB_Simulacao_Preco_m2 := VB_Simulacao_Preco04_m2;
            else
               VB_Simulacao_Preco_m2 := VB_Simulacao_Preco01_m2;
        end;   }
        VB_Receita_Tipo := FieldByName('RECEITA_TIPO').AsInteger;
        VB_Total_garagens := FieldByName('TOTAL_GARAGENS').AsInteger;
        VB_Investidor_Partic := FieldByName('INVESTIDOR_PARTIC').AsFloat;

        {VB_ato_Perc := FieldByName('ATO_PERC').AsFloat;
        VB_ato_Qtde := FieldByName('ATO_QTDE').AsInteger;
        VB_parc_Perc := FieldByName('PARC_PERC').AsFloat;
        VB_parc_Qtde := FieldByName('PARC_QTDE').AsInteger;
        VB_parc_Apos := FieldByName('PARC_APOS').AsInteger;
        VB_ref_Perc := FieldByName('REF_PERC').AsFloat;
        VB_ref_Qtde := FieldByName('REF_QTDE').AsInteger;
        VB_ref_Interv := FieldByName('REF_INTERV').AsInteger;
        VB_cha_Perc := FieldByName('CHA_PERC').AsFloat;
        VB_cha_Apos := FieldByName('CHA_APOS').AsInteger;
        VB_fin_Perc := FieldByName('FIN_PERC').AsFloat;
        VB_fin_Qtde := FieldByName('FIN_QTDE').AsInteger;
        VB_fin_Apos := FieldByName('FIN_APOS').AsInteger;}
        VB_Fin_Inicio_ck := FieldByName('FIN_INICIO_CK').AsInteger;
        VB_Dt_Base := FieldByName('DT_BASE').AsString;
        VB_Pre_Lancamento := FieldByName('PRE_LANCAMENTO').AsInteger;
        VB_Lancamento := FieldByName('LANCAMENTO').AsInteger;
        VB_Inicio_Construcao := FieldByName('INICIO_CONSTRUCAO').AsInteger;
        VB_Tempo_Construcao := FieldByName('TEMPO_CONSTRUCAO').AsInteger;
        VB_Margen_Negocial := FieldByName('MARGEM_NEGOCIAL').AsFloat;

        VB_Area_Equivalente_Perc := FieldByName('AREA_EQUIVALENTE_PERC').AsFloat;
        VB_Custo_M2_Valor := FieldByName('CUSTO_M2_VALOR').AsFloat;
        VB_Custo_M2_Tipo := FieldByName('CUSTO_M2_TIPO').AsInteger;
        VB_Historico_Valor_Indice := FieldByName('HISTORICO_VALOR_INDICE').AsFloat;
        VB_Historico_Valor_CUB := FieldByName('HISTORICO_VALOR_CUB').AsFloat;

        VB_CU_Projetos := FieldByName('CU_PROJETOS').AsFloat;
        VB_CU_Projetos_ck := FieldByName('CU_PROJETOS_CK').AsInteger;
        VB_CU_Terreno_Valor := FieldByName('CU_TERRENO_VALOR').AsFloat;
        VB_CU_Terreno_Desemb := FieldByName('CU_TERRENO_DESEMB').AsFloat;
        VB_CU_Terreno_Desemb_ck  := FieldByName('CU_TERRENO_DESEMB_CK').AsInteger;
        VB_CU_Terreno_Cor := FieldByName('CU_TERRENO_COR').AsFloat;
        VB_CU_Terreno_Cor_ck := FieldByName('CU_TERRENO_COR_CK').AsInteger;
        VB_CU_Indices := FieldByName('CU_INDICE').AsFloat;
        VB_CU_Indices_ck := FieldByName('CU_INDICE_CK').AsInteger;
        
        VB_Perc_ITBI := FieldByName('PERC_ITBI').AsFloat;
        VB_Perc_ITBI_ck := FieldByName('PERC_ITBI_ck').AsInteger;
        VB_Perc_Despesas := FieldByName('PERC_DESPESAS').AsFloat;
        VB_Perc_Despesas_ck := FieldByName('PERC_DESPESAS_CK').AsInteger;
        VB_Perc_Marketing := FieldByName('PERC_MARKETING').AsFloat;
        VB_Perc_Marketing_ck := FieldByName('PERC_MARKETING_CK').AsInteger;
        VB_Perc_Corretagem := FieldByName('PERC_CORRETAGEM').AsFloat;
        VB_Perc_Corretagem_ck := FieldByName('PERC_CORRETAGEM_CK').AsInteger;
        VB_Perc_Impostos := FieldByName('PERC_IMPOSTOS').AsFloat;
        VB_Perc_Impostos_ck := FieldByName('PERC_IMPOSTOS_CK').AsInteger;
        VB_Perc_Tx_Adm := FieldByName('PERC_TX_ADM').AsFloat;
        VB_Perc_Tx_Adm_ck := FieldByName('PERC_TX_ADM_CK').AsInteger;
        VB_Tx_Adm_Area_Constr_ck := FieldByName('TX_ADM_AREA_CONSTR_CK').AsInteger;
        VB_Perc_Assistencia := FieldByName('PERC_ASSISTENCIA').AsFloat;
        VB_Perc_Assistencia_ck := FieldByName('PERC_ASSISTENCIA').AsInteger;
        VB_Terreno_Valor_ITBI := FieldByName('TERRENO_VALOR_ITBI').AsFloat;

        VB_Tx_VP := FieldByName('TX_VP').AsFloat;
        VB_Tx_VP_ck := FieldByName('TX_VP_CK').AsInteger;
        VB_Tx_Securitizacao := FieldByName('TX_SECURITIZACAO').AsFloat;
        VB_Tx_Securitizacao_ck := FieldByName('TX_SECURITIZACAO_CK').AsInteger;
        VB_Tx_Financ_Cliente := FieldByName('TX_FINANC_CLIENTE').AsFloat;
        VB_Tx_Financ_Cliente_ck := FieldByName('TX_FINANC_CLIENTE_CK').AsInteger;
        VB_Tx_Financ_Producao := FieldByName('TX_FINANC_PRODUCAO').AsFloat;
        VB_Tx_Financ_Producao_ck := FieldByName('TX_FINANC_PRODUCAO_CK').AsInteger;
        VB_Tx_Cap_Giro := FieldByName('TX_CAP_GIRO').AsFloat;
        VB_Tx_Cap_Giro_ck := FieldByName('TX_CAP_GIRO_CK').AsInteger;

        VB_Financ_Perc_Construido := FieldByName('FINANC_PERC_CONSTRUIDO').AsFloat;
        VB_Financ_Perc_Vendido := FieldByName('FINANC_PERC_VENDIDO').AsFloat;
        VB_Financ_Perc_Financiado := FieldByName('FINANC_PERC_FINANCIADO').AsFloat;
        VB_Financ_Carencia := FieldByName('FINANC_CARENCIA').AsInteger;
        VB_Financ_Parcelas := FieldByName('FINANC_PARCELAS').AsInteger;
        VB_Terreneiro_Invest := FieldByName('TERRENEIRO_INVEST').AsFloat;
        VB_Terreneiro_Valor_m2 := FieldByName('TERRENEIRO_VALOR_M2').AsFloat;
        VB_Permu_Fin_Perc_Receita := FieldByName('PERMU_FIN_PERC_RECEITA').AsFloat;
        VB_Permu_Fin_Perc_Comissao := FieldByName('PERMU_FIN_PERC_COMISSAO').AsFloat;
        VB_Permu_Fin_Perc_Marketing := FieldByName('PERMU_FIN_PERC_MARKETING').AsFloat;
        VB_Area_Permutada := FieldByName('AREA_PERMUTADA').AsFloat;
        VB_ck_vpcomjuros := FieldByName('ck_vpcomjuros').AsInteger;
    end;
end;

procedure Calc_Config(IdEmpeendimento : Integer);
begin
  if not (IdEmpeendimento > 0) then VB_Receita_Tipo := 1;
  
  if VB_Receita_Tipo = 1 then Calc_Config1
  else Calc_Config2(IdEmpeendimento);
end;

procedure Calc_Config1;
begin
  Viab_Estudo.CDS_Agrupamento.CDS_Agrupa.EmptyDataSet;
  Viab_Estudo.CDS_Agrupamento.total_mn := 0;
  Viab_Estudo.CDS_Agrupamento.total_vagas := 0;

  und_Total := 0;
  und_Permu := 0;
  und_Imob := 0;
  und_Avenda := 0;

  gar_Total := 0;
  gar_Permu := 0;
  gar_Imob := 0;
  gar_Avenda := 0;

  Areal_Total := 0;
  Areal_Permu := 0;
  Areal_Imob := 0;
  Areal_Avenda := 0;

  Apriv_Total := 0;
  Apriv_Permu := 0;
  Apriv_Imob := 0;
  Apriv_Avenda := 0;

  Area_Real_Final := 0;
  Area_Priv_Final := 0;

  valorUND := 0;

  Rec_Total := 0;
  Rec_Permu := 0;
  Rec_Imob := 0;
  Rec_Liq := 0;

  RecPerc_Total := 100;
  RecPerc_Permu := 0;
  RecPerc_Imob := 0;
  RecPerc_Liq := 0;

  Preco_Medio_M2 := 0;
  Preco_Medio_Unid := 0;
  Areal_Media_unid := 0;

  Apriv_Media_unid := 0;

  Eficiencia := 0;

  with Viab_Config.qryCadastro do
    begin
      First;
      while not Eof do
        begin
          if (FieldByName('CONFIG_GE').AsInteger > 0) then
            begin
              gar_Total := gar_Total + FieldByName('CONFIG_QTDE_TOTAL').AsFloat;
              gar_Permu := gar_Permu + FieldByName('CONFIG_QTDE_PERMU').AsFloat;
              gar_Imob := gar_Imob + FieldByName('CONFIG_QTDE_IMOB').AsFloat;
              gar_Avenda := gar_Total - gar_Permu - gar_Imob;
              end
          else
            begin
              und_Total := und_Total + FieldByName('CONFIG_QTDE_TOTAL').AsFloat;
              und_Permu := und_Permu + FieldByName('CONFIG_QTDE_PERMU').AsFloat;
              und_Imob := und_Imob + FieldByName('CONFIG_QTDE_IMOB').AsFloat;
              und_Avenda := und_Total - und_Permu - und_Imob;
              end;

          Areal_Total := Areal_Total + (FieldByName('CONFIG_QTDE_TOTAL').AsFloat  * FieldByName('CONFIG_AREA_REAL').AsFloat);
          Areal_permu := Areal_permu + (FieldByName('CONFIG_QTDE_PERMU').AsFloat * FieldByName('CONFIG_AREA_REAL').AsFloat);
          Areal_Imob := Areal_Imob + (FieldByName('CONFIG_QTDE_IMOB').AsFloat * FieldByName('CONFIG_AREA_REAL').AsFloat);

//          Area_Permutada := Viab_Estudo.qryCadastro.FieldByName('area_permutada').AsFloat;
//          if Areal_Total > 0 then Areal_permu := Area_Permutada
//          else Areal_permu := 0;

          Areal_Avenda := Areal_Total - Areal_permu - Areal_Imob;



          Apriv_Total := Apriv_Total + (FieldByName('CONFIG_QTDE_TOTAL').AsFloat * FieldByName('CONFIG_AREA_PRIV').AsFloat);
          Apriv_permu := Apriv_permu + (FieldByName('CONFIG_QTDE_PERMU').AsFloat * FieldByName('CONFIG_AREA_PRIV').AsFloat);
          Apriv_Imob := Apriv_Imob + (FieldByName('CONFIG_QTDE_IMOB').AsFloat * FieldByName('CONFIG_AREA_PRIV').AsFloat);

//          Area_Permutada := Viab_Estudo.qryCadastro.FieldByName('area_permutada').AsFloat;
//          if Apriv_Total > 0 then Apriv_permu := Area_Permutada
//          else Areal_permu := 0;

          Apriv_Avenda := Apriv_Total - Apriv_permu - Apriv_Imob;

          if FieldByName('CONFIG_FECHADO').AsInteger = 1 then
            valorUND := FieldByName('CONFIG_VALOR_M2').AsFloat
          else
            begin
              if VB_tipo_preco_venda = 1 then
                valorUND := FieldByName('CONFIG_AREA_REAL').AsFloat * FieldByName('CONFIG_VALOR_M2').AsFloat
              else
                valorUND := FieldByName('CONFIG_AREA_PRIV').AsFloat * FieldByName('CONFIG_VALOR_M2').AsFloat;
            end;
          //if FieldByName('CONFIG_FECHADO').AsInteger > 0 then valorUND := FieldByName('CONFIG_VALOR_M2').AsFloat;

          Viab_Estudo.CDS_Agrupamento.Somar_Valores(FieldByName('AGRUPAMENTO').AsString,(valorUND * (FieldByName('CONFIG_QTDE_TOTAL').AsFloat
                                                                                                   - FieldByName('CONFIG_QTDE_PERMU').AsFloat
                                                                                                   - FieldByName('CONFIG_QTDE_IMOB').AsFloat)));

          Rec_Total := Rec_Total + (valorUND * FieldByName('CONFIG_QTDE_TOTAL').AsFloat);
          Rec_Permu := Rec_Permu + (valorUND * FieldByName('CONFIG_QTDE_PERMU').AsFloat);
          Fvalor := FieldByName('CONFIG_QTDE_PERMU').AsFloat;
          Rec_Imob := Rec_Imob + (valorUND * FieldByName('CONFIG_QTDE_IMOB').AsFloat);
          Rec_Liq := Rec_Total - Rec_Permu - Rec_Imob;

//          if (Rec_Total>0) then
//            begin
//              RecPerc_Permu := Round(Rec_Permu / Rec_Total*10000)/100;
//              RecPerc_Imob := Round(Rec_Imob / Rec_Total*10000)/100;
//              RecPerc_Liq := 100 - RecPerc_Permu - RecPerc_Imob;
//              end;

          Next;
        end;
  end;

//  Area_Permutada := Viab_Estudo.qryCadastro.FieldByName('area_permutada').AsFloat;
//  if Area_Permutada > 0 then
//    begin
//      if VB_tipo_preco_venda = 1 then
//        valorUND := FieldByName('CONFIG_AREA_REAL').AsFloat * FieldByName('CONFIG_VALOR_M2').AsFloat;
//          Areal_permu := Area_Permutada;
//          Areal_Avenda := Areal_Total - Areal_permu - Areal_Imob;
//          Rec_Total := Areal_Avenda
//    end;




  if ((und_Total+gar_Total) > 0) then
    begin
        Preco_Medio_Unid := Rec_Total/(und_Total);
        Areal_Media_unid := Areal_Total/(und_Total);
        Apriv_Media_unid := Apriv_Total/(und_Total);
    end;
  if (VB_tipo_preco_venda = 1) and (Areal_Total > 0) then Preco_Medio_M2 := Rec_Total/Areal_Total;
  if (VB_tipo_preco_venda = 2) and (Apriv_Total > 0) then Preco_Medio_M2 := Rec_Total/Apriv_Total;

  Area_Real_Final := Areal_Total;
  if VB_Area_Real_Total > 0 then Area_Real_Final := VB_Area_Real_Total;

  Area_Priv_Final := Apriv_Total;
  if VB_Area_Priv_Total > 0 then Area_Priv_Final := VB_Area_Priv_Total;

//  if (VB_tipo_preco_venda = 2) then Area_Real_Final := VB_Area_Real_Total;
//  Area_Priv_Final := Apriv_Total;
//  if (VB_tipo_preco_venda = 1) then Area_Priv_Final := VB_Area_Priv_Total;

  if (Area_Real_Final > 0) then Eficiencia := Area_Priv_Final/Area_Real_Final;

end;

procedure Calc_Config2(IdEmpeendimento : Integer);
var
  tipo, status : Integer;
  area, valor,
  vl_und, vl_gar, peso_und, peso_gar : Real;
    qr : TZQuery;
begin
  qr := DM.getQuery;
  Viab_Estudo.CDS_Agrupamento.CDS_Agrupa.EmptyDataSet;
  Viab_Estudo.CDS_Agrupamento.total_mn := 0;
  Viab_Estudo.CDS_Agrupamento.total_vagas := 0;
  vl_und := 0;
  vl_gar := 0;
  peso_und := 0;
  peso_gar := 0;

  und_Total := 0;
  und_Permu := 0;
  und_Imob := 0;
  und_Avenda := 0;

  gar_Total := 0;
  gar_Permu := 0;
  gar_Imob := 0;
  gar_Avenda := 0;

  Areal_Total := 0;
  Areal_Permu := 0;
  Areal_Imob := 0;
  Areal_Avenda := 0;

  Apriv_Total := 0;
  Apriv_Permu := 0;
  Apriv_Imob := 0;
  Apriv_Avenda := 0;

  Area_Real_Final := 0;
  Area_Priv_Final := 0;
                            
  valorUND := 0;

  Rec_Total := 0;
  Rec_Permu := 0;
  Rec_Imob := 0;
  Rec_Liq := 0;

  RecPerc_Total := 100;
  RecPerc_Permu := 0;
  RecPerc_Imob := 0;
  RecPerc_Liq := 0;

  Preco_Medio_M2 := 0;
  Preco_Medio_Unid := 0;
  Areal_Media_unid := 0;

  Apriv_Media_unid := 0;

  Eficiencia := 0;

  with qr do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select * from empreendimentos_unidades where ID_EMPREENDIMENTO = :ID_EMPREENDIMENTO');
      SQL.Add(' order by ID_UNIDADE');
      ParamByName('ID_EMPREENDIMENTO').AsInteger := IdEmpeendimento;  //Viab_Empreend.qryCadastro.FieldByName('ID_EMPREENDIMENTO').AsInteger;
      Open;
      First;
      while not EOF do
        begin
          tipo := FieldByName('TIPO').AsInteger;
          status := FieldByName('STATUS').AsInteger;
          if tipo < 5 then
            begin
              case FieldByName('UND_PRECO_M2').AsInteger of
                2: VB_Simulacao_Preco_m2 := VB_Simulacao_Preco02_m2;
                3: VB_Simulacao_Preco_m2 := VB_Simulacao_Preco03_m2;
                4: VB_Simulacao_Preco_m2 := VB_Simulacao_Preco04_m2;
                else
                   VB_Simulacao_Preco_m2 := VB_Simulacao_Preco01_m2;
              end;

              area := FieldByName('AREA_REAL').AsFloat + Area_Garagens(FieldByName('ID_UNIDADE').AsInteger);
              //valor := Round(area * FieldByName('VALOR_TABELA').AsFloat * 100) / 100;
              vl_und := VB_Simulacao_Preco_m2 * FieldByName('AREA_REAL').AsFloat;
              vl_gar := VB_Simulacao_Preco_m2 * Area_Garagens(FieldByName('ID_UNIDADE').AsInteger);
              peso_und := FieldByName('PESO01').AsFloat + FieldByName('PESO02').AsFloat;
              peso_gar := FieldByName('PESO03').AsFloat;
              vl_und := vl_und *(100 + peso_und) /100;
              vl_gar := vl_gar *(100 + peso_gar) /100;
              valor := Round((vl_und + vl_gar) * 100) / 100;

              Viab_Estudo.CDS_Agrupamento.Somar_Valores(FieldByName('AGRUPAMENTO').AsString,valor);
              Viab_Estudo.CDS_Agrupamento.total_mn := Viab_Estudo.CDS_Agrupamento.total_mn +
                                                      FieldByName('MARGEM_NEGOCIAL').AsFloat;
              Viab_Estudo.CDS_Agrupamento.total_vagas := Viab_Estudo.CDS_Agrupamento.total_vagas + Ivalor;

              und_Total := und_Total + 1;
              Areal_Total := Areal_Total + area;
              Apriv_Total := Apriv_Total + FieldByName('AREA_PRIVATIVA').AsFloat;
              Rec_Total := Rec_Total + valor;
              case status of
              4 : begin
                    und_Permu := und_Permu + 1;
                    Areal_Permu := Areal_Permu + area;
                    Apriv_Permu := Apriv_Permu + FieldByName('AREA_PRIVATIVA').AsFloat;
                    Rec_Permu := Rec_Permu + valor;
                  end;
              5 : begin
                    und_Imob := und_Imob + 1;
                    Areal_Imob := Areal_Imob + area;
                    Apriv_Imob := Apriv_Imob + FieldByName('AREA_PRIVATIVA').AsFloat;
                    Rec_Imob := Rec_Imob + valor;
                  end;
              end;
            end;

          if tipo = 4 then
            begin
              gar_Total := gar_Total + 1;
              Areal_Total := Areal_Total + area;
              Apriv_Total := Apriv_Total + FieldByName('AREA_PRIVATIVA').AsFloat;
              Rec_Total := Rec_Total + valor;
              case status of
              4 : begin
                    gar_Permu := gar_Permu + 1;
                    //Areal_Permu := Areal_Permu + area;
                    //Apriv_Permu := Apriv_Permu + FieldByName('AREA_PRIVATIVA').AsFloat;
                    //Rec_Permu := Rec_Permu + valor;
                  end;
              5 : begin
                    gar_Imob := gar_Imob + 1;
                    //Areal_Imob := Areal_Imob + area;
                    //Apriv_Imob := Apriv_Imob + FieldByName('AREA_PRIVATIVA').AsFloat;
                    //Rec_Imob := Rec_Imob + valor;
                  end;
              
              end;
            end;
          if (tipo = 4) or (tipo = 5) then VB_Total_garagens := VB_Total_garagens + 1;
          Next;
        end;
    end;

  und_Avenda := und_Total - und_Permu - und_Imob;
  gar_Avenda := gar_Total - gar_Permu - gar_Imob;
  Areal_Avenda := Areal_Total - Areal_permu - Areal_Imob;
  Apriv_Avenda := Apriv_Total - Apriv_permu - Apriv_Imob;
  Rec_Liq := Rec_Total - Rec_Permu - Rec_Imob;

  if (Rec_Total>0) then
    begin
      RecPerc_Permu := Round(Rec_Permu / Rec_Total * 10000)/100;
      RecPerc_Imob := Round(Rec_Imob / Rec_Total * 10000)/100;
      RecPerc_Liq := 100 - RecPerc_Permu - RecPerc_Imob;
    end;

  if ((und_Total+gar_Total) > 0) then
    begin
      Preco_Medio_Unid := Rec_Total/(und_Total+gar_Total);
      Areal_Media_unid := Areal_Total/(und_Total+gar_Total);
      Apriv_Media_unid := Apriv_Total/(und_Total+gar_Total);
    end;

  if (VB_tipo_preco_venda = 1) and (Areal_Total > 0) then Preco_Medio_M2 := Rec_Total/Areal_Total;
  if (VB_tipo_preco_venda = 2) and (Apriv_Total > 0) then Preco_Medio_M2 := Rec_Total/Apriv_Total;

  Area_Real_Final := Areal_Total;
  if VB_Area_Real_Total > 0 then Area_Real_Final := VB_Area_Real_Total;

  Area_Priv_Final := Apriv_Total;
  if VB_Area_Priv_Total > 0 then Area_Priv_Final := VB_Area_Priv_Total;

  //if (VB_tipo_preco_venda = 2) then Area_Real_Final := VB_Area_Real_Total;
  //Area_Priv_Final := Apriv_Total;
  //if (VB_tipo_preco_venda = 1) then Area_Real_Final := VB_Area_Priv_Total;

  if (Area_Real_Final > 0) then Eficiencia := Area_Priv_Final/Area_Real_Final;
  DM.freeQuery(qr);
end;

procedure Calc_Construcao;
var
  Area, Custo_M2, Area_Total_Equiv_Perc : Real;
  xxx, Tp_Custo_m2 : Integer;
begin
  if not interno then
    begin
      Area_Total_Equivalente := Round(Area_Real_Final * VB_Area_Equivalente_Perc) / 100;
      Custo_m2 := VB_Custo_M2_Valor;
      Tp_Custo_m2 := VB_Custo_M2_Tipo
    end
  else
    begin
      Area_Total_Equivalente := Round(Area_Real_Final * STF(Viab_Estudo.ed_Area_Total_Equiv_Perc.Text)) / 100;
      //Custo_m2 := STF(Viab_Estudo.ed_Valor_Custo_m2.Text);
      Custo_m2 := 0;   //alteracao custo para dentro do contru
      Tp_Custo_m2 := Viab_Estudo.rg_custo_m2_tipo.ItemIndex;
    end;

  Custo_Construcao := 0;
  Custo_M2_Real := 0;
  Custo_M2_Priv := 0;
  Custo_M2_Equiv := 0;

  case Tp_Custo_m2 of
    1: Area_Construcao := Area_Real_Final;
    2: Area_Construcao := Area_Priv_Final + VB_Area_Permutada;
    3: Area_Construcao := Area_Total_Equivalente;
  end;

  with VIAB_CONSTRU.qryCadastro do
          begin
          Custo_Construcao := 0;
          First;
          while not EOF do
            begin
              Custo_Construcao := Custo_Construcao +
                                  Round(Area_Construcao *
                                  FieldByName('CONSTRU_PERC').AsFloat *
//                                  VB_Historico_Valor_Indice * VB_Historico_Valor_Cub) / 100;
                                  FieldByName('CUSTO_M2').AsFloat)/100;
              Next;
            end;
          end;
          if Area_Construcao > 0 then
            VB_Custo_M2_Valor := Round(Custo_Construcao / Area_Construcao)
          else
            VB_Custo_M2_Valor := 0;

  case Tp_Custo_m2 of
    1: begin
        //area real total
              //Custo_Construcao := Round(Area_Real_Final * Custo_M2 * 100)/100;
        Custo_M2_Real :=  VB_Custo_M2_Valor;
        if (Area_Priv_Final > 0) then Custo_M2_Priv :=  Custo_Construcao / Area_Priv_Final;
        if (Area_Total_Equivalente > 0) then Custo_M2_Equiv :=  Custo_Construcao / Area_Total_Equivalente;
        Custo_M2_Final := Custo_M2_Real;
        end;
    2: begin
        //area priv total
              //Custo_Construcao := Area_Priv_Final * Custo_M2;
        Custo_M2_Priv :=  VB_Custo_M2_Valor;
        if (Area_Real_Final > 0) then Custo_M2_Real :=  Custo_Construcao / Area_Real_Final;
        if (Area_Total_Equivalente > 0) then Custo_M2_Equiv :=  Custo_Construcao / Area_Total_Equivalente;
        Custo_M2_Final := Custo_M2_Priv;
        end;
    3: begin
        //area equiv total
              //Custo_Construcao := Area_Total_Equivalente * Custo_M2;
        Custo_M2_Equiv :=  VB_Custo_M2_Valor;
        if (Area_Priv_Final > 0) then Custo_M2_Priv :=  Custo_Construcao / Area_Priv_Final;
        if (Area_Real_Final > 0) then Custo_M2_Real :=  Custo_Construcao / Area_Real_Final;
        Custo_M2_Final := Custo_M2_Equiv;
        end;
     end;
  Terreno_Desemb := VB_CU_Terreno_Valor - VB_Terreneiro_Invest;
end;

procedure Calc_Custos;
var
  Perc_ITBI, Perc_Despesas, Perc_Marketing, Perc_Corretagem, Perc_Impostos, Perc_Tx_Adm, Perc_Assistencia : Real;
  Terreno_Valor : Real;
begin

  if not interno then
    begin
      Perc_ITBI := VB_perc_ITBI;
      Perc_Despesas := VB_Perc_Despesas;
      Perc_Marketing := VB_Perc_Marketing;
      Perc_Corretagem := VB_Perc_Corretagem;
      Perc_Impostos := VB_Perc_Impostos;
      Perc_Tx_Adm := VB_Perc_Tx_Adm;
      Perc_Assistencia := VB_Perc_Assistencia;
      Terreno_Valor := VB_Terreno_Valor_ITBI;
    end
  else
    begin
      Custo_Terreno_Desemb := STF(Viab_Estudo.perc_ITBI.Text);
      Custo_Terreno_Cor := STF(Viab_Estudo.perc_ITBI.Text);
      Custo_Indices := STF(Viab_Estudo.perc_ITBI.Text);
      Custo_Projetos := STF(Viab_Estudo.perc_ITBI.Text);

      Perc_ITBI := STF(Viab_Estudo.perc_ITBI.Text);
      Perc_Despesas := STF(Viab_Estudo.Perc_Despesas.Text);
      Perc_Marketing := STF(Viab_Estudo.Perc_Marketing.Text);
      Perc_Corretagem := STF(Viab_Estudo.Perc_Corretagem.Text);
      Perc_Impostos := STF(Viab_Estudo.Perc_Impostos.Text);
      //Perc_Tx_Adm := STF(Viab_Estudo.Perc_Tx_Adm.Text);
      Perc_Assistencia := STF(Viab_Estudo.Perc_Assistencia.Text);
      Terreno_Valor := STF(Viab_Estudo.Terreno_Valor.Text);
    end;

  Custo_Terreno_ITBI := Round(Perc_ITBI * Terreno_Valor)/100;
  Custo_Despesas := Round(Perc_Despesas * Rec_Liq)/100;
  Custo_Marketing := Round(Perc_Marketing * Rec_Liq)/100;
  Custo_Corretagem := Round(Perc_Corretagem * Rec_Liq)/100;
  Custo_Impostos := Round(Perc_Impostos * Rec_Liq)/100;
  Custo_Tx_Adm := STF(Viab_Estudo.ed_Tx_Adm.Text)/100;
  Custo_Tx_Assist := Round(Perc_Assistencia * Custo_construcao)/100;

  Custo_total := Custo_Construcao + Custo_Terreno_Desemb + Custo_Terreno_Cor + Custo_Indices +
                 Custo_Terreno_ITBI + Custo_Despesas + Custo_Marketing + Custo_Corretagem +
                 Custo_Impostos + Custo_Tx_Adm + Custo_Tx_Assist;
end;

procedure Inclui_Custo;
var
  qtde, inicio, mes : Integer;
  perc : Real;
begin
  with Viab_Estudo.qryAuxiliar do
    begin
      Close;
      SQL.Clear;
      SQL.Add('Select * from VIAB_DISTRIBUICAO where ID_ESTUDO = :ID_ESTUDO');
      SQL.Add(' and ID_CUSTO = :ID_CUSTO');
      ParamByName('ID_ESTUDO').AsInteger := Viab_Estudo.qryCadastro.FieldByName('ID_ESTUDO').AsInteger;
      ParamByName('ID_CUSTO').AsInteger := id_custo;
      Open;
      if RecordCount > 0 then
        begin
          while not EOF do
            begin
              perc := FieldByName('CUSTO_PERC').AsFloat;
              qtde := FieldByName('CUSTO_QTDE').AsInteger;
              inicio := FieldByName('CUSTO_INICIO').AsInteger;
              if qtde < 1  then qtde := 1;
              if inicio < 0  then qtde := 0;
              for mes := inicio to (inicio + qtde - 1) do
                begin
                Fluxo_Fin[id_custo,mes].valor := Fluxo_Fin[id_custo,mes].valor + Custo_Valor * perc / 100 / qtde;
                tamanhoFF := MAX(tamanhoFF, mes);
                end;
              Next;
            end
        end
       else
        Fluxo_Fin[id_custo,0].valor := Custo_Valor;
    end;
end;

procedure Estudo_Monta;
var
  I, I_mes, J, mesyy, mes_entrega,
  tam_Custos, id_curva, id_agrup, constru_inicio, mesy, anoy,
  Produ_inicio, Produ_fim  : Integer;

  simu_mes : Integer;

  mesx, anox : String;

  Itotal, Ftotal, Valor_constru,
  Produ_Total_Vendas, Produ_Limite_Vendas, Produ_Total_Financ,
  Produ_Vendas_Acum, Produ_Curva_Acum, Produ_parcela,
  Produ_Saldo, Produ_Taxa, Produ_Repasse, Adm_Custo_m2, Adm_Custo_Adm,
  CG_taxa, CG_Receitas, CG_Custos, CG_Produ_Rec, CG_Produ_Desemb,
  CG_Produ_Juros, CG_CapGiro_Saldo, CG_Disponib, CG_Fluxo_Saldo,
  CG_CapGiro_Aporte, CG_CapGiro_Desemb, CG_CapGiro_Juros : Real;

  qr : TZQuery;
begin
  tamanhoFF := 0;
  {

    Fluxo_Fin[Item, tamMeses]
    Fluxo_Fin[I,J].mey := 0;
        Fluxo_Fin[I,J].mex := '';
        Fluxo_Fin[I,J].valor := 0;
        Fluxo_Fin[I,J].juros := 0;
        Fluxo_Fin[I,J].vp := 0;
        Fluxo_Fin[I,J].curva := 0;
        Fluxo_Fin[I,J].area := 0;
        Fluxo_Fin[I,J].custo_m2 := 0;

     1 - Parcelas
     2 - Custo Construcao
     3 - Projetos
     4 - Tx Administracao
     5 - Assit Tecnica
     6 - Marketing
     7 - Corretagem Unidades
     8 - Impostos
     9 - Terr ITBI
    10 - Terr Desembolso
    11 - Ter Corretagem
    12 - Índices Construcao / Solo Criado
    13 - Despesas Diversas

    21 - Fin Prod - Receita
    22 - Fin Prod - Desembolso
    23 - Fin Prod - Juros

    31 - Receitas
    32 - Custos
    33 - Produ - Rec
    34 - Produ - Desemb
    35 - Produ - Juros
    36 - CapGiro - Juros
    37 - Disponibilidade
    38 - CapGiro - Desemb
    39 - CapGiro - Aporte
    40 - CapGiro - Saldo
    41 - Fluxo Saldo
  }
  qr := DM.getQuery;

  //acha o tamanho do Fluxo

  // Periodo de construcao + financiamento + Chaves

  mes_entrega := (VB_Inicio_Construcao + VB_Tempo_Construcao - 1);
  tam_Construcao := mes_entrega + 59;   //60 - 1 da assist tecnica
  tam_Chaves := tam_Construcao + VB_Cha_Apos;
  //if VB_fin_inicio_ck = 1 then tam_financ := (VB_Fin_Qtde + VB_Fin_Apos - 1);
  tam_Fluxo_Fin := MAX(tam_Construcao,tam_Chaves);
  tam_Fluxo_Fin := MAX(tam_Fluxo_Fin,tam_Financ);

  // Parametros de Vendas

  tam_Financ := 0;
  with Viab_ParamVendas.qryCadastro do
    begin
      First;
      while not EOF do
        begin
          tam_Financ := MAX(tam_Financ,(FieldByName('fin_parc_qtde').AsInteger +
                                                  FieldByName('fin_parc_apos').AsInteger) - 1);
          tam_Financ := MAX(tam_Financ,(FieldByName('fin_ref_qtde').AsInteger +
                                                  FieldByName('fin_ref_interv').AsInteger) - 1);
          Next;
        end;
    end;
  tam_Financ := tam_Financ + 1;
  tam_Fluxo_Fin := MAX(tam_Fluxo_Fin,tam_Financ);

  // Velocidade

  tam_Velocidade := 0;
  with Viab_Veloc.qryCadastro do
    begin
      tam_Velocidade := 0;
      First;
      while not EOF do
        begin
          if (FieldByName('veloc_qtde').AsInteger +
              FieldByName('veloc_inicio').AsInteger - 1) > mes_entrega then
            begin
              tam_Velocidade := MAX(tam_Velocidade,(FieldByName('veloc_qtde').AsInteger +
                                                FieldByName('veloc_inicio').AsInteger) +
                                                tam_Financ - 1);
            end
          else
            begin
              tam_Velocidade := MAX(tam_Velocidade,(mes_entrega + tam_Financ - 1));
            end;

          tam_Velocidade := MAX(tam_Velocidade,(FieldByName('veloc_qtde').AsInteger +
                                                FieldByName('veloc_inicio').AsInteger) +
                                                tam_Financ - 1);
          Next;
        end;
    end;

  tam_velocidade := tam_velocidade + 1;
  tam_Fluxo_Fin := MAX(tam_Fluxo_Fin,tam_Velocidade);

  // Curvas

  tam_Curvas := 0;
  with Viab_Constru.qryCadastro do
    begin
      tam_Curvas := 0;
      First;
      while not EOF do
        begin
          id_curva := FieldByName('id_Curva').AsInteger;
          constru_inicio := FieldByName('CONSTRU_INICIO').AsInteger;
          with Viab_Estudo.qryAuxiliar do
            begin
              Close;
              SQL.Clear;
              SQL.Add('Select * from VIAB_CURVAS_MESES where ID_CURVA = :ID_CURVA');
              ParamByName('ID_CURVA').AsInteger := id_curva;
              Open;
              tam_Curvas := MAX(tam_Curvas,(RecordCount + constru_inicio - 1));
            end;
          Next;
        end;
    end;

  if tam_Curvas < 0 then tam_Curvas := 0;

  tam_Fluxo_Fin := MAX(tam_Fluxo_Fin,tam_Curvas);

  // Custos

  tam_Custos := 0;
  with Viab_Distribuicao.qryCadastro do
  begin
    First;
    while not EOF do
      begin
        tam_Custos := MAX(tam_Custos,(FieldByName('Custo_qtde').AsInteger + FieldByName('Custo_inicio').AsInteger) - 1);
        Next;
      end;
  end;
  tam_Custos := tam_Custos + 1;

  tam_Fluxo_Fin := MAX(tam_Fluxo_Fin,tam_Custos);
  tam_Fluxo_Fin := MAX(tam_Fluxo_Fin,(tam_Construcao + VB_Financ_Carencia + VB_Financ_Parcelas + 1));
  tam_Fluxo_Fin := tam_Fluxo_Fin + 1;

  FillChar(Fluxo_Fin, SizeOf(Fluxo_Fin), #0);
  SetLength(Fluxo_Fin,46,tam_Fluxo_Fin);

  for I := 0 to 45 do
    for J := 0 to (tam_Fluxo_Fin - 1) do
      begin
        Fluxo_Fin[I,J].mey := 0;
        Fluxo_Fin[I,J].mex := '';
        Fluxo_Fin[I,J].valor := 0;
        Fluxo_Fin[I,J].juros := 0;
        Fluxo_Fin[I,J].vp := 0;
        Fluxo_Fin[I,J].curva := 0;
        Fluxo_Fin[I,J].area := 0;
        Fluxo_Fin[I,J].custo_m2 := 0;
      end;

  // Inclui mex

  for J := 0 to (tam_Fluxo_Fin - 1) do
    begin
      Fluxo_Fin[0,J].mex := Mex(VB_Dt_Base,J,1);
      Fluxo_Fin[0,J].mey := Mes_mais(Zero(Copy(VB_Dt_Base,4,4) + Copy(VB_Dt_Base,1,2)),J);
    end;

  // Valor das Vendas do Mes

  with Viab_Veloc.qryCadastro do
    begin
      First;
      while not EOF do
        begin
          Viab_Estudo.CDS_Agrupamento.Trazer_Valores(FieldByName('AGRUPAMENTO').AsInteger);
          Fvalor := Viab_Estudo.CDS_Agrupamento.valor *
                    FieldByName('VELOC_PERC').AsFloat / 100;

//          Viab_Estudo.CDS_Agrupamento.valor := Rec_Liq * FieldByName('VELOC_PERC').AsFloat / 100;

          with qr do
            begin
              Close;
              SQL.Clear;
              SQL.Add('select * from VIAB_PARAMVENDAS where ID_PARAMVENDAS = :ID_PARAMVENDAS');
              ParamByName('ID_PARAMVENDAS').AsInteger := Viab_Veloc.qryCadastro.FieldByName('ID_PARAMVENDAS').AsInteger;
              Open;
              VB_ato_Perc := FieldByName('ATO_PERC').AsFloat;
              VB_ato_Qtde := FieldByName('ATO_QTDE').AsInteger;
              VB_parc_Perc := FieldByName('PARC_PERC').AsFloat;
              VB_parc_Qtde := FieldByName('PARC_QTDE').AsInteger;
              VB_parc_Apos := FieldByName('PARC_APOS').AsInteger;
              VB_ref_Perc := FieldByName('REF_PERC').AsFloat;
              VB_ref_Qtde := FieldByName('REF_QTDE').AsInteger;
              VB_ref_Interv := FieldByName('REF_INTERV').AsInteger;
              VB_cha_Perc := FieldByName('CHA_PERC').AsFloat;
              VB_cha_Apos := FieldByName('CHA_APOS').AsInteger;
              VB_fin_Parc_Perc := FieldByName('FIN_PARC_PERC').AsFloat;
              VB_fin_Parc_Qtde := FieldByName('FIN_PARC_QTDE').AsInteger;
              VB_fin_Parc_Apos := FieldByName('FIN_PARC_APOS').AsInteger;
              VB_fin_Ref_Perc := FieldByName('FIN_REF_PERC').AsFloat;
              VB_fin_Ref_Qtde := FieldByName('FIN_REF_QTDE').AsInteger;
              VB_fin_Ref_Interv := FieldByName('FIN_REF_INTERV').AsInteger;
            end;

//          if FieldByName('VELOC_QTDE').AsInteger > 0 then
//            Valor_Mes := Rec_Liq * FieldByName('VELOC_PERC').AsFloat /
//                         FieldByName('VELOC_QTDE').AsInteger / 100;

          if FieldByName('VELOC_QTDE').AsInteger > 0 then
            begin
            Valor_Mes := Viab_Estudo.CDS_Agrupamento.valor * FieldByName('VELOC_PERC').AsFloat /
                         FieldByName('VELOC_QTDE').AsInteger / 100;
//                         ShowMessage(formatFloat('#,0.00', Viab_Estudo.CDS_Agrupamento.valor) + ' - ' +
//                                     formatFloat('#,0.00', FieldByName('VELOC_PERC').AsFloat) + ' - ' +
//                                     inttostr(FieldByName('VELOC_QTDE').AsInteger));
            end;

          for mesy := FieldByName('VELOC_INICIO').AsInteger to
                     (FieldByName('VELOC_INICIO').AsInteger +
                      FieldByName('VELOC_QTDE').AsInteger - 1) do
            begin
              Fluxo_Fin[0,mesy].valor := Fluxo_Fin[0,mesy].valor + Valor_Mes;
              Distribui_Receitas(mesy, Valor_Mes);
            end;
          Next;
        end;
    end;

  // Construção  (2)

  with Viab_Constru.qryCadastro do
    begin
      tam_Curvas := 0;
      First;
      while not EOF do
        begin
          id_curva := FieldByName('id_Curva').AsInteger;
          Valor_Constru := Area_Construcao *
                           FieldByName('CONSTRU_PERC').AsFloat *
                           FieldByName('CUSTO_M2').AsFloat / 100;

          constru_inicio := FieldByName('CONSTRU_INICIO').AsInteger;
          with Viab_Estudo.qryAuxiliar do
            begin
              Close;
              SQL.Clear;
              SQL.Add('Select * from VIAB_CURVAS_MESES where ID_CURVA = :ID_CURVA order by CURVA_MES');
              ParamByName('ID_CURVA').AsInteger := ID_CURVA;
              Open;
              First;
              while not EOF do
                begin
                  Fvalor := Valor_Constru * FieldByName('CURVA_PERC').AsFloat / 100;
                  mesy := FieldByName('CURVA_MES').AsInteger;
                  mesy := constru_inicio + mesy;
                  if mesy < 0 then mesy := 0;

                  Fluxo_Fin[2,mesy].valor := Fvalor;
                  Fluxo_Fin[0,mesy].curva := Fluxo_Fin[0,mesy].curva +
                                             FieldByName('CURVA_PERC').AsFloat; // Monta para Fin Produ
                  tamanhoFF := MAX(tamanhoFF, mesy);
                  Next;
                end;
            end;
          Next;
        end;
    end;

  // Projetos / Aprovação  (3)

  Custo_Valor := VB_CU_Projetos;
  id_custo := 3;
  Inclui_Custo;

  // Taxa de Administração (4)

  vViab_Soma_Area_Admin :=  TViab_Soma_Area_Admin.Create;
  vViab_Soma_Area_Admin.Montar(IdEstudo);

  id_custo := 4;

  if VB_Tx_Adm_Area_Constr_ck > 0 then
    begin
      Adm_Custo_Adm := 300000;

      for mesy := 0 to (VB_Inicio_Construcao + VB_Tempo_Construcao - 1) do
        begin
          for I := 0 to Length(vViab_Soma_Area_Admin.periodo[0].meses) - 1 do
            begin
              if vViab_Soma_Area_Admin.periodo[0].meses[I].mesy = IntToStr(Fluxo_Fin[0,mesy].mey) then
                begin
                  // get vl_m2
                  if vViab_Soma_Area_Admin.area_total > 0 then
                    vViab_Soma_Area_Admin.vl_m2 := Adm_Custo_Adm / vViab_Soma_Area_Admin.periodo[0].meses[I].area
                  else
                    vViab_Soma_Area_Admin.vl_m2 := 0;
                  // get vl_mes
                  vViab_Soma_Area_Admin.vl_mes := vViab_Soma_Area_Admin.vl_m2 * Areal_Total;

                  Fluxo_Fin[id_custo,mesy].valor := vViab_Soma_Area_Admin.vl_mes;

                  Fluxo_Fin[id_custo,mesy].area := vViab_Soma_Area_Admin.periodo[0].meses[I].area;

                  Fluxo_Fin[id_custo,mesy].custo_m2 := vViab_Soma_Area_Admin.vl_m2;
                  Break;
                end;
            end;
        end;
    end
  else
    begin
      if VB_Tempo_Construcao > 0 then
        Custo_Valor := Round(VB_Perc_Tx_Adm * Custo_Construcao / VB_Tempo_Construcao) / 100
      else Custo_Valor := 0;
      if VB_Tempo_Construcao > 0 then
        Adm_Custo_Adm := Round(VB_Perc_Tx_Adm * Custo_Construcao / VB_Tempo_Construcao) / 100
      else
        Adm_Custo_Adm := Round(VB_Perc_Tx_Adm * Custo_Construcao) / 100;

      for mesy := VB_Inicio_Construcao to (VB_Inicio_Construcao + VB_Tempo_Construcao - 1) do
        begin
          Fluxo_Fin[id_custo,mesy].valor := Adm_Custo_Adm;
          Fluxo_Fin[id_custo,mesy].area := 0;
          Fluxo_Fin[id_custo,mesy].custo_m2 := 0;
          tamanhoFF := MAX(tamanhoFF, mesy);
        end;
    end;



  

  {id := Viab_Estudo.qryCadastro.FieldByName('ID_VIAB_EMPREEND').AsInteger;



 { //showmessage(floattostr(Calc_Custo_Adm(300000,Area_Real_Final)));  // Calc_Custo_Adm(0);
  Aco_Custo_Adm.qryCadastro.Last;
  Adm_Custo_Adm := Aco_Custo_Adm.qryCadastro.FieldByName('VALOR').AsFloat;

  for mesy := 0 to (VB_Inicio_Construcao + VB_Tempo_Construcao - 1) do
    begin
      for I := 0 to Length(Custo_Adm) - 1 do
        begin
          if Custo_Adm[I].mes = Fluxo_Fin[0,mesy].mey then
            begin
              if Custo_Adm[I].area > 1 then
                Adm_Custo_m2 := Adm_Custo_Adm / Custo_Adm[I].area
              else
                Adm_Custo_m2 := Adm_Custo_Adm;

            Fluxo_Fin[id_custo,mesy].valor := Fluxo_Fin[id_custo,mesy].valor +
                                              (Adm_Custo_m2 * Area_Real_Final);
            Fluxo_Fin[id_custo,mesy].area := Custo_Adm[I].area;
            Fluxo_Fin[id_custo,mesy].custo_m2 := Adm_Custo_m2;

            Break;
          end;

        end;
    end;  }


  {
  Custo_Valor := VB_Perc_Tx_Adm * Custo_Construcao / 100;
  id_custo := 4;
  if VB_Tempo_Construcao > 0 then
    begin
      for mesy := VB_Inicio_Construcao to (VB_Inicio_Construcao + VB_Tempo_Construcao - 1) do
          Fluxo_Fin[id_custo,mesy].valor := Fluxo_Fin[id_custo,mesy].valor + (Custo_Valor / VB_Tempo_Construcao);
    end
  else
      Fluxo_Fin[id_custo,0].valor := Fluxo_Fin[id_custo,0].valor + Custo_Valor;
  }

  // Assistência Técnica (5)

  Custo_Valor := Round(VB_Perc_Assistencia * Custo_Construcao / 60) / 100;
  id_custo := 5;
      for mesy := (VB_Inicio_Construcao + VB_Tempo_Construcao) to
                  (VB_Inicio_Construcao + VB_Tempo_Construcao + 59) do
                  Fluxo_Fin[id_custo,mesy].valor := Fluxo_Fin[id_custo,mesy].valor + Custo_Valor;

  // Marketing  (6)

  Custo_Valor := VB_Perc_Marketing * Rec_Liq / 100;
  id_custo := 6;
  Inclui_Custo;

  // Corretagem (7)
  // Junto com a Receita (ATO) (1)

  // Impostos Federais(8)

  for mesy := 0 to Length(Fluxo_Fin[1]) - 1 do
    begin
      Fluxo_Fin[8,mesy + 1].valor := Fluxo_Fin[8,mesy + 1].valor +
      Round(Fluxo_Fin[1,mesy].valor * VB_Perc_Impostos) / 100;
//      Fluxo_Fin[8,mesy + 1].juros := Fluxo_Fin[8,mesy + 1].juros +
//      Round(Fluxo_Fin[1,mesy].juros * VB_Perc_Impostos) / 100;
    end;

  // Terreno (ITBI)  (9)

  Custo_Valor := VB_Perc_ITBI * VB_Terreno_Valor_ITBI / 100;
  id_custo := 9;
  Inclui_Custo;

  // Terreno (Desembolso Líquido)  (10)

  Custo_Valor := (VB_CU_Terreno_Valor - VB_Terreneiro_Invest);
  id_custo := 10;
  Inclui_Custo;

  // Terreno (Corretagem)  (11)

  Custo_Valor := VB_CU_Terreno_Cor;
  id_custo := 11;
  Inclui_Custo;

  // Índices Construção / Solo Criado  (12)

  Custo_Valor := VB_CU_Indices;
  id_custo := 12;
  Inclui_Custo;

  // Despesas Diversas  (13)

  Custo_Valor := VB_Perc_Despesas * Rec_Liq / 100;
  id_custo := 13;
  Inclui_Custo;

  // Financiamento a Procução 21, 22, 23


  if VB_Tx_Financ_Producao_ck = 0 then
    begin
      // Financ_Receita (21)
      for J := 0 to (Length(Fluxo_Fin[0]) - 1) do
        Produ_Total_Vendas := Produ_Total_Vendas + Fluxo_Fin[0,J].valor;

      if not (VB_Financ_Perc_Vendido > 0) then
           Produ_Limite_Vendas := Produ_Total_Vendas
      else Produ_Limite_Vendas := Produ_Total_Vendas * VB_Financ_Perc_Vendido / 100;

      if not (VB_Financ_Perc_Financiado > 0) then
           Produ_Total_Financ := 0
      else Produ_Total_Financ := Custo_construcao * VB_Financ_Perc_Financiado / 100;

      Produ_Vendas_Acum := 0;
      Produ_Curva_Acum := 0;
      Flag := False;
      for J := 0 to (Length(Fluxo_Fin[0]) - 1) do
        begin
          Produ_Repasse := Produ_Repasse + (Produ_Total_Financ * Fluxo_Fin[0,J].curva / 100);
          Produ_Vendas_Acum := Produ_Vendas_Acum + Fluxo_Fin[0,J].valor;
          Produ_Curva_Acum := Produ_Curva_Acum + Fluxo_Fin[0,J].curva;

          if (Produ_Vendas_Acum >= Produ_Limite_Vendas) or
             (Produ_Curva_Acum >= VB_Financ_Perc_Construido) then
              begin
                if (VB_Inicio_Construcao + VB_Tempo_Construcao - 1) >= J then
                  begin
                    Fluxo_Fin[21,J].valor := Fluxo_Fin[21,J].valor + Produ_Repasse;
                    Produ_Repasse := 0;
                  end;
//                  Fluxo_Fin[21,J].valor := Fluxo_Fin[21,J].valor + Produ_Repasse;
//                    Produ_Repasse := 0;
              end;
        end;

      // Financ_Desembolso (22)

//      Produ_Total_Financ := 0;
      for J := 0 to (Length(Fluxo_Fin[21]) - 1) do
        Produ_Total_Financ := Produ_Total_Financ + Fluxo_Fin[21,J].valor;


      Produ_inicio := (VB_Inicio_Construcao + VB_Tempo_Construcao + VB_Financ_Carencia - 1);
      Produ_fim := Produ_inicio + VB_Financ_Parcelas - 1;
      if VB_Financ_Parcelas > 0 then
        Produ_parcela := Produ_Total_Financ / VB_Financ_Parcelas
      else
        Produ_parcela := Produ_Total_Financ;

      for J := Produ_inicio to Produ_fim do
          Fluxo_Fin[22,J].valor := Fluxo_Fin[22,J].valor + Produ_parcela;

      // Financ_Juros (23)

      Produ_Saldo := 0;
      Produ_Taxa := Tx_AnoToMes(VB_Tx_Financ_Producao) / 100;

      for J := 0 to (Length(Fluxo_Fin[21]) - 1) do
        begin
          Produ_Saldo := Produ_Saldo + Fluxo_Fin[21,J].valor - Fluxo_Fin[22,J].valor;
          if Produ_Saldo > 0 then Fluxo_Fin[23,J + 1].valor := Produ_Saldo * Produ_Taxa;
        end;

    end;

    // Arredondamento

    for I := 0 to 23 do
      for J := 0 to (Length(Fluxo_Fin[21]) - 1) do
        Fluxo_Fin[I,J].valor := Round(Fluxo_Fin[I,J].valor * 100) / 100;

    // Capital de Giro 31 = Aporte, 32 = Desembolso, 33 = Juros, 34 = Saldo
    // 41 = Disponibilidade, 42 = Saldo do Mes

    if VB_Tx_Cap_Giro_ck = 0 then
      begin
        // Capital de Giro 31 a 41

        CG_taxa := Tx_AnoToMes(VB_Tx_Cap_Giro) / 100;
        CG_Receitas := 0;
        CG_Custos := 0;
        CG_Produ_Rec := 0;
        CG_Produ_Desemb := 0;
        CG_Produ_Juros := 0;
        CG_CapGiro_Aporte := 0;
        CG_CapGiro_Desemb := 0;
        CG_CapGiro_Juros := 0;
        CG_CapGiro_Saldo := 0;
        CG_Disponib := 0;
        CG_Fluxo_Saldo := 0;

        if VB_Tx_Cap_Giro_ck = 0 then
          begin
            for J := 0 to (Length(Fluxo_Fin[31]) - 1) do
              begin
                CG_Receitas := Fluxo_Fin[1,J].valor + Fluxo_Fin[0,J].juros;

                CG_Custos := fluxo_fin[2,J].valor;
                if VB_CU_Projetos_ck = 0 then CG_Custos := CG_Custos + Fluxo_fin[3,J].valor;
                if VB_Perc_Tx_Adm_ck = 0 then CG_Custos := CG_Custos + Fluxo_fin[4,J].valor;
                if VB_Perc_Assistencia_ck = 0 then CG_Custos := CG_Custos + Fluxo_fin[5,J].valor;
                if VB_Perc_Marketing_ck = 0 then CG_Custos := CG_Custos + Fluxo_fin[6,J].valor;
                if VB_Perc_Corretagem_ck = 0 then CG_Custos := CG_Custos + Fluxo_fin[7,J].valor;
                if VB_Perc_Impostos_ck = 0 then CG_Custos := CG_Custos + Fluxo_fin[8,J].valor;
                if VB_Perc_ITBI_ck = 0 then CG_Custos := CG_Custos + Fluxo_fin[9,J].valor;
                if VB_CU_Terreno_Desemb_ck  = 0 then CG_Custos := CG_Custos + Fluxo_fin[10,J].valor;
                if VB_CU_Terreno_Cor_ck = 0 then CG_Custos := CG_Custos + Fluxo_fin[11,J].valor;
                if VB_CU_Indices_ck = 0 then CG_Custos := CG_Custos + Fluxo_fin[12,J].valor;
                if VB_Perc_Despesas_ck = 0 then CG_Custos := CG_Custos + Fluxo_fin[13,J].valor;

                CG_Produ_Rec := Fluxo_fin[21,J].valor;
                CG_Produ_Desemb := Fluxo_fin[22,J].valor;
                CG_Produ_Juros := Fluxo_fin[23,J].valor;

                CG_Disponib := CG_Receitas - CG_Custos +
                               CG_Produ_Rec - CG_Produ_Desemb - CG_Produ_Juros -
                               CG_CapGiro_Juros;

                if CG_Disponib < 0 then
                  begin
                    CG_CapGiro_Aporte := CG_Fluxo_Saldo + CG_Disponib;
                    if CG_CapGiro_Aporte < 0 then CG_CapGiro_Aporte := (CG_CapGiro_Aporte * -1)
                    else CG_CapGiro_Aporte := 0;

                  end;
                if CG_Disponib > 0 then
                  begin
                    CG_CapGiro_Desemb := 0;
                    if not ((CG_Disponib + CG_Fluxo_Saldo) < CG_CapGiro_Saldo) then
                        CG_CapGiro_Desemb := CG_CapGiro_Saldo
                    else CG_CapGiro_Desemb := CG_Disponib;
                  end;

                CG_CapGiro_Saldo := CG_CapGiro_Saldo + CG_CapGiro_Aporte - CG_CapGiro_Desemb;
                CG_Fluxo_Saldo := CG_Fluxo_Saldo + CG_Disponib + CG_CapGiro_Aporte - CG_CapGiro_Desemb;



                Fluxo_Fin[31,J].valor := CG_Receitas;
                Fluxo_Fin[32,J].valor := CG_Custos;
                Fluxo_Fin[33,J].valor := CG_Produ_Rec;
                Fluxo_Fin[34,J].valor := CG_Produ_Desemb;
                Fluxo_Fin[35,J].valor := CG_Produ_Juros;
                Fluxo_Fin[36,J].valor := CG_CapGiro_Juros;
                Fluxo_Fin[37,J].valor := CG_Disponib;
                Fluxo_Fin[38,J].valor := CG_CapGiro_Desemb;
                Fluxo_Fin[39,J].valor := CG_CapGiro_Aporte;

//                if idEstudo = 33 then
//                  if J = 0 then
//                    begin
//                      CG_CapGiro_Juros := 0;
//                      CG_CapGiro_Saldo := 0;
//                    end;

                Fluxo_Fin[40,J].valor := CG_CapGiro_Saldo;
                Fluxo_Fin[41,J].valor := CG_Fluxo_Saldo;

                CG_CapGiro_Juros := Round(CG_CapGiro_Saldo * CG_taxa * 100)/100;

                CG_CapGiro_Aporte := 0;
                CG_CapGiro_Desemb := 0;
              end;
          end;
      end;

    // Valores a VP

    vp_taxa := Tx_AnoToMes(VB_Tx_VP);
    for I := 1 to 14 do
      for J := 0 to (tam_Fluxo_Fin - 1) do
        begin
          //vp_potencia := Potencia((1 + (vp_taxa / 100)),J);
          //vp_valor_futuro := Fluxo_Fin[I,J].valor;

          {if (I = 0) and (VB_ck_fin_inicio = '1') then
            Valor_Futuro := XX_Fluxo_Fin[I,J] + XX_Fluxo_Fin_JR[I,J];   //vp com juros cliente}

          simu_mes := J - Round(VB_Tx_Securitizacao);

          if VB_Tx_Securitizacao > 0 then
            begin
              if J <= VB_Tx_Securitizacao then
                Fluxo_Fin[I,J].vp := Fluxo_Fin[I,J].valor
              else
                Fluxo_Fin[I,J].vp := Round(Fluxo_Fin[I,J].valor * 100 / Potencia((1 + (vp_taxa / 100)),simu_mes)) /100;
            end
          else
            if VB_ck_vpcomjuros > 0 then
              Fluxo_Fin[I,J].vp := Round((Fluxo_Fin[I,J].valor + Fluxo_Fin[I,J].juros) * 100 / Potencia((1 + (vp_taxa / 100)),J)) /100
            else
              Fluxo_Fin[I,J].vp := Round(Fluxo_Fin[I,J].valor * 100 / Potencia((1 + (vp_taxa / 100)),J)) /100;
        end;

    Resumo;
DM.freeQuery(qr);
end;

procedure Resumo;
var
  I, J : Integer;
begin

    for I := 1 to 40 do
      begin
        Fluxo_Res[I].vp := 0;
        Fluxo_Res[I].atual := 0;
        Fluxo_Res[I].juros := 0;
      end;

    for I := 1 to 41 do
      for J := 0 to Length(Fluxo_Fin[0]) - 1 do
        begin
          Fluxo_Res[I].vp := Fluxo_Res[I].vp + Fluxo_Fin[I,J].vp;
          Fluxo_Res[I].atual := Fluxo_Res[I].atual + Fluxo_Fin[I,J].valor;
          Fluxo_Res[I].juros := Fluxo_Res[I].juros + Fluxo_Fin[I,J].juros;
        end;

      for I := 10 to 90 do
        begin
          Rel_Res[I].vp := 0;
          Rel_Res[I].atual := 0;
          Rel_Res[I].juros := 0;
        end;

      Rel_Res[11].vp := Fluxo_Res[1].VP;

      Rel_Res[21].vp := Fluxo_Res[2].VP;
      Rel_Res[22].vp := Fluxo_Res[3].VP;
      Rel_Res[23].vp := Fluxo_Res[4].VP;
      Rel_Res[24].vp := Fluxo_Res[5].VP;

      Rel_Res[31].vp := Fluxo_Res[6].VP;
      Rel_Res[32].vp := Fluxo_Res[7].VP;
      Rel_Res[33].vp := Fluxo_Res[8].VP;

      Rel_Res[41].vp := Fluxo_Res[9].VP;
      Rel_Res[42].vp := Fluxo_Res[10].VP;
      Rel_Res[43].vp := Fluxo_Res[11].VP;
      Rel_Res[44].vp := Fluxo_Res[12].VP;

      //Rel_Res[51].vp := Fluxo_Res[12].VP;
      Rel_Res[51].vp := Fluxo_Res[13].VP;
      //Rel_Res[52].vp := Fluxo_Res[14].VP;

      Rel_Res[61].vp := Fluxo_Res[21].VP;
      Rel_Res[62].vp := Fluxo_Res[23].VP;
      Rel_Res[63].vp := Fluxo_Res[39].VP;
      Rel_Res[64].vp := Fluxo_Res[36].VP;

      Fvalor := 0;
      for I := 21 to 59 do Fvalor := Fvalor + Rel_Res[I].VP;
      Fvalor := Fvalor + Rel_Res[62].VP + Rel_Res[64].VP;
      Rel_Res[70].vp := Fvalor;
      Rel_Res[80].vp := (Rel_Res[11].VP - Fvalor);
      if Rel_Res[11].VP > 0 then
          Rel_Res[90].vp := (Rel_Res[11].VP - Fvalor) / (Rel_Res[11].VP) * 100
      else
          Rel_Res[90].vp := 0;

      //---

      Rel_Res[11].atual := Fluxo_Res[1].atual;

      Rel_Res[21].atual := Fluxo_Res[2].atual;
      Rel_Res[22].atual := Fluxo_Res[3].atual;
      Rel_Res[23].atual := Fluxo_Res[4].atual;
      Rel_Res[24].atual := Fluxo_Res[5].atual;

      Rel_Res[31].atual := Fluxo_Res[6].atual;
      Rel_Res[32].atual := Fluxo_Res[7].atual;
      Rel_Res[33].atual := Fluxo_Res[8].atual;

      Rel_Res[41].atual := Fluxo_Res[9].atual;
      Rel_Res[42].atual := Fluxo_Res[10].atual;
      Rel_Res[43].atual := Fluxo_Res[11].atual;
      Rel_Res[44].atual := Fluxo_Res[12].atual;

      //Rel_Res[51].atual := Fluxo_Res[12].atual;
      Rel_Res[51].atual := Fluxo_Res[13].atual;
      Rel_Res[52].atual := Fluxo_Res[14].atual;

      Rel_Res[61].atual := Fluxo_Res[21].atual;
      Rel_Res[62].atual := Fluxo_Res[23].atual;
      Rel_Res[63].atual := Fluxo_Res[39].atual;
      Rel_Res[64].atual := Fluxo_Res[36].atual;

      Fvalor := 0;
      for I := 21 to 59 do Fvalor := Fvalor + Rel_Res[I].atual;
      Fvalor := Fvalor + Rel_Res[62].atual + Rel_Res[64].atual;

      Rel_Res[70].atual := Fvalor;
      Rel_Res[80].atual := (Rel_Res[11].atual - Fvalor);
      if Rel_Res[11].atual > 0 then
          Rel_Res[90].atual := (Rel_Res[11].atual - Fvalor) / Rel_Res[11].atual * 100
      else
          Rel_Res[90].atual := 0;

      //---

      Rel_Res[11].juros := Fluxo_Res[1].juros;
      Rel_Res[33].juros := Fluxo_Res[8].juros;

      Fvalor := 0;
      for I := 21 to 59 do Fvalor := Fvalor + Rel_Res[I].atual;
      Fvalor := Fvalor + Rel_Res[62].atual + Rel_Res[64].atual + Rel_Res[33].juros;

      Rel_Res[70].juros := Fvalor;
      Rel_Res[80].juros := (Rel_Res[11].atual + Rel_Res[11].juros) - Fvalor;
      if (Rel_Res[11].atual + Rel_Res[11].juros) > 0 then
          Rel_Res[90].juros := (Rel_Res[11].atual + Rel_Res[11].juros - Fvalor) / (Rel_Res[11].atual + Rel_Res[11].juros) * 100
      else
          Rel_Res[90].juros := 0;
  end;

function Mes_mais(data, mais : Integer) : Integer;
var
  I, mes, ano : Integer;
begin
  mes := data MOD 100;
  ano := data DIV 100;
  for I := 1 to mais do
    begin
      mes := mes + 1;
      if mes > 12 then
        begin
          mes := 1;
          ano := ano +1;
        end;
    end;
  Result := StrToInt(IntToStr(ano) + Copy(IntToStr(mes + 100),2,2));
  if not Result > 0 then Result := 0;
end;

procedure Valor_Agrupamento(id_agrup : Integer);
var
  Itotal : Real;
begin
  with Viab_Estudo.qryAuxiliar do
    begin
      Close;
      SQL.Clear;
      sql.Add('select * from VIAB_CONFIG where AGRUPAMENTO = :AGRUPAMENTO');
      ParamByName('AGRUPAMENTO').AsInteger := id_agrup;
      Open;
      First;
      Valor_Mes := 0;
      while not EOF do
        begin
          Itotal := FieldByName('CONFIG_QTDE_TOTAL').AsFloat -
                      FieldByName('CONFIG_QTDE_PERMU').AsFloat -
                      FieldByName('CONFIG_QTDE_IMOB').AsFloat;
          if FieldByName('CONFIG_FECHADO').AsInteger = 1 then
             Valor_Mes := Valor_Mes + (Itotal * FieldByName('CONFIG_VALOR_M2').AsFloat)
          else
            if VB_Tipo_Preco_Venda = 1 then
               Valor_Mes := Valor_Mes + (Itotal * FieldByName('CONFIG_AREA_REAL').AsFloat * FieldByName('CONFIG_VALOR_M2').AsFloat)
            else
               Valor_Mes := Valor_Mes + (Itotal * FieldByName('CONFIG_AREA_PRIV').AsFloat * FieldByName('CONFIG_VALOR_M2').AsFloat);
          Next;
        end;
    end;
end;

procedure Distribui_Receitas(I_mes : Integer; valorMes : Real);
var
  II, J, mesyy, ENTREGA, C_INI, C_FIM, C_QTDE, flag_CORR,
  REF_mm, qt_juros : Integer;

  valor_ATO, valor_CORR, valor_ATOACUM, valorParcela,
  valor_PARC, valor_REF, valor_CHA, valor_FIN : Real;

begin
  if VB_Ato_Qtde = 0 then VB_Ato_Qtde := 1;
  if VB_Parc_Qtde = 0 then VB_Parc_Qtde := 1;
  if VB_Ref_Qtde = 0 then VB_Ref_Qtde := 1;
  if VB_Fin_Parc_Qtde = 0 then VB_Fin_Parc_Qtde := 1;
  if VB_Fin_Ref_Qtde = 0 then VB_Fin_Ref_Qtde := 1;

  ENTREGA := VB_Inicio_Construcao + VB_Tempo_Construcao - 1;
  if I_mes < ENTREGA then
    begin
      // Ato ---------------------------------------------------------------
      C_INI := I_mes;
      C_FIM := C_INI + VB_Ato_Qtde - 1;
      if C_FIM > ENTREGA then C_FIM := ENTREGA;
      if C_INI > C_FIM then C_INI := C_FIM;
      C_QTDE := C_FIM - C_INI + 1;
      valor_ATO := valorMes * VB_Ato_Perc / 100 / C_QTDE;
      valor_CORR := valorMes * VB_Perc_Corretagem / 100;
      valor_ATOACUM := 0;
      flag_CORR := 0;
      for mesyy := C_INI to C_FIM do
        begin
          Fluxo_Fin[1,mesyy].valor := Fluxo_Fin[1,mesyy].valor + valor_ATO;
          tamanhoFF := MAX(tamanhoFF, mesyy);
          valor_ATOACUM := valor_ATOACUM + valor_ATO;
          if (valor_ATOACUM > valor_CORR) and (flag_CORR=0) then
            begin
              Fluxo_Fin[7,mesyy].valor := Fluxo_Fin[7,mesyy].valor + valor_CORR;
              flag_CORR := 1;
            end;
        end;

      // Parcelas ----------------------------------------------------------
      C_INI := I_mes + VB_Parc_Apos;
      C_FIM := C_INI + VB_Parc_Qtde - 1;
      if C_FIM > ENTREGA then C_FIM := ENTREGA;
      if C_INI > C_FIM then C_INI := C_FIM;
      C_QTDE := C_FIM - C_INI + 1;
      valor_PARC := valorMes * VB_Parc_Perc / 100 / C_QTDE;
      for mesyy := C_INI to C_FIM do
        begin
           Fluxo_Fin[1,mesyy].valor := Fluxo_Fin[1,mesyy].valor + valor_PARC;
           tamanhoFF := MAX(tamanhoFF, mesyy);
        end;

      // Reforços ----------------------------------------------------------
      C_QTDE := VB_Ref_Qtde;

      if (ENTREGA - I_mes) < (C_QTDE * VB_Ref_Interv) then
        C_QTDE := MAX(1, (ENTREGA - I_mes) div VB_Ref_Interv);

      if (I_mes + (VB_Ref_Interv * C_QTDE) > ENTREGA) then
        VB_Ref_Interv := (ENTREGA - I_mes) div C_QTDE;

      valor_REF := valorMes * VB_Ref_Perc / 100 / C_QTDE;
      REF_mm := I_mes;
      for J := 1 to C_QTDE do
        begin
          REF_mm := REF_mm + VB_Ref_Interv;
          if REF_mm > ENTREGA then REF_mm := ENTREGA;
          Fluxo_Fin[1,REF_mm].valor := Fluxo_Fin[1,REF_mm].valor + valor_REF;
          tamanhoFF := MAX(tamanhoFF, REF_mm);
        end;

      // Chaves ------------------------------------------------------------
      mesyy := ENTREGA + VB_Cha_Apos;
      valor_CHA := valorMes * VB_Cha_Perc/100;
      Fluxo_Fin[1,mesyy].valor := Fluxo_Fin[1,mesyy].valor + valor_CHA;
      tamanhoFF := MAX(tamanhoFF, mesyy);

      // Financiamento -----------------------------------------------------

      if VB_Fin_Parc_Perc > 0 then
        begin
          C_INI := ENTREGA + VB_Fin_Parc_Apos;

//          if I_mes > C_INI  then
//            C_INI := I_mes;

          C_FIM := C_INI + VB_Fin_Parc_Qtde - 1;
          C_QTDE := C_FIM - C_INI + 1;
          valor_FIN := valorMes * VB_Fin_Parc_Perc / 100 / C_QTDE;
          qt_juros := 0;
          for mesyy := C_INI to C_FIM do
            begin
              qt_juros := qt_juros + 1;
              Fvalor := (valor_FIN * VB_Tx_Financ_Cliente * qt_juros / 100);

              Fluxo_Fin[1,mesyy].valor := Fluxo_Fin[1,mesyy].valor + valor_FIN;
              tamanhoFF := MAX(tamanhoFF, mesyy);

              if Fvalor > 0 then Fluxo_Fin[1,mesyy].juros := Fluxo_Fin[1,mesyy].juros + Fvalor;
//              if Fvalor > 0 then Fluxo_Fin[1,mesyy + 1].juros := Fluxo_Fin[1,mesyy + 1].juros + Fvalor;
            end;
        end;

       if VB_Fin_Ref_Perc > 0 then
        begin
          C_INI := ENTREGA + VB_Fin_Parc_Apos - 1;

          if I_mes > C_INI  then C_INI := I_mes;

          C_FIM := C_INI + (VB_Fin_Ref_Qtde * VB_Fin_Ref_Interv) - 1;
          C_QTDE := C_FIM - C_INI + 1;
          valor_FIN := valorMes * VB_Fin_Ref_Perc / 100 / VB_Fin_Ref_Qtde;
          qt_juros := 0;
          for II := 1 to VB_Fin_Ref_Qtde do
            begin
              mesyy := C_INI + (II * VB_Fin_Ref_Interv);

              qt_juros := qt_juros + 1;
              Fvalor := (valor_FIN * VB_Tx_Financ_Cliente * qt_juros / 100);

              Fluxo_Fin[1,mesyy].valor := Fluxo_Fin[1,mesyy].valor + valor_FIN;
              tamanhoFF := MAX(tamanhoFF, mesyy);

              if Fvalor > 0 then Fluxo_Fin[1,mesyy].juros := Fluxo_Fin[1,mesyy].juros + Fvalor;
//              if Fvalor > 0 then Fluxo_Fin[1,mesyy + 1].juros := Fluxo_Fin[1,mesyy + 1].juros + Fvalor;
            end;
        end;

       {
      // Financiamento -----------------------------------------------------
      if VB_fin_inicio_ck = 11 then
        begin
          C_QTDE := VB_Fin_Parc_Qtde;
          if C_QTDE > ENTREGA then C_QTDE := ENTREGA - I_mes;
          C_INI := I_Mes + VB_Fin_Parc_Apos;
          if C_INI > ENTREGA then C_INI := ENTREGA;
                 C_FIM := C_INI + VB_Fin_Parc_Qtde - 1;
          if C_FIM > ENTREGA then C_FIM := ENTREGA;
                 if C_INI > C_FIM then C_INI := C_FIM;
          valor_FIN := valorMes * VB_Fin_Parc_Perc / 100;
          if C_QTDE > 1 then valor_FIN := valor_FIN  / C_QTDE;
                 for mesyy := C_INI to C_FIM do
          Fluxo_Fin[1,mesyy].valor := Fluxo_Fin[1,mesyy].valor + valor_FIN;
                 // Financ - Reforços ----------------------------------------------------------
          C_QTDE := VB_Fin_Ref_Qtde;
          valor_REF := valorMes * VB_Fin_Ref_Perc / 100 / C_QTDE;
          REF_mm := I_mes;

          for J := 1 to C_QTDE do
            begin
              REF_mm := REF_mm + VB_Fin_Ref_Interv;
              if REF_mm > ENTREGA then REF_mm := ENTREGA;
              Fluxo_Fin[1,REF_mm].valor := Fluxo_Fin[1,REF_mm].valor + valor_REF;
            end;
        end
      else
        begin
          C_INI := ENTREGA + VB_Fin_Parc_Apos;
          C_FIM := C_INI + VB_Fin_Parc_Qtde - 1;
          C_QTDE := C_FIM - C_INI + 1;
          valor_FIN := valorMes * VB_Fin_Parc_Perc / 100 / C_QTDE;
          qt_juros := 0;
          for mesyy := C_INI to C_FIM do
            begin
              qt_juros := qt_juros + 1;
              Fvalor := (valor_FIN * VB_Tx_Financ_Cliente * qt_juros / 100);

              Fluxo_Fin[1,mesyy].valor := Fluxo_Fin[1,mesyy].valor + valor_FIN;

              if Fvalor > 0 then Fluxo_Fin[1,mesyy + 1].juros := Fluxo_Fin[1,mesyy + 1].juros + Fvalor;
            end;
//          mesyy := ENTREGA + VB_Fin_Parc_Apos;
//          Fluxo_Fin[1,mesyy].valor := Fluxo_Fin[1,mesyy].valor + (valorMes *
//                                      (VB_Fin_Parc_Perc + VB_Fin_Ref_Perc) / 100);

//          C_INI := ENTREGA + VB_Fin_Parc_Apos;
//          C_FIM := C_INI + VB_Fin_Parc_Qtde - 1;
//          C_QTDE := C_FIM - C_INI + 1;
//          valor_FIN := valorMes * VB_Fin_Parc_Perc / 100 / C_QTDE;
//          qt_juros := 0;
//          for mesyy := C_INI to C_FIM do
//            begin
//              qt_juros := qt_juros + 1;
//              Fvalor := (valor_FIN * VB_Tx_Financ_Cliente * qt_juros / 100);
//              if Fvalor > 0 then Fluxo_Fin[1,mesyy + 1].juros := Fluxo_Fin[1,mesyy + 1].juros + Fvalor;
//            end;
//          mesyy := ENTREGA + VB_Fin_Parc_Apos;
//          Fluxo_Fin[1,mesyy].valor := Fluxo_Fin[1,mesyy].valor + (valorMes *
//                                      (VB_Fin_Parc_Perc + VB_Fin_Ref_Perc) / 100);
         }


      end
    else
      begin

          // Ato ---------------------------------------------------------------
          valor_ATO := valorMes * VB_Ato_Perc / 100;
          valor_CORR := valorMes * VB_Perc_Corretagem / 100;
          Fluxo_Fin[1,I_mes].valor := Fluxo_Fin[1,I_mes].valor + valor_ATO;
          Fluxo_Fin[7,I_mes].valor := Fluxo_Fin[7,I_mes].valor + (valorMes * VB_Perc_Corretagem / 100);

          // Parcelas ----------------------------------------------------------
          valor_PARC := valorMes * VB_Parc_Perc/100;
          Fluxo_Fin[1,I_mes].valor := Fluxo_Fin[1,I_mes].valor + valor_PARC;

          // Reforços ----------------------------------------------------------
          valor_REF := valorMes * VB_Ref_Perc/100;
          Fluxo_Fin[1,I_mes].valor := Fluxo_Fin[1,I_mes].valor + valor_REF;

          // Chaves ------------------------------------------------------------
          valor_CHA := valorMes * VB_Cha_Perc/100;
          Fluxo_Fin[1,I_mes].valor := Fluxo_Fin[1,I_mes].valor + valor_CHA;

          // Financiamento -----------------------------------------------------
//          valor_FIN := valorMes * (VB_Fin_Parc_Perc + VB_Fin_Ref_Perc)/100;
//          Fluxo_Fin[1,I_mes].valor := Fluxo_Fin[1,I_mes].valor + valor_FIN;



          if VB_Fin_Parc_Perc > 0 then
        begin
          C_INI := ENTREGA + VB_Fin_Parc_Apos;

          if I_mes > C_INI  then
            C_INI := I_mes;

          C_FIM := C_INI + VB_Fin_Parc_Qtde - 1;
          C_QTDE := C_FIM - C_INI + 1;
          valor_FIN := valorMes * VB_Fin_Parc_Perc / 100 / C_QTDE;
          qt_juros := 0;
          for mesyy := C_INI to C_FIM do
            begin
              qt_juros := qt_juros + 1;
              Fvalor := (valor_FIN * VB_Tx_Financ_Cliente * qt_juros / 100);

              Fluxo_Fin[1,mesyy].valor := Fluxo_Fin[1,mesyy].valor + valor_FIN;
              tamanhoFF := MAX(tamanhoFF, mesyy);

              if Fvalor > 0 then Fluxo_Fin[1,mesyy].juros := Fluxo_Fin[1,mesyy].juros + Fvalor;
//              if Fvalor > 0 then Fluxo_Fin[1,mesyy + 1].juros := Fluxo_Fin[1,mesyy + 1].juros + Fvalor;
            end;
        end;

       if VB_Fin_Ref_Perc > 0 then
        begin
          C_INI := ENTREGA + VB_Fin_Parc_Apos - 1;

          if I_mes > C_INI  then C_INI := I_mes;

          C_FIM := C_INI + (VB_Fin_Ref_Qtde * VB_Fin_Ref_Interv) - 1;
          C_QTDE := C_FIM - C_INI + 1;
          valor_FIN := valorMes * VB_Fin_Ref_Perc / 100 / VB_Fin_Ref_Qtde;
          qt_juros := 0;
          for II := 1 to VB_Fin_Ref_Qtde do
            begin
              mesyy := C_INI + (II * VB_Fin_Ref_Interv);

              qt_juros := qt_juros + 1;
              Fvalor := (valor_FIN * VB_Tx_Financ_Cliente * qt_juros / 100);

              Fluxo_Fin[1,mesyy].valor := Fluxo_Fin[1,mesyy].valor + valor_FIN;
              tamanhoFF := MAX(tamanhoFF, mesyy);

              if Fvalor > 0 then Fluxo_Fin[1,mesyy].juros := Fluxo_Fin[1,mesyy].juros + Fvalor;
//              if Fvalor > 0 then Fluxo_Fin[1,mesyy + 1].juros := Fluxo_Fin[1,mesyy + 1].juros + Fvalor;
            end;
        end;

      end;

end;

{ CDS_Agrup_Class }

procedure CDS_Agrup_Class.AfterConstruction;
begin
  inherited;
  total_mn := 0;
  total_vagas := 0;
  CDS_Agrupa := TClientDataSet.Create(nil);
  with CDS_Agrupa do
    begin
      FieldDefs.Clear;
      FieldDefs.Add('agrup',ftInteger);
      FieldDefs.Add('qtde',ftInteger);
      FieldDefs.Add('valor',ftFloat);
      FieldDefs.Add('valorx',ftString,40,false);
      CreateDataSet;
      Open;
      EmptyDataSet;
    end;


end;

procedure CDS_Agrup_Class.BeforeDestruction;
begin
  inherited;
  CDS_Agrupa.Free;
end;


procedure CDS_Agrup_Class.Somar_Valores(agrup : String;valor : Real);
var
  grupo : Integer;
  existe : Boolean;
begin
  grupo := StrToInt('0' + agrup);
  if grupo = 0 then grupo := 1;
  
  existe := False;

  with CDS_Agrupa do
    begin
      First;
      while not EOF do
        begin
          if FieldByName('agrup').AsInteger = grupo then existe := True;
          Next;
        end;
    end;

  if not existe then
    begin
      with CDS_Agrupa do
        begin
          Append;
          FieldByName('agrup').AsInteger := grupo;
          FieldByName('qtde').AsInteger := 0;
          FieldByName('valor').AsFloat := 0;
          FieldByName('valorx').AsString := '';
          Post;
        end;
    end;

  with CDS_Agrupa do
    begin
    First;
    while not EOF do
      begin
        if FieldByName('agrup').AsInteger = grupo then
          begin
            Edit;
            FieldByName('qtde').AsInteger := FieldByName('qtde').AsInteger + 1;
            FieldByName('valor').AsFloat := FieldByName('valor').AsFloat + valor;
            FieldByName('valorx').AsString := FormatFloat('#,0.00',FieldByName('valor').AsFloat);
            Post;
          end;
        Next;
      end;
    end;
end;

procedure CDS_Agrup_Class.Trazer_Valores(Agrup : Integer);
begin
  qtde := 0;
  valor := 0;
  with CDS_Agrupa do
    begin
      First;
      while not EOF do
        begin
          if FieldByName('agrup').AsInteger = Agrup then
            begin
             qtde := FieldByName('qtde').AsInteger;
             valor := FieldByName('valor').AsFloat;
            end;
          Next;
        end;
    end;
end;

function Calc_Custo_Adm(valor, area : Real) : Real;
var
  qr11, qr12 : TZQuery;
begin
  qr11 := DM.getQuery;
  qr12 := DM.getQuery;
  Result := 0;
  with qr11 do
  begin
    Close;
    SQL.Clear;
    SQL.Add('select * from EMPREENDIMENTOS where CUSTO_ADM = 1');
    Open;
    First;
    while not EOF  do
      begin
        with qr12 do
          begin
            Close;
            SQL.Clear;
            SQL.Add('select * from EMPREENDIMENTOS_UNIDADES where ID_EMPREENDIMENTO = :ID_EMPREENDIMENTO');
            SQL.Add(' order by ID_UNIDADE');
            ParamByName('ID_EMPREENDIMENTO').AsInteger := qr11.FieldByName('ID_EMPREENDIMENTO').AsInteger;
            Open;
            First;
            
            while not EOF do
              begin
                Result := Result + FieldByName('AREA_REAL').AsFloat;
                //SHOWMESSAGE(FieldByName('NUMERO').AsString + ' - ' + FieldByName('AREA_REAL').AsString);
                Next;
              end;
          end;
        Next;
      end;
  end;
  //if Result > 0 then Result := (valor / Result) * area
  //else Result := 0;
  DM.freeQuery(qr11);
  DM.freeQuery(qr12);
end;

{
   0	Receita Líquida

   2	Construção
   3	Projetos / Aprovação
   4	Taxa de Administração
   5	Assistência Técnica

   6	Marketing
   7	Corretagem sobre Unidades
   8	Impostos Federais (Lucro Presumido)

   9	Terreno (ITBI)
  10	Terreno (Desembolso)
  11	Terreno(Corretagem)
  12	Índices de Construção / Solo Criado
	
  13	Despesas Diversas
  14	Jurídico
	
  21	Financiamento - Receita
  22	Financiamento - Desembolso
  23	Financiamento - Juros

  31	CG - Aporte
  32	CG - Desembolso
  33	CG - Juros
  34	CG - Saldo
  41	CG - Disponibilidade
  42	CG - Saldo do Mês

    Financiamento à Producao
    Capital Próprio
    Investimento Máximo
    Maior Investimento no Mês
	
    Custo Total
    Lucro Líquido
    Lucro Líquido / Receita (%)
    Percentual médio
}

end.
