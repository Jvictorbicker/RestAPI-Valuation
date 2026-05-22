unit ValuationResponse;

interface

uses
  System.JSON,
  System.SysUtils;

type
  TValuationResponse = class
  private
    FTicker: string;
    FCurrentPrice: Double;
    FBookValuePerShare: Double;
    FFairPrice: Double;
    FIsCheap: Boolean;
  public
    constructor Create(
      const ATicker: string;
      ACurrentPrice: Double;
      ABookValuePerShare: Double;
      AFairPrice: Double;
      AIsCheap: Boolean
    );
    function ToJSON: string;
    property Ticker: string read FTicker;
    property CurrentPrice: Double read FCurrentPrice;
    property BookValuePerShare: Double read FBookValuePerShare;
    property FairPrice: Double read FFairPrice;
    property IsCheap: Boolean read FIsCheap;
  end;

implementation

constructor TValuationResponse.Create(
  const ATicker: string;
  ACurrentPrice: Double;
  ABookValuePerShare: Double;
  AFairPrice: Double;
  AIsCheap: Boolean
);
begin
  FTicker := ATicker;
  FCurrentPrice := ACurrentPrice;
  FBookValuePerShare := ABookValuePerShare;
  FFairPrice := AFairPrice;
  FIsCheap := AIsCheap;
end;

function TValuationResponse.ToJSON: string;
var
  Json: TJSONObject;
begin
  Json := TJSONObject.Create;
  try
    Json.AddPair('ticker', FTicker);
    Json.AddPair('currentPrice', TJSONNumber.Create(FCurrentPrice));
    Json.AddPair('bookValuePerShare', TJSONNumber.Create(FBookValuePerShare));
    Json.AddPair('fairPrice', TJSONNumber.Create(FFairPrice));
    Json.AddPair('isCheap', TJSONBool.Create(FIsCheap));
    Result := Json.ToString;
  finally
    Json.Free;
  end;
end;

end.
