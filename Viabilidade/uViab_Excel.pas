unit uViab_Excel;

interface

uses
  DBClient, uDataModule, ComObj;

type
  TViab_Excel = class

  procedure Fluxo(CDS : TClientDataSet);
  procedure CustosAll(CDS : TClientDataSet);
  end;

implementation

procedure TViab_Excel.Fluxo(CDS : TClientDataSet);
var
  Planilha : OLEvariant;
  linha : Integer;
begin
  Planilha := CreateOleObject('Excel.Application');
  Planilha.Workbooks.Add;
  Planilha.Caption := 'Tabela de Vendas';
  Planilha.DisplayAlerts := False;
  Planilha.Visible := True;

  linha := 1;

  Planilha.cells[linha,1] := 'mes';
  Planilha.cells[linha,2] := 'receitas';
  Planilha.cells[linha,3] := 'custos';
  Planilha.cells[linha,4] := 'prod_rec';
  Planilha.cells[linha,5] := 'prod_desemb';
  Planilha.cells[linha,6] := 'prod_juros';
  Planilha.cells[linha,7] := 'capgiro_juros';
  Planilha.cells[linha,8] := 'disponivel';
  Planilha.cells[linha,9] := 'capgiro_desemb';
  Planilha.cells[linha,10] := 'capgiro_aporte';
  Planilha.cells[linha,11] := 'capgiro_saldo';
  Planilha.cells[linha,12] := 'saldo_mes';
  linha := linha + 1;
  with CDS do
    begin
      First;
      while not EOF do
        begin
          linha := linha + 1;
          Planilha.cells[linha,1] := FieldByName('mes').AsInteger;
          Planilha.cells[linha,2] := FieldByName('receitas').AsFloat;
          Planilha.cells[linha,3] := FieldByName('custos').AsFloat;
          Planilha.cells[linha,4] := FieldByName('prod_rec').AsFloat;
          Planilha.cells[linha,5] := FieldByName('prod_desemb').AsFloat;
          Planilha.cells[linha,6] := FieldByName('prod_juros').AsFloat;
          Planilha.cells[linha,7] := FieldByName('capgiro_juros').AsFloat;
          Planilha.cells[linha,8] := FieldByName('disponivel').AsFloat;
          Planilha.cells[linha,9] := FieldByName('capgiro_desemb').AsFloat;
          Planilha.cells[linha,10] := FieldByName('capgiro_aporte').AsFloat;
          Planilha.cells[linha,11] := FieldByName('capgiro_saldo').AsFloat;
          Planilha.cells[linha,12] := FieldByName('saldo_mes').AsFloat;
          Next;
        end;
    end;
end;

procedure TViab_Excel.CustosAll(CDS : TClientDataSet);
var
  Planilha : OLEvariant;
  linha : Integer;
begin
  Planilha := CreateOleObject('Excel.Application');
  Planilha.Workbooks.Add;
  Planilha.Caption := 'Tabela de Vendas';
  Planilha.DisplayAlerts := False;
  Planilha.Visible := True;

  linha := 1;

  Planilha.cells[linha,1] := 'mes';
  Planilha.cells[linha,2] := 'mex';
  Planilha.cells[linha,3] := 'construcao';
  Planilha.cells[linha,4] := 'projetos';
  Planilha.cells[linha,5] := 'tx_adm';
  Planilha.cells[linha,6] := 'assistencia';
  Planilha.cells[linha,7] := 'marketing';
  Planilha.cells[linha,8] := 'impostos';
  Planilha.cells[linha,9] := 'ter_itbi';
  Planilha.cells[linha,10] := 'ter_desemb';
  Planilha.cells[linha,11] := 'ter_corret';
  Planilha.cells[linha,12] := 'indices';
  Planilha.cells[linha,13] := 'despesas';
  Planilha.cells[linha,14] := 'total';
  linha := linha + 1;
  with CDS do
    begin
      First;
      while not EOF do
        begin
          linha := linha + 1;
          Planilha.cells[linha,1] := FieldByName('mes').AsInteger;
          Planilha.cells[linha,2] := FieldByName('receitas').AsFloat;
          Planilha.cells[linha,3] := FieldByName('custos').AsFloat;
          Planilha.cells[linha,4] := FieldByName('prod_rec').AsFloat;
          Planilha.cells[linha,5] := FieldByName('prod_desemb').AsFloat;
          Planilha.cells[linha,6] := FieldByName('prod_juros').AsFloat;
          Planilha.cells[linha,7] := FieldByName('capgiro_juros').AsFloat;
          Planilha.cells[linha,8] := FieldByName('disponivel').AsFloat;
          Planilha.cells[linha,9] := FieldByName('capgiro_desemb').AsFloat;
          Planilha.cells[linha,10] := FieldByName('capgiro_aporte').AsFloat;
          Planilha.cells[linha,11] := FieldByName('capgiro_saldo').AsFloat;
          Planilha.cells[linha,12] := FieldByName('saldo_mes').AsFloat;
          Next;
        end;
    end;
end;


end.
