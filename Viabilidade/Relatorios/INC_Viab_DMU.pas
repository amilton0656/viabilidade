unit INC_Viab_DMU;

interface

uses
  SysUtils, Classes, RpRender, RpRenderPDF, RpBase, RpSystem, RpRave, RpDefine,
  RpCon, RpConDS;

type
  TINC_Viab_DM = class(TDataModule)
    aaa: TRvDataSetConnection;
    bbb: TRvProject;
    RvSys_VIAB: TRvSystem;
    RvRenderPDF1: TRvRenderPDF;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  INC_Viab_DM: TINC_Viab_DM;

implementation

{$R *.dfm}

end.
