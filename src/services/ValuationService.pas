unit ValuationService;

interface

uses
 System.SysUtils,
  ValuationResponse;

type
  TValuationService = class
  public
    class function Calculate(
      const Ticker: string
    ): TValuationResponse;
  end;

implementation

uses
  System.JSON,
  ApiCall,
  Valuation;

class function TValuationService.Calculate(
  const Ticker: string
): TValuationResponse;
var
  Root: TJSONObject;
  Results: TJSONArray;
  Item: TJSONObject;

  CurrentPrice: Double;
  BookValue: Double;
  FairPrice: Double;
  Cheap: Boolean;

  Valuation: TValuation;
begin
  Root := TApiCall.ReadApi(Ticker);

  Results := Root.GetValue<TJSONArray>('results');

  Item := Results.Items[0] as TJSONObject;

  CurrentPrice :=
    Item.GetValue<Double>('regularMarketPrice');

  BookValue :=
    Item.GetValue<TJSONObject>('defaultKeyStatistics')
      .GetValue<Double>('bookValue');

  Valuation := TValuation.Create;

  FairPrice :=
    Valuation.CalculateFairPricePVP(BookValue, 1.0);

  Cheap :=
    Valuation.AreCheap(CurrentPrice, FairPrice);

  Result := TValuationResponse.Create(
    UpperCase(Ticker),
    CurrentPrice,
    BookValue,
    FairPrice,
    Cheap
  );
end;

end.