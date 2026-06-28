unit Viab_Soma_Area_Admin;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, StdCtrls, Buttons, RpCon, RpConDS, RpDefine, RpRave, ExtCtrls,
  ActnList, Math, DB, DBClient, ZDataSet;

type

 Mes_Rec = record
                mesy, mex : String;
                area, vl_m2 : Real;
                end;
 Emp_Rec = record
                id : Integer;
                nome : String;
                meses : Array of Mes_Rec;
                end;

  Soma_Area_Admin_Class = Class

    public
    var
      area_total, vl_m2, vl_mes : Real;
      tamanho : Integer;
      periodo : Array of Emp_Rec;

      procedure Montar(idEstudo : Integer);

  end;

implementation

uses uDataModule, GCC_Rotinas;


{ Soma_Area_Admin_Class }

procedure Soma_Area_Admin_Class.Montar(idEstudo: Integer);
var
  I, seq, tam_empreends, tam_periodo, tam_per_emp,
  mm, aa, mes_inicio : Integer;
  dti, dtf, mex : String;
  inicio, fim : TDateTime;
  area : Real;
  qr : TZQuery;
begin
  qr := DM.getQuery;
  area_total := 0;
  with qr do
    begin
      Close;
      SQL.Clear;
      SQL.Add('select * from EMPREENDIMENTOS where CUSTO_ADM = 1 ' +
              ' order by ID_EMPREENDIMENTO');
      Open;
      First;
      inicio := Now;
      fim := Now;
      tam_empreends := RecordCount; //qtde de empreendimentos
      while not EOF do // inicio e fim do periodo total
        begin
          if FieldByName('DATA_INICIO').AsDateTime > 0 then
            inicio := MIN(inicio,FieldByName('DATA_INICIO').AsDateTime);
          if FieldByName('DATA_CONCLUSAO').AsDateTime > 0 then
            fim := MAX(fim,FieldByName('DATA_CONCLUSAO').AsDateTime);
          Next;
        end;

      //

      Close;
      SQL.Clear;
      SQL.Add('select * from VIAB_ESTUDOS where ID_ESTUDO = :ID_ESTUDO');
      ParamByName('ID_ESTUDO').AsInteger := IdEstudo;
      Open;
      if FieldByName('DATA_BASE').AsString <> '' then
        begin
          inicio := MIN(inicio,StrToDate('01/' + FieldByName('DATA_BASE').AsString));
          fim := MAX(fim,IncMonth(inicio,FieldByName('INICIO_CONSTRUCAO').AsInteger) +
                                         FieldByName('TEMPO_CONSTRUCAO').AsInteger - 1);
        end;

    end;

  DateSeparator := '/';
  ShortDateFormat := 'yyyymm';
  dti := DateToStr(inicio);
  dtf := DateToStr(fim);
  tam_periodo := Meses(StrToInt(dti),StrToInt(dtf));
  //
  SetLength(periodo,tam_empreends + 1);
  SetLength(periodo[0].meses,tam_periodo); // controle de meses
  //
  periodo[0].meses[0].mesy := dti;
  mm := StrToInt(Copy(dti,5,2)) - 1;
  aa := StrToInt(Copy(dti,1,4));
  for I := 0 to tam_periodo - 1 do   // monta meses aaaamm : string
    begin
      mm := mm + 1;
      if mm = 13 then
        begin
          mm := 1;
          aa := aa + 1;
        end;
      periodo[0].meses[I].mesy := IntToStr((aa * 100) + mm);
      mex := IntToStr((aa * 100) + mm);
      mex := Copy(mex,5,2) + '/' + Copy(mex,1,4);
      periodo[0].meses[I].mex := mex;
      periodo[0].meses[I].area := 0;
    end;

    //
  seq := 0;
  with qr do  // inclui empreendimentos
    begin
      First;
      while not EOF do
        begin
          seq := seq + 1;
          periodo[seq].id := FieldByName('ID_EMPREENDIMENTO').AsInteger;
          periodo[seq].nome := FieldByName('NOME').AsString;
          SetLength(periodo[seq].meses,tam_periodo);
          // get tamanho do periodo do empreendimento
          tam_per_emp := 0;
          if (FieldByName('DATA_INICIO').AsDateTime > 0) and
             (FieldByName('DATA_CONCLUSAO').AsDateTime > 0) then
             begin
                dti := DateToStr(FieldByName('DATA_INICIO').AsDateTime);
                dtf := DateToStr(FieldByName('DATA_CONCLUSAO').AsDateTime);
                tam_per_emp := Meses(StrToInt(dti),StrToInt(dtf));
             end;
          // get mes de inicio do periodo do empreendimento
          for I := 0 to Length(periodo[0].meses) - 1 do
            begin
              if dti = periodo[0].meses[I].mesy  then mes_inicio := I;
            end;

          area := Area_Empreend(periodo[seq].id);
          area_total := area_total + area;
          for I := mes_inicio to mes_inicio + tam_per_emp do  // inclui a area do empreend, nos meses do periodo
            begin
              periodo[seq].meses[I].area := area;
              periodo[0].meses[I].area := periodo[0].meses[I].area + area;
            end;

          Next;
        end;
    end;
  DM.freeQuery(qr);
end;

end.
