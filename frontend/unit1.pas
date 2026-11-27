unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ComCtrls, Grids,
  StdCtrls;

type

  { TForm1 }

  TForm1 = class(TForm)
    brnCadastrar: TButton;
    btnExcluir: TButton;
    btnEditar: TButton;
    btnSalvar: TButton;
    btnCancelar: TButton;
    PageControl1: TPageControl;
    StringGrid1: TStringGrid;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    procedure brnCadastrarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private

  public

  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
     PageControl1.ActivePage := TabSheet1;
end;

procedure TForm1.brnCadastrarClick(Sender: TObject);
begin
     PageControl1.ActivePage := TabSheet2;
end;

procedure TForm1.btnCancelarClick(Sender: TObject);
begin
      PageControl1.ActivePage := TabSheet1;
end;

procedure TForm1.btnEditarClick(Sender: TObject);
begin
     PageControl1.ActivePage := TabSheet2;
end;

procedure TForm1.btnExcluirClick(Sender: TObject);
begin

end;

procedure TForm1.btnSalvarClick(Sender: TObject);
begin
      PageControl1.ActivePage := TabSheet1;
end;

end.

