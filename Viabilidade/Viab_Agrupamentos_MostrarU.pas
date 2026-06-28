unit Viab_Agrupamentos_MostrarU;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, JvExDBGrids, JvDBGrid, StdCtrls, DBCtrls;

type
  TViab_Agrupamentos_Mostrar = class(TForm)
    GRID_Config: TJvDBGrid;
    ck_Fechado: TDBCheckBox;
    ck_GE: TDBCheckBox;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Viab_Agrupamentos_Mostrar: TViab_Agrupamentos_Mostrar;

implementation

uses Viab_EstudoU, Viab_ConfigU;

{$R *.dfm}

procedure TViab_Agrupamentos_Mostrar.FormActivate(Sender: TObject);
begin
  Screen.ActiveForm.Left := 100;
  Screen.ActiveForm.Top := 0;
end;

procedure TViab_Agrupamentos_Mostrar.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
  if (key = #27) then Close;
end;

end.
