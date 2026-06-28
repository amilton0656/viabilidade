unit uViab_FluxoAll;

interface

uses
  ZDataSet, DB, DBClient, SysUtils, Math, Dialogs, ComObj;

type

TViab_FluxoAll = Class

Private

Public

  dataBase : Integer;
  dataBasex : String;
  nomeEmpreendimento : String;

  FluxoItensMeses : array[1..30] of array of Real;

  VB_Inicio_Construcao, VB_Tempo_Construcao, VB_cha_Apos,
  VB_Custo_M2_Tipo,
  mesEntrega, tamFluxo, tamFluxoMeses,
  VB_Financ_Carencia, VB_Financ_Parcelas : Integer;

  valorConstrucao, valorReceita,
  VB_Area_Equivalente_Perc, VB_Custo_M2_Valor,
  VB_CU_Projetos, VB_CU_Terreno_Desemb, VB_CU_Terreno_Cor,
  VB_CU_Indices, VB_Perc_ITBI, VB_Perc_Despesas,
  VB_Perc_Marketing, VB_Perc_Corretagem, VB_Perc_Impostos,
  VB_Perc_Tx_Adm, VB_Perc_Assistencia, VB_Tx_Financ_Producao,
  VB_Terreno_Valor_ITBI, VB_Tx_Cap_Giro, VB_Tx_Financ_Cliente,
  VB_Area_Permutada,
  areaRealTotal, areaPrivTotal : Real;

  procedure montaFluxo(idEstudo: Integer);
  procedure montaArray(tamFluxo, dataBase : Integer);
  procedure incluirVelocidade(idEstudo: Integer);
  procedure incluirParcelas(idEstudo, inicio, tabela: Integer; valor : Real);
  procedure incluirCustoConstrucao(idEstudo: Integer);
  procedure incluirCustos(idEstudo: Integer);
  procedure incluirImpostos(idEstudo: Integer);
  procedure incluirTxAdministracao(idEstudo: Integer);
  procedure incluirAssistTecnica(idEstudo: Integer);
  procedure incluirFinProdReceita(idEstudo: Integer);
  procedure incluirFinProdDesembolso(idEstudo: Integer);
  procedure incluirFinProdJuros(idEstudo: Integer);
  procedure incluirDisponibilidadeMes(idEstudo: Integer);
  function calculaCustoConstrucao(idEstudo : Integer) : Real;
  function getValorAgrupamento(idEstudo, agrup: Integer) : Real;
  procedure Excel;

end;

implementation

uses GCC_Variaveis, GCC_Rotinas, uDataModule, VIAB_Rotinas;

{ TViab_FluxoAll }

procedure TViab_FluxoAll.montaFluxo(idEstudo: Integer);
var
  I, tamanho, dtBasey : Integer;
  dtBasex : String;
  qr : TZquery;
begin
  tamFluxoMeses := 300;
  for I := 1 to 30 do
    SetLength(FluxoItensMeses[I],tamFluxoMeses + 1);

  qr:= DM.getQuery;
  with qr do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select');
      SQL.Add('*');
      SQL.Add('from viab_estudos');
      SQL.Add('where id_estudo = :idEstudo');
      ParamByName('idEstudo').AsInteger := idEstudo;
      Open;
      VB_Inicio_Construcao := FieldByName('INICIO_CONSTRUCAO').AsInteger;
      VB_Tempo_Construcao := FieldByName('TEMPO_CONSTRUCAO').AsInteger;
      VB_cha_Apos := FieldByName('CHA_APOS').AsInteger;
      dtBasex := FieldByName('DT_BASE').AsString;
      mesEntrega := VB_Inicio_Construcao + VB_Tempo_Construcao + VB_cha_Apos;
      VB_Area_Equivalente_Perc := FieldByName('area_equivalente_perc').AsFloat;
      VB_Custo_M2_Valor := FieldByName('CUSTO_M2_VALOR').AsFloat;
      VB_Custo_M2_Tipo := FieldByName('CUSTO_M2_TIPO').AsInteger;
      VB_CU_Projetos := FieldByName('CU_PROJETOS').AsFloat;
      VB_CU_Terreno_Desemb := FieldByName('CU_TERRENO_DESEMB').AsFloat;
      VB_CU_Terreno_Cor := FieldByName('CU_TERRENO_COR').AsFloat;
      VB_CU_Indices := FieldByName('CU_INDICE').AsFloat;
      VB_Perc_ITBI := FieldByName('PERC_ITBI').AsFloat;
      VB_Perc_Despesas := FieldByName('PERC_DESPESAS').AsFloat;
      VB_Perc_Marketing := FieldByName('PERC_MARKETING').AsFloat;
      VB_Perc_Corretagem := FieldByName('PERC_CORRETAGEM').AsFloat;
      VB_Perc_Impostos := FieldByName('PERC_IMPOSTOS').AsFloat;
      VB_Perc_Tx_Adm := FieldByName('PERC_TX_ADM').AsFloat;
      VB_Perc_Assistencia := FieldByName('PERC_ASSISTENCIA').AsFloat;
      VB_Financ_Carencia := FieldByName('FINANC_CARENCIA').AsInteger;
      VB_Financ_Parcelas := FieldByName('FINANC_PARCELAS').AsInteger;
      VB_Tx_Financ_Producao := FieldByName('TX_FINANC_PRODUCAO').AsFloat;
      VB_Terreno_Valor_ITBI := FieldByName('TERRENO_VALOR_ITBI').AsFloat;
      VB_Tx_Cap_Giro := FieldByName('TX_CAP_GIRO').AsFloat;
      VB_Tx_Financ_Cliente := FieldByName('TX_FINANC_CLIENTE').AsFloat;
      VB_Area_Permutada := FieldByName('area_permutada').AsFloat;

    end;

  dataBase := -1;


  dtBasey := Zero(Copy(dtBasex,4,4) + Copy(dtBasex,1,2));
  if (dataBase < 1) then
    dataBase := dtBasey
  else
    dataBase := MIN(dataBase, dtBasey);

  tamFluxo := 0;

  incluirVelocidade(idEstudo);
  tamFluxo := tamFluxo + 1;

  incluirCustoConstrucao(idEstudo);

  incluirCustos(idEstudo);
  incluirImpostos(idEstudo);
  incluirAssistTecnica(idEstudo);
  incluirTxAdministracao(idEstudo);

  incluirFinProdReceita(idEstudo);
  incluirFinProdDesembolso(idEstudo);
  incluirFinProdJuros(idEstudo);

  incluirDisponibilidadeMes(idEstudo);

  montaArray(tamFluxo, dataBase);
  excel;
  {
     1 - receita vel vendas
     2 - cu construcao
     3 - cu projetos
     4 - terr desemb
     5 - terr corr
     6 - terr itbi
     7 - indices constru
     8 - desp Diversas
     9 - marketing
    10 - corr s/ vendas
    11 - impostos federais
    12 - assist tecnica
    13 - tx administracao
    14 - fin prod - receita
    15 - fin prod - desemb
    16 - fin prod - juros

    17 - cap prop - juros
    18 - disponib mes
    19 - cap prop - desemb
    20 - cap prop - aporte
    21 - cap prop - saldo
    22 - saldo no mes
    23 - Juros fin direto
  }
