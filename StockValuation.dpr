program StockValuationAPI;
{$APPTYPE CONSOLE}
uses
  System.SysUtils,
  Horse,
  ApiCall in 'src\repositories\ApiCall.pas',
  Valuation in 'src\services\Valuation.pas',
  ValuationService in 'src\services\ValuationService.pas',
  ValuationResponse in 'src\model\ValuationResponse.pas',
  ValuationController in 'src\controllers\ValuationController.pas';

begin
  THorse.Get('/api/valuation/:ticker',
    TValuationController.GetValuation);

  THorse.Listen(9000,
    procedure
    begin
      Writeln('Servidor online na porta 9000');
    end);
end.
