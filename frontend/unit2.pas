unit Unit2;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, Unit1, fphttpclient, fpjson, jsonparser;

type

  { TForm11 }

  TForm11 = class(TForm1)
    CheckBox1: TCheckBox;
    ComboBox1: TComboBox;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    Edit6: TEdit;
    Edit7: TEdit;
    Edit8: TEdit;
    Label1: TLabel;
    Label10: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    procedure brnCadastrarClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure CarregarClientes;
    procedure FormCreate(Sender: TObject);
  private

  public

  end;

var
  Form11: TForm11;

implementation

{$R *.lfm}

{ TForm11 }

procedure TForm11.brnCadastrarClick(Sender: TObject);
begin
  Edit1.Clear;
  Edit2.Clear;
  Edit3.Clear;
  Edit4.Clear;
  Edit5.Clear;
  Edit6.Clear;
  Edit7.Clear;
  Edit8.Clear;

  ComboBox1.ItemIndex := -1;
  CheckBox1.Checked := True;

  inherited;
end;

procedure TForm11.btnEditarClick(Sender: TObject);
var
  Linha: Integer;
begin
  Linha := StringGrid1.Row;

  if Linha <= 0 then
  begin
    ShowMessage('Selecione um cliente para editar.');
    Exit;
  end;

  Edit1.Text := StringGrid1.Cells[0, Linha]; // ID
  Edit2.Text := StringGrid1.Cells[1, Linha]; // Nome
  Edit3.Text := StringGrid1.Cells[2, Linha]; // CPF/CNPJ
  ComboBox1.Text := StringGrid1.Cells[3, Linha]; // Tipo
  Edit4.Text := StringGrid1.Cells[4, Linha]; // Email
  Edit5.Text := StringGrid1.Cells[5, Linha]; // Cidade
  Edit6.Text := StringGrid1.Cells[6, Linha]; // UF
  Edit7.Text := StringGrid1.Cells[7, Linha]; // Limite Crédito

  CheckBox1.Checked :=
    StringGrid1.Cells[8, Linha] = 'Sim';

  Edit8.Text := StringGrid1.Cells[9, Linha]; // Data Cadastro

  inherited;
end;

procedure TForm11.btnExcluirClick(Sender: TObject);
var
  Http: TFPHTTPClient;
  Linha: Integer;
  IdCliente: String;
begin
  Linha := StringGrid1.Row;

  if Linha <= 0 then
  begin
    ShowMessage('Selecione um cliente para excluir.');
    Exit;
  end;

  IdCliente := StringGrid1.Cells[0, Linha];

  if MessageDlg(
    'Deseja realmente excluir este cliente?',
    mtConfirmation,
    [mbYes, mbNo],
    0
  ) = mrYes then
  begin
    Http := TFPHTTPClient.Create(nil);

    try
      Http.Delete(
        'http://localhost:8080/clientes/' + IdCliente
      );

      ShowMessage('Cliente excluído com sucesso!');

      CarregarClientes;
    finally
      Http.Free;
    end;
  end;
end;

procedure TForm11.btnSalvarClick(Sender: TObject);
var
  Http: TFPHTTPClient;
  Corpo: TStringStream;
  Json: String;
  Resposta: String;
begin
  Json :=
    '{' +
    '"nome":"' + Edit2.Text + '",' +
    '"cpfCnpj":"' + Edit3.Text + '",' +
    '"tipo":"' + ComboBox1.Text + '",' +
    '"email":"' + Edit4.Text + '",' +
    '"cidade":"' + Edit5.Text + '",' +
    '"uf":"' + Edit6.Text + '",' +
    '"limiteCredito":' + Edit7.Text + ',' +
    '"ativo":' + LowerCase(BoolToStr(CheckBox1.Checked, True)) + ',' +
    '"dataCadastro":"' + Edit8.Text + '"' +
    '}';

  Http := TFPHTTPClient.Create(nil);
  Corpo := TStringStream.Create(Json);

  try
    Http.AddHeader('Content-Type', 'application/json');
    Http.RequestBody := Corpo;

    if Edit1.Text = '' then
  Resposta := Http.Post('http://localhost:8080/clientes')
else
  Resposta := Http.Put(
    'http://localhost:8080/clientes/' + Edit1.Text
  );

    ShowMessage('Cliente salvo com sucesso!');

    CarregarClientes;

    inherited;
  finally
    Corpo.Free;
    Http.Free;
  end;
end;

procedure TForm11.CarregarClientes;
var
  Http: TFPHTTPClient;
  Resposta: String;
  Dados: TJSONData;
  Lista: TJSONArray;
  Cliente: TJSONObject;
  i: Integer;
begin
  Http := TFPHTTPClient.Create(nil);

  try
    Resposta := Http.Get('http://localhost:8080/clientes');

    Dados := GetJSON(Resposta);

    try
      Lista := TJSONArray(Dados);

      StringGrid1.ColCount := 10;
      StringGrid1.FixedRows := 1;
      StringGrid1.RowCount := Lista.Count + 1;

      StringGrid1.Cells[0, 0] := 'ID';
      StringGrid1.Cells[1, 0] := 'Nome';
      StringGrid1.Cells[2, 0] := 'CPF/CNPJ';
      StringGrid1.Cells[3, 0] := 'Tipo';
      StringGrid1.Cells[4, 0] := 'Email';
      StringGrid1.Cells[5, 0] := 'Cidade';
      StringGrid1.Cells[6, 0] := 'UF';
      StringGrid1.Cells[7, 0] := 'Limite Crédito';
      StringGrid1.Cells[8, 0] := 'Ativo';
      StringGrid1.Cells[9, 0] := 'Data Cadastro';

      for i := 0 to Lista.Count - 1 do
      begin
        Cliente := TJSONObject(Lista.Items[i]);

        StringGrid1.Cells[0, i + 1] := Cliente.Get('id', 0).ToString;
        StringGrid1.Cells[1, i + 1] := Cliente.Get('nome', '');
        StringGrid1.Cells[2, i + 1] := Cliente.Get('cpfCnpj', '');
        StringGrid1.Cells[3, i + 1] := Cliente.Get('tipo', '');
        StringGrid1.Cells[4, i + 1] := Cliente.Get('email', '');
        StringGrid1.Cells[5, i + 1] := Cliente.Get('cidade', '');
        StringGrid1.Cells[6, i + 1] := Cliente.Get('uf', '');
        StringGrid1.Cells[7, i + 1] := FloatToStr(Cliente.Get('limiteCredito', 0.0));

        if Cliente.Get('ativo', False) then
          StringGrid1.Cells[8, i + 1] := 'Sim'
        else
          StringGrid1.Cells[8, i + 1] := 'Não';

        StringGrid1.Cells[9, i + 1] := Cliente.Get('dataCadastro', '');
      end;

    finally
      Dados.Free;
    end;

  finally
    Http.Free;
  end;
end;

procedure TForm11.FormCreate(Sender: TObject);
begin
  inherited;
  CarregarClientes;
end;

end.