end;



procedure TViab_FluxoAll.montaArray(tamFluxo, dataBase: Integer);
var
  I, J : Integer;
  dataBasex : String;
begin
  FillChar(Fluxo_Fin_All, SizeOf(Fluxo_Fin_All), #0);
  SetLength(Fluxo_Fin_All,tamFluxo);

  dataBasex := inttostr(dataBase);
  dataBasex := Copy(dataBasex,5,2) + '/' + Copy(dataBasex,1,4);

  for J := 0 to (tamFluxo - 1) do
    begin
      Fluxo_Fin_All[J].mesy := dataBase;
      Fluxo_Fin_All[J].mesx := Mex(dataBasex,J,1);
    end;

  for I := 0 to tamFluxo - 1 do
    SetLength(Fluxo_Fin_All[I].cols,30);


  for I := 0 to tamFluxo - 1 do
    begin
      Fluxo_Fin_All[I].cols[1] := FluxoItensMeses[1,I];
      Fluxo_Fin_All[I].cols[2] := FluxoItensMeses[2,I];
      Fluxo_Fin_All[I].cols[3] := FluxoItensMeses[3,I];
      Fluxo_Fin_All[I].cols[4] := FluxoItensMeses[4,I];
      Fluxo_Fin_All[I].cols[5] := FluxoItensMeses[5,I];
      Fluxo_Fin_All[I].cols[6] := FluxoItensMeses[6,I];
      Fluxo_Fin_All[I].cols[7] := FluxoItensMeses[7,I];
      Fluxo_Fin_All[I].cols[8] := FluxoItensMeses[8,I];
      Fluxo_Fin_All[I].cols[9] := FluxoItensMeses[9,I];
      Fluxo_Fin_All[I].cols[10] := FluxoItensMeses[10,I];
      Fluxo_Fin_All[I].cols[11] := FluxoItensMeses[11,I];
      Fluxo_Fin_All[I].cols[12] := FluxoItensMeses[12,I];
      Fluxo_Fin_All[I].cols[13] := FluxoItensMeses[13,I];
      Fluxo_Fin_All[I].cols[14] := FluxoItensMeses[14,I];
      Fluxo_Fin_All[I].cols[15] := FluxoItensMeses[15,I];
      Fluxo_Fin_All[I].cols[16] := FluxoItensMeses[16,I];
      Fluxo_Fin_All[I].cols[17] := FluxoItensMeses[17,I];
      Fluxo_Fin_All[I].cols[18] := FluxoItensMeses[18,I];
      Fluxo_Fin_All[I].cols[19] := FluxoItensMeses[19,I];
      Fluxo_Fin_All[I].cols[20] := FluxoItensMeses[20,I];
      Fluxo_Fin_All[I].cols[21] := FluxoItensMeses[21,I];
      Fluxo_Fin_All[I].cols[22] := FluxoItensMeses[22,I];
      Fluxo_Fin_All[I].cols[23] := FluxoItensMeses[23,I];
    end;

//    Fluxo_Fin_All[0].mesx := 'xx';

end;

procedure TViab_FluxoAll.incluirVelocidade(idEstudo: Integer);
var
  qr : TZquery;
  I, agrup, qtde, inicio, tabela : Integer;
  perc, valor : Real;
begin
  qr:= DM.getQuery;
  with qr do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select');
      SQL.Add('*');
      SQL.Add('from viab_veloc');
      SQL.Add('where id_estudo = :idEstudo');
      ParamByName('idEstudo').AsInteger := idEstudo;
      Open;
      First;

      while not EOF do
        begin
          agrup := FieldByName('agrupamento').AsInteger;
          qtde := FieldByName('veloc_qtde').AsInteger;
          perc := FieldByName('veloc_perc').AsFloat;

          valor := getValorAgrupamento(idEstudo, agrup) * perc / qtde / 100;

          inicio := FieldByName('veloc_inicio').AsInteger;
          tabela := FieldByName('id_paramvendas').AsInteger;


          for I := 1 to qtde do
            begin
              incluirParcelas(idEstudo, inicio + I - 1, tabela, valor);
            end;

          Next;
        end;
    end;

  DM.freeQuery(qr);

  valorReceita := 0;
  for I := 0 to tamFluxoMeses do
      valorReceita := valorReceita + FluxoItensMeses[1,I];

end;

procedure TViab_FluxoAll.incluirCustoConstrucao(idEstudo: Integer);
var
  qr : TZquery;
  mes : Integer;
  perc, vlParcela : Real;
begin
  valorConstrucao := calculaCustoConstrucao(idEstudo);

  qr:= DM.getQuery;
  with qr do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select');
      SQL.Add('curme.curva_mes, curme.curva_perc');
      SQL.Add('from viab_constru con');
      SQL.Add('left join viab_curvas cur');
      SQL.Add('on con.id_curva = cur.id_curva');
      SQL.Add('left join viab_curvas_meses curme');
      SQL.Add('on curme.id_curva = cur.id_curva');
      SQL.Add('where id_estudo = :idEstudo');
      ParamByName('idEstudo').AsInteger := idEstudo;
      Open;
      First;
      while not EOF do
        begin
          mes := FieldByName('curva_mes').AsInteger + VB_Inicio_Construcao;
          perc := FieldByName('curva_perc').AsFloat;

          vlParcela := valorConstrucao * perc / 100;

          FluxoItensMeses[2,mes] := FluxoItensMeses[2,mes] + vlParcela;
          tamFluxo := MAX(tamFluxo, mes);

          Next;
        end;
    end;

  DM.freeQuery(qr);

end;

procedure TViab_FluxoAll.incluirCustos(idEstudo: Integer);
var
  qr : TZquery;
  I, inicio, qtde, mes, idCusto, indice : Integer;
  perc, valorCusto, vlParcela : Real;
begin

//  valorCusto := VB_CU_Projetos;

  qr:= DM.getQuery;
  with qr do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select');
      SQL.Add('*');
      SQL.Add('from viab_distribuicao');
      SQL.Add('where id_estudo = :idEstudo');
      ParamByName('idEstudo').AsInteger := idEstudo;
      Open;
      First;
      while not EOF do
        begin
          idCusto := FieldByName('id_custo').AsInteger;
          case idCusto of
            3: begin
                valorCusto := VB_CU_Projetos;
                indice := 3;
               end;
            10: begin
                valorCusto := VB_CU_Terreno_Desemb;
                indice := 4;
               end;
            11: begin
                valorCusto := VB_CU_Terreno_Cor;
                indice := 5;
               end;
            9: begin
                valorCusto := VB_Perc_ITBI * VB_Terreno_Valor_ITBI / 100;
                indice := 6;
               end;
            12: begin
                valorCusto := VB_CU_Indices;
                indice := 7;
               end;
            13: begin
                valorCusto := VB_Perc_Despesas * valorReceita / 100;
                indice := 8;
               end;
            6: begin
                valorCusto := VB_Perc_Marketing * valorReceita / 100;
                indice := 9;
               end;
          end;

          inicio := FieldByName('custo_inicio').AsInteger;
          qtde := MAX(1,FieldByName('custo_qtde').AsInteger);
          perc := FieldByName('custo_perc').AsFloat;

          vlParcela := valorCusto * perc / qtde / 100;

          for I := 1 to qtde do
            begin
              mes := inicio + I - 1;
              tamFluxo := MAX(tamFluxo, mes  + 1);
              FluxoItensMeses[indice,mes] := FluxoItensMeses[indice,mes] + vlParcela;
            end;

          Next;
        end;
    end;

  DM.freeQuery(qr);

end;

procedure TViab_FluxoAll.incluirImpostos(idEstudo: Integer);
var
  qr : TZquery;
  I, inicio, qtde, mes, idCusto, indice : Integer;
  perc, valorCusto, vlCorretagem, vlImpostos : Real;
begin
  for I := 0 to tamFluxo - 1 do
    begin
      valorCusto := FluxoItensMeses[1,I];
      vlCorretagem := valorCusto * VB_Perc_Corretagem /100;
      FluxoItensMeses[10,I] := vlCorretagem;
      vlImpostos := valorCusto * VB_Perc_Impostos /100;
      FluxoItensMeses[11,I] := vlImpostos;
    end;

end;

procedure TViab_FluxoAll.incluirAssistTecnica(idEstudo: Integer);
var
  I, inicio, qtde, mes : Integer;
  perc, valorCusto, vlParcela : Real;
begin
  inicio := VB_Inicio_Construcao + VB_Tempo_Construcao;
  qtde := 60;
  valorCusto := VB_Perc_Assistencia * valorConstrucao / 100;
  vlParcela := valorCusto / qtde;

  for I := inicio to inicio + qtde do
    begin
      mes := I;
      tamFluxo := MAX(tamFluxo, mes);
      FluxoItensMeses[12,mes] := FluxoItensMeses[12,mes] + vlParcela;
    end;
end;

procedure TViab_FluxoAll.incluirTxAdministracao(idEstudo: Integer);
var
  I, inicio, qtde, mes : Integer;
  perc, valorCusto, vlParcela : Real;
begin
  inicio := VB_Inicio_Construcao;
  qtde := VB_Tempo_Construcao;

  if idEstudo = 33 then
    valorCusto := VB_Perc_Tx_Adm * (valorConstrucao - 11053549)  / 100
  else
    valorCusto := VB_Perc_Tx_Adm * valorConstrucao / 100;



  if idEstudo = 33 then
    begin
        inicio := VB_Inicio_Construcao + 5;
        qtde := VB_Tempo_Construcao - 5;
        vlParcela := valorCusto / qtde;
        for mes := inicio to (inicio + qtde - 1) do
          begin
            tamFluxo := MAX(tamFluxo, mes + 1);
            FluxoItensMeses[13,mes] := FluxoItensMeses[13,mes] + vlParcela;
          end;
      end

    else
      begin
        for mes := inicio to (inicio + qtde - 1) do
          begin
            vlParcela := valorCusto / qtde;
            tamFluxo := MAX(tamFluxo, mes + 1);
            FluxoItensMeses[13,mes] := FluxoItensMeses[13,mes] + vlParcela;
          end;
      end;


end;

procedure TViab_FluxoAll.incluirFinProdReceita(idEstudo: Integer);
var
  I : Integer;
begin
  for I := 0 to tamFluxoMeses do
    begin
      FluxoItensMeses[14,I] := FluxoItensMeses[2,I];
    end;
end;

procedure TViab_FluxoAll.incluirFinProdDesembolso(idEstudo: Integer);
var
  I, inicio, qtde : Integer;
  totalFinanciamento, valorParcela : Real;
begin
  totalFinanciamento := 0;
  for I := 0 to tamFluxoMeses do
    begin
      totalFinanciamento := totalFinanciamento + FluxoItensMeses[2,I];
    end;

  inicio := VB_Inicio_Construcao + VB_Tempo_Construcao + VB_Financ_Carencia;
  qtde := MAX(VB_Financ_Parcelas, 1);
  valorParcela := totalFinanciamento / qtde;

  for I := inicio to (inicio + qtde - 1) do
    begin
      FluxoItensMeses[15,I] := valorParcela;
      tamFluxo := MAX(tamFluxo, I);
    end;
end;

procedure TViab_FluxoAll.incluirFinProdJuros(idEstudo: Integer);
var
  I, J, inicio, qtde : Integer;
  Produ_Saldo, Produ_Taxa,
  totalFinanciamento, valorParcela : Real;
begin
  Produ_Saldo := 0;
  Produ_Taxa := Tx_AnoToMes(VB_Tx_Financ_Producao) / 100;

  for J := 0 to (Length(FluxoItensMeses[14]) - 1) do
    begin
      Produ_Saldo := Produ_Saldo + FluxoItensMeses[14,J]- FluxoItensMeses[15,J];
      if Produ_Saldo > 0 then FluxoItensMeses[16,J + 1] := Produ_Saldo * Produ_Taxa;
    end;

end;

procedure TViab_FluxoAll.incluirDisponibilidadeMes(idEstudo: Integer);
var
  I : Integer;
  CG_taxa, CG_Receitas, CG_Custos, CG_Produ_Rec, CG_Produ_Desemb, CG_Produ_Juros,
  CG_CapGiro_Aporte, CG_CapGiro_Desemb, CG_CapGiro_Juros, CG_CapGiro_Saldo,
  CG_Disponib, CG_Fluxo_Saldo,
  vlParcela : Real;
begin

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

  for I := 0 to tamFluxoMeses do
    begin
      CG_Receitas := FluxoItensMeses[1,I];  //receita vel vendas

      CG_Custos := FluxoItensMeses[2,I] +   //construcao
                   FluxoItensMeses[3,I] +   //projetos
                   FluxoItensMeses[4,I] +   //terr desemb
                   FluxoItensMeses[5,I] +   //terr corr
                   FluxoItensMeses[6,I] +   //terr itbi
                   FluxoItensMeses[7,I] +   //indices constru
                   FluxoItensMeses[8,I] +   //desp Diversas
                   FluxoItensMeses[9,I] +   //marketing
                   FluxoItensMeses[10,I] +  //corr s/ vendas
                   FluxoItensMeses[11,I] +  //impostos federais
                   FluxoItensMeses[12,I] +  //assist tecnica
                   FluxoItensMeses[13,I];   //tx administracao

      CG_Produ_Rec := FluxoItensMeses[14,I];     //fin prod - receita
      CG_Produ_Desemb := FluxoItensMeses[15,I];  //fin prod - desemb
      CG_Produ_Juros := FluxoItensMeses[16,I];   //fin prod - juros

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

      FluxoItensMeses[17,I] := CG_CapGiro_Juros;
      FluxoItensMeses[18,I] := CG_Disponib;
      FluxoItensMeses[19,I] := CG_CapGiro_Desemb;
      FluxoItensMeses[20,I] := CG_CapGiro_Aporte;
      FluxoItensMeses[21,I] := CG_CapGiro_Saldo;
      FluxoItensMeses[22,I] := CG_Fluxo_Saldo;

      CG_CapGiro_Juros := Round(CG_CapGiro_Saldo * CG_taxa * 100)/100;
      CG_CapGiro_Aporte := 0;
      CG_CapGiro_Desemb := 0;
    end;
end;

function TViab_FluxoAll.getValorAgrupamento(idEstudo, agrup: Integer) : Real;
var
  qr : TZquery;
  qtde, qTotal, qPerm, qImob, aPriv, aTotal, aPermutada, vlm2, valor : Real;
  fechado, tipoPrecoVenda : Integer;
begin
      areaRealTotal := 0;
      areaPrivTotal := 0;
      aPriv := 0;
      aTotal := 0;
  qr := DM.getQuery;
  with qr do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select');
      SQL.Add('tipo_preco_venda, area_permutada');
      SQL.Add('from viab_estudos');
      SQL.Add('where id_estudo = :idEstudo');
      ParamByName('idEstudo').AsInteger := idEstudo;
      Open;
      tipoPrecoVenda := FieldByName('tipo_preco_venda').AsInteger;
      aPermutada := FieldByName('area_permutada').AsFloat;
      Close;
      SQL.Clear;
      SQL.Add('select');
      SQL.Add('*');
      SQL.Add('from viab_config');
      SQL.Add('where id_estudo = :idEstudo');
      SQL.Add('and agrupamento = :agrup');
      ParamByName('idEstudo').AsInteger := idEstudo;
      ParamByName('agrup').AsInteger := agrup;
      Open;
      qtde := FieldByName('config_qtde_total').AsFloat -
              FieldByName('config_qtde_permu').AsFloat -
              FieldByName('config_qtde_imob').AsFloat;

      aPriv := aPriv + FieldByName('config_area_priv').AsFloat;
      aTotal := aTotal + FieldByName('config_area_real').AsFloat;
      vlm2 := FieldByName('config_valor_m2').AsFloat;
      fechado := FieldByName('config_fechado').AsInteger;

      areaRealTotal := aTotal;
      areaPrivTotal := aPriv;

      if tipoPrecoVenda = 1 then
        result := Round(qtde * (aTotal - aPermutada) * vlm2 * 100) /100
      else
        result := Round(qtde * (aPriv - aPermutada)  * vlm2 * 100) /100;
    end;

  DM.freeQuery(qr);

end;

procedure TViab_FluxoAll.incluirParcelas(idEstudo, inicio, tabela: Integer; valor : Real);
var
  qrParamVendas : TZquery;
  tam_Parcelas, mes_entrega,
  I, qtdeMensais : Integer;
  vlParcela, vlJuros, txJuros : Real;
  mes, qtde, interv, inicioJuros, periodoJuros : Integer;
begin
  //VB_Tx_Financ_Cliente

  mes_entrega := 24;
  qrParamVendas:= DM.getQuery;
  with qrParamVendas do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select');
      SQL.Add('*');
      SQL.Add('from viab_paramvendas');
      SQL.Add('where id_estudo = :idEstudo');
      SQL.Add('and id_paramvendas = :tabela');
      ParamByName('idEstudo').AsInteger := idEstudo;
      ParamByName('tabela').AsInteger := tabela;
      Open;
      tam_Parcelas := 0;
      First;
      while not EOF do
        begin

          if FieldByName('ato_qtde').AsInteger > 0 then
            begin
              vlParcela := valor * FieldByName('ato_perc').AsFloat / FieldByName('ato_qtde').AsInteger / 100;
              for I := 1 to FieldByName('ato_qtde').AsInteger do
                begin
                  mes := inicio + I - 1;
                  if mes > mesEntrega then mes := mesEntrega;
                  tamFluxo := MAX(tamFluxo, mes);
                  FluxoItensMeses[1,mes] := FluxoItensMeses[1,mes] + vlParcela;
                end;
            end;

          if FieldByName('parc_qtde').AsInteger > 0 then
            begin
              qtde := FieldByName('parc_qtde').AsInteger;
              if (inicio + FieldByName('parc_apos').AsInteger + qtde) > mesEntrega then
                qtde := mesEntrega - (inicio + FieldByName('parc_apos').AsInteger);
                qtde := MAX(1, qtde);

              vlParcela := valor * FieldByName('parc_perc').AsFloat / qtde / 100;
              for I := 1 to qtde do
                begin
                  mes := inicio + I - 1 + FieldByName('parc_apos').AsInteger;
                  if mes > mesEntrega then mes := mesEntrega;
                  tamFluxo := MAX(tamFluxo, mes);
                  FluxoItensMeses[1,mes] := FluxoItensMeses[1,mes] + vlParcela;
                end;
            end;

           if FieldByName('ref_qtde').AsInteger > 0 then
            begin
              qtde := FieldByName('ref_qtde').AsInteger;
              if (mesEntrega - inicio) < qtde then
                qtde := MAX(1, mesEntrega - inicio);
              
              interv := FieldByName('ref_interv').AsInteger;

              if (inicio + (FieldByName('ref_interv').AsInteger * qtde)) > mesEntrega then
                interv := (mesEntrega - inicio) div qtde;

              vlParcela := valor * FieldByName('ref_perc').AsFloat / qtde / 100;
              for I := 1 to qtde do
                begin
                  mes := inicio + (interv * I);
                  if mes > mesEntrega then mes := mesEntrega;
                  tamFluxo := MAX(tamFluxo, mes);
                  FluxoItensMeses[1,mes] := FluxoItensMeses[1,mes] + vlParcela;
                end;
            end;

          if FieldByName('cha_perc').AsInteger > 0 then
            begin
              vlParcela := valor * FieldByName('cha_perc').AsFloat / 100;
              mes := mesEntrega;
              tamFluxo := MAX(tamFluxo, mes);
              FluxoItensMeses[1,mes] := FluxoItensMeses[1,mes] + vlParcela;
            end;

          if FieldByName('fin_parc_qtde').AsInteger > 0 then
            begin
              vlParcela := valor * FieldByName('fin_parc_perc').AsFloat / FieldByName('fin_parc_qtde').AsInteger / 100;
              inicioJuros := mesEntrega + FieldByName('fin_parc_apos').AsInteger;
              for I := 1 to FieldByName('fin_parc_qtde').AsInteger do
                begin
                  mes := mesEntrega + FieldByName('fin_parc_apos').AsInteger + I - 1;
                  periodoJuros := mes - inicioJuros;
                  vlJuros := Round(vlParcela * VB_Tx_Financ_Cliente * periodoJuros / 100 * 1000) / 1000;
//                  ShowMessage(FormatFloat('#,0.00', vlJuros));
                  tamFluxo := MAX(tamFluxo, mes);
                  FluxoItensMeses[1,mes] := FluxoItensMeses[1,mes] + vlParcela + vlJuros;
                  FluxoItensMeses[23,mes] := FluxoItensMeses[23,mes] + vlJuros;
                end;
            end;

           if FieldByName('fin_ref_qtde').AsInteger > 0 then
            begin
              vlParcela := valor * FieldByName('fin_ref_perc').AsFloat / FieldByName('fin_ref_qtde').AsInteger / 100;
              for I := 1 to FieldByName('fin_ref_qtde').AsInteger do
                begin
                  mes := mesEntrega + FieldByName('fin_parc_apos').AsInteger;
                  mes := mes + (FieldByName('fin_ref_interv').AsInteger * I);
                  tamFluxo := MAX(tamFluxo, mes);
                  FluxoItensMeses[1,mes] := FluxoItensMeses[1,mes] + vlParcela;
                end;
            end;
          Next;
        end;
    end;


end;

procedure TViab_FluxoAll.Excel;
var
  Planilha : OLEvariant;
  I, pagina, linha, bloco, coluna, status, und_qtde, gar_qtde, dep_qtde,
  inicio, fim : Integer;
  intervalo, validade, nomearq, SH : String;
  totalJuros : Real;
begin
  Planilha := CreateOleObject('Excel.Application');
  Planilha.Workbooks.Add;
  Planilha.Caption := 'Estudo de Viabilidade';
  Planilha.DisplayAlerts := False;
  Planilha.Visible := True;
  Planilha.ActiveSheet.PageSetup.Zoom := 70;
  Planilha.ActiveSheet.PageSetup.Orientation := 2;

  Planilha.ActiveSheet.PageSetup.TopMargin    := 25;
  Planilha.ActiveSheet.PageSetup.LeftMargin    := 40;
  Planilha.ActiveSheet.PageSetup.RightMArgin    := 30;
  Planilha.ActiveSheet.PageSetup.BottomMargin    := 30;

  Planilha.Range['A1'].ColumnWidth := 8;
  Planilha.Range['B1'].ColumnWidth := 10;
  Planilha.Range['C1: Y1'].ColumnWidth := 15;

  linha := 1;
  Planilha.Range['A1:E1'].Merge;
  Planilha.cells[linha,1] := 'COTA Empreendimentos Imobiliários Ltda';
  linha := linha + 1;
  Planilha.Range['A2:E2'].Merge;
  Planilha.cells[linha,1] := 'Fluxo Financeiro - ' + nomeEmpreendimento;

//  Planilha.Range['A1:A2'].HorizontalAlignment := 2;

//  Planilha.Range['A' + intToStr(linha) + ':O' + intToStr(linha + 1)].Font.Bold := 1;
//  Planilha.Range['A' + intToStr(linha) + ':O' + intToStr(linha + 1)].Borders.LineStyle := 1;
//  Planilha.Range['A' + intToStr(linha) + ':O' + intToStr(linha)].Interior.Color := clSilver;

  linha := linha + 2;
  Planilha.Range['A' + intToStr(linha) + ':Z' + intToStr(linha + 1)].HorizontalAlignment := 3;

  Planilha.Range['A' + intToStr(linha) + ':B' + intToStr(linha + 1)].Merge;
  Planilha.Range['A' + intToStr(linha) + ':B' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['A' + intToStr(linha) + ':B' + intToStr(linha + 1)].Borders.LineStyle := 1;
  Planilha.Range['A' + intToStr(linha)].VerticalAlignment := 2;
  Planilha.cells[linha,1] := 'Mês';

  Planilha.Range['C' + intToStr(linha) + ':C' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['C' + intToStr(linha) + ':C' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['C' + intToStr(linha) + ':C' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['C' + intToStr(linha) + ':C' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['C' + intToStr(linha) + ':C' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,3] := 'Velocidade';
  Planilha.cells[linha + 1,3] := 'de Vendas';

  Planilha.Range['D' + intToStr(linha) + ':D' + intToStr(linha + 1)].Merge;
  Planilha.Range['D' + intToStr(linha) + ':D' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['D' + intToStr(linha) + ':D' + intToStr(linha + 1)].Borders.LineStyle := 1;
  Planilha.Range['D' + intToStr(linha)].VerticalAlignment := 2;
  Planilha.cells[linha,4] := 'Construção';

  Planilha.Range['E' + intToStr(linha) + ':E' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['E' + intToStr(linha) + ':E' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['E' + intToStr(linha) + ':E' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['E' + intToStr(linha) + ':E' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['E' + intToStr(linha) + ':E' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,5] := 'Projetos/';
  Planilha.cells[linha + 1,5] := 'Aprovação';

  Planilha.Range['E' + intToStr(linha) + ':E' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['E' + intToStr(linha) + ':E' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['E' + intToStr(linha) + ':E' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['E' + intToStr(linha) + ':E' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['E' + intToStr(linha) + ':E' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,5] := 'Projetos/';
  Planilha.cells[linha + 1,5] := 'Aprovação';

  Planilha.Range['F' + intToStr(linha) + ':H' + intToStr(linha)].Merge;
  Planilha.Range['F' + intToStr(linha) + ':H' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['F' + intToStr(linha) + ':H' + intToStr(linha + 1)].Borders.LineStyle := 1;
  Planilha.cells[linha,6] := 'Terreno';
  Planilha.cells[linha + 1,6] := 'Desembolso';
  Planilha.cells[linha + 1,7] := 'Corretagem';
  Planilha.cells[linha + 1,8] := 'ITBI';

  Planilha.Range['I' + intToStr(linha) + ':I' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['I' + intToStr(linha) + ':I' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['I' + intToStr(linha) + ':I' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['I' + intToStr(linha) + ':I' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['I' + intToStr(linha) + ':I' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,9] := 'Índice Constr.';
  Planilha.cells[linha + 1,9] := 'Solo Criado';

  Planilha.Range['J' + intToStr(linha) + ':J' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['J' + intToStr(linha) + ':J' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['J' + intToStr(linha) + ':J' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['J' + intToStr(linha) + ':J' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['J' + intToStr(linha) + ':J' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,10] := 'Despesas';
  Planilha.cells[linha + 1,10] := 'Diversas';

  Planilha.Range['K' + intToStr(linha) + ':K' + intToStr(linha + 1)].Merge;
  Planilha.Range['K' + intToStr(linha) + ':K' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['K' + intToStr(linha) + ':K' + intToStr(linha + 1)].Borders.LineStyle := 1;
  Planilha.Range['K' + intToStr(linha)].VerticalAlignment := 2;
  Planilha.cells[linha,11] := 'Marketing';

  Planilha.Range['L' + intToStr(linha) + ':L' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['L' + intToStr(linha) + ':L' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['L' + intToStr(linha) + ':L' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['L' + intToStr(linha) + ':L' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['L' + intToStr(linha) + ':L' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,12] := 'Corretagem';
  Planilha.cells[linha + 1,12] := 's/ Vendas';

  Planilha.Range['M' + intToStr(linha) + ':M' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['M' + intToStr(linha) + ':M' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['M' + intToStr(linha) + ':N' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['M' + intToStr(linha) + ':N' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['M' + intToStr(linha) + ':N' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,13] := 'Impostos';
  Planilha.cells[linha + 1,13] := 'Federais';

  Planilha.Range['N' + intToStr(linha) + ':N' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['N' + intToStr(linha) + ':N' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['N' + intToStr(linha) + ':N' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['N' + intToStr(linha) + ':N' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['N' + intToStr(linha) + ':N' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,14] := 'Assistência';
  Planilha.cells[linha + 1,14] := 'Técnica';

  Planilha.Range['O' + intToStr(linha) + ':O' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['O' + intToStr(linha) + ':O' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['O' + intToStr(linha) + ':O' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['O' + intToStr(linha) + ':O' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['O' + intToStr(linha) + ':O' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,15] := 'Taxa de';
  Planilha.cells[linha + 1,15] := 'Administração';

  Planilha.Range['P' + intToStr(linha) + ':P' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['P' + intToStr(linha) + ':P' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['P' + intToStr(linha) + ':P' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['P' + intToStr(linha) + ':P' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['P' + intToStr(linha) + ':P' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,16] := 'Total dos';
  Planilha.cells[linha + 1,16] := 'Custos';

  Planilha.Range['Q' + intToStr(linha) + ':S' + intToStr(linha)].Merge;
  Planilha.Range['Q' + intToStr(linha) + ':S' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['Q' + intToStr(linha) + ':S' + intToStr(linha + 1)].Borders.LineStyle := 1;
  Planilha.cells[linha,17] := 'Financiamento à Produção';
  Planilha.cells[linha + 1,17] := 'Receita';
  Planilha.cells[linha + 1,18] := 'Desembolso';
  Planilha.cells[linha + 1,19] := 'Juros';

  Planilha.Range['T' + intToStr(linha) + ':T' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['T' + intToStr(linha) + ':T' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['T' + intToStr(linha) + ':T' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['T' + intToStr(linha) + ':T' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['T' + intToStr(linha) + ':T' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,20] := 'Capital Próprio';
  Planilha.cells[linha + 1,20] := 'Juros';

  Planilha.Range['U' + intToStr(linha) + ':U' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['U' + intToStr(linha) + ':U' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['U' + intToStr(linha) + ':U' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['U' + intToStr(linha) + ':U' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['U' + intToStr(linha) + ':U' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,21] := 'Disponibilidade';
  Planilha.cells[linha + 1,21] := 'no mês';

  Planilha.Range['V' + intToStr(linha) + ':X' + intToStr(linha)].Merge;
  Planilha.Range['V' + intToStr(linha) + ':X' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['V' + intToStr(linha) + ':X' + intToStr(linha + 1)].Borders.LineStyle := 1;
  Planilha.cells[linha,22] := 'Capital Próprio';
  Planilha.cells[linha + 1,22] := 'Desembolso';
  Planilha.cells[linha + 1,23] := 'Aporte';
  Planilha.cells[linha + 1,24] := 'Saldo';

  Planilha.Range['Y' + intToStr(linha) + ':Y' + intToStr(linha + 1)].Font.Bold := 1;
  Planilha.Range['Y' + intToStr(linha) + ':Y' + intToStr(linha + 1)].Borders[7].LineStyle := 1;
  Planilha.Range['Y' + intToStr(linha) + ':Y' + intToStr(linha + 1)].Borders[8].LineStyle := 1;
  Planilha.Range['Y' + intToStr(linha) + ':Y' + intToStr(linha + 1)].Borders[9].LineStyle := 1;
  Planilha.Range['Y' + intToStr(linha) + ':Y' + intToStr(linha + 1)].Borders[10].LineStyle := 1;
  Planilha.cells[linha,25] := 'Saldo';
  Planilha.cells[linha + 1,25] := 'no mês';



  linha := linha + 1;
  inicio := linha + 1;

  for I := 0 to tamFluxo - 1 do
    begin
      linha := linha + 1;
      Planilha.cells[linha,1] := I;
      Planilha.cells[linha,2] := '''' + Fluxo_Fin_All[I].mesx;
      Planilha.cells[linha,3] := Fluxo_Fin_All[I].cols[1];

      Planilha.Range['A' + intToStr(linha) + ':B' + intToStr(linha)].HorizontalAlignment := 3;

      Planilha.cells[linha,4] := Fluxo_Fin_All[I].cols[2];
      Planilha.cells[linha,5] := Fluxo_Fin_All[I].cols[3];
      Planilha.cells[linha,6] := Fluxo_Fin_All[I].cols[4];
      Planilha.cells[linha,7] := Fluxo_Fin_All[I].cols[5];
      Planilha.cells[linha,8] := Fluxo_Fin_All[I].cols[6];
      Planilha.cells[linha,9] := Fluxo_Fin_All[I].cols[7];
      Planilha.cells[linha,10] := Fluxo_Fin_All[I].cols[8];
      Planilha.cells[linha,11] := Fluxo_Fin_All[I].cols[9];
      Planilha.cells[linha,12] := Fluxo_Fin_All[I].cols[10];
      Planilha.cells[linha,13] := Fluxo_Fin_All[I].cols[11];
      Planilha.cells[linha,14] := Fluxo_Fin_All[I].cols[12];
      Planilha.cells[linha,15] := Fluxo_Fin_All[I].cols[13];
      Planilha.cells[linha,16] := '=SUM(D' + intToStr(linha) + ':O' + intToStr(linha) + ')';

      Planilha.cells[linha,17] := Fluxo_Fin_All[I].cols[14];
      Planilha.cells[linha,18] := Fluxo_Fin_All[I].cols[15];
      Planilha.cells[linha,19] := Fluxo_Fin_All[I].cols[16];
      Planilha.cells[linha,20] := Fluxo_Fin_All[I].cols[17];
      Planilha.cells[linha,21] := Fluxo_Fin_All[I].cols[18];
      Planilha.cells[linha,22] := Fluxo_Fin_All[I].cols[19];
      Planilha.cells[linha,23] := Fluxo_Fin_All[I].cols[20];
      Planilha.cells[linha,24] := Fluxo_Fin_All[I].cols[21];
      Planilha.cells[linha,25] := Fluxo_Fin_All[I].cols[22];

      Planilha.Range['C' + intToStr(linha) + ':Z' + intToStr(linha)].HorizontalAlignment := 4;
      Planilha.Range['C' + intToStr(linha) + ':Z' + intToStr(linha)].NumberFormat := '#.##0,00  ';
      fim := linha;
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
    Planilha.Range['S' + intToStr(linha)].formula := '=SUM(S' + intToStr(inicio) + ':S' + intToStr(fim) + ')';
    Planilha.Range['T' + intToStr(linha)].formula := '=SUM(T' + intToStr(inicio) + ':T' + intToStr(fim) + ')';
    Planilha.Range['U' + intToStr(linha)].formula := '=SUM(U' + intToStr(inicio) + ':U' + intToStr(fim) + ')';
    Planilha.Range['V' + intToStr(linha)].formula := '=SUM(V' + intToStr(inicio) + ':V' + intToStr(fim) + ')';
    Planilha.Range['W' + intToStr(linha)].formula := '=SUM(W' + intToStr(inicio) + ':W' + intToStr(fim) + ')';
    Planilha.Range['X' + intToStr(linha)].formula := '=SUM(X' + intToStr(inicio) + ':X' + intToStr(fim) + ')';
    Planilha.Range['Y' + intToStr(linha)].formula := '=SUM(Y' + intToStr(inicio) + ':Y' + intToStr(fim) + ')';

    Planilha.Range['C' + intToStr(linha) + ':Y' + intToStr(linha)].Font.Bold := 1;
    Planilha.Range['C' + intToStr(linha) + ':Y' + intToStr(linha)].Borders.LineStyle := 1;

    totalJuros := 0;
    for I := 0 to 300 do
      totalJuros := totalJuros + FluxoItensMeses[23,I];

    Planilha.cells[linha + 1,3] := totalJuros;



end;

function TViab_FluxoAll.calculaCustoConstrucao(idEstudo : Integer) : Real;
var
  qr : TZquery;
  Area, Custo_M2, Area_Total_Equiv_Perc, aPermutada
  : Real;
  xxx, Tp_Custo_m2, tipoPrecoVenda : Integer;
begin
  Area_Total_Equivalente := Round(areaRealTotal * VB_Area_Equivalente_Perc) / 100;
  Custo_m2 := VB_Custo_M2_Valor;
  Tp_Custo_m2 := VB_Custo_M2_Tipo;

  Custo_Construcao := 0;
  Custo_M2_Real := 0;
  Custo_M2_Priv := 0;
  Custo_M2_Equiv := 0;
  areaRealTotal := 0;
  areaPrivTotal := 0;


  qr := DM.getQuery;
  with qr do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select');
      SQL.Add('tipo_preco_venda, area_permutada');
      SQL.Add('from viab_estudos');
      SQL.Add('where id_estudo = :idEstudo');
      ParamByName('idEstudo').AsInteger := idEstudo;
      Open;
      tipoPrecoVenda := FieldByName('tipo_preco_venda').AsInteger;
      aPermutada := FieldByName('area_permutada').AsFloat;
      Close;
      SQL.Clear;
      SQL.Add('select');
      SQL.Add('*');
      SQL.Add('from viab_config');
      SQL.Add('where id_estudo = :idEstudo');
      ParamByName('idEstudo').AsInteger := idEstudo;
      Open;
      First;
      while not EOF do
        begin
          areaPrivTotal := areaPrivTotal + FieldByName('config_area_priv').AsFloat;
          areaRealTotal := areaRealTotal + FieldByName('config_area_real').AsFloat;
          Next;
        end;


    end;



  case Tp_Custo_m2 of
    1: Area_Construcao := areaRealTotal;
    2: Area_Construcao := areaPrivTotal;
    3: Area_Construcao := Area_Total_Equivalente;
  end;

  qr:= DM.getQuery;
  with qr do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select');

      SQL.Add('*');
      SQL.Add('from viab_constru');
      SQL.Add('where id_estudo = :idEstudo');
      ParamByName('idEstudo').AsInteger := idEstudo;
      Open;
      First;
      while not EOF do
        begin
          Custo_Construcao := Custo_Construcao +
                    Round(Area_Construcao *
                    FieldByName('CONSTRU_PERC').AsFloat *
                    FieldByName('CUSTO_M2').AsFloat)/100;

          Next;
        end;
    end;

  result := Custo_Construcao;

  DM.freeQuery(qr);
end;


end.
