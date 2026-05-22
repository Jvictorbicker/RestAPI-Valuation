unit ValuationRoutes;

interface

procedure RegisterRoutes;

implementation

uses
  Horse,
  ValuationController;

procedure RegisterRoutes;
begin
  THorse.Get('/api/valuation/:ticker',
    TValuationController.GetValuation);
end;

end.
