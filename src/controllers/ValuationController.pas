unit ValuationController;

interface

uses
  Horse,
  System.Classes;

type
  TValuationController = class
  public
    class procedure GetValuation(
      Req: THorseRequest;
      Res: THorseResponse;
      Next: TProc
    );
  end;

implementation

uses
  ValuationService,
  ValuationResponse;

class procedure TValuationController.GetValuation(
  Req: THorseRequest;
  Res: THorseResponse;
  Next: TProc
);
var
  Response: TValuationResponse;
begin
  Response := TValuationService.Calculate(Req.Params['ticker']);
  Res.Send(Response.ToJSON);
end;

end.
