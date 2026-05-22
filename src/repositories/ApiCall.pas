unit ApiCall;

interface

uses
  System.JSON;

type
  TApiCall = class
  public
    class function ReadApi(
      const Ticker: string
    ): TJSONObject;
  end;

implementation

uses
  System.Net.HttpClient,
  System.SysUtils;

class function TApiCall.ReadApi(
  const Ticker: string
): TJSONObject;
var
  Client: THTTPClient;
  Response: IHTTPResponse;

  Url: string;
begin
  Client := THTTPClient.Create;

  try
    Url :=
      'https://brapi.dev/api/quote/' +
      Ticker +
      '?modules=financialData,defaultKeyStatistics';

    Response := Client.Get(Url);

    Result :=
      TJSONObject.ParseJSONValue(
        Response.ContentAsString
      ) as TJSONObject;

  finally
    Client.Free;
  end;
end;

end.