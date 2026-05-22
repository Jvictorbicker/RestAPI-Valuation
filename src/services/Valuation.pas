unit Valuation;

interface

type
  TValuation = class
  public
    function CalculateFairPricePVP(
      BookValue: Double;
      PVPFair: Double
    ): Double;

    function AreCheap(
      CurrentPrice: Double;
      FairPrice: Double
    ): Boolean;
  end;

implementation

function TValuation.CalculateFairPricePVP(
  BookValue: Double;
  PVPFair: Double
): Double;
begin
  Result := BookValue * PVPFair;
end;

function TValuation.AreCheap(
  CurrentPrice: Double;
  FairPrice: Double
): Boolean;
begin
  Result := CurrentPrice < FairPrice;
end;

end.