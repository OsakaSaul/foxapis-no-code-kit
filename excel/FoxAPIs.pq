// FoxAPIs for Excel (Power Query). In Excel: Data > Get Data > From Other Sources > Blank Query > Advanced Editor,
// paste one function at a time, name the query as shown, then Invoke it. Put your key in a one-cell named range or a parameter query called FoxAPIsKey.
// Every call returns rows with a source_url. Credits are charged by FoxAPIs for rows returned: https://foxapis.com/pricing?ref=excel

// ---- Query name: FoxAPIs_FormD   (call: FoxAPIs_FormD("CA", "2026-11-01", 25))
(state as text, dateFrom as text, rowLimit as number) as table =>
let
    Source = Json.Document(Web.Contents("https://api.foxapis.com", [
        RelativePath = "v1/raises/form-d/list",
        Query = [state = state, date_from = dateFrom, limit = Text.From(rowLimit)],
        Headers = [Authorization = "Bearer " & FoxAPIsKey]
    ])),
    Rows = Table.FromRecords(Source[rows])
in
    Rows

// ---- Query name: FoxAPIs_Layoffs   (call: FoxAPIs_Layoffs("2026-11-01", 25))
(dateFrom as text, rowLimit as number) as table =>
let
    Source = Json.Document(Web.Contents("https://api.foxapis.com", [
        RelativePath = "v1/layoffs/list",
        Query = [date_from = dateFrom, limit = Text.From(rowLimit)],
        Headers = [Authorization = "Bearer " & FoxAPIsKey]
    ])),
    Rows = Table.FromRecords(Source[rows])
in
    Rows

// ---- Query name: FoxAPIs_Company   (call: FoxAPIs_Company("Acme"))
(name as text) as table =>
let
    Source = Json.Document(Web.Contents("https://api.foxapis.com", [
        RelativePath = "v1/companies/search",
        Query = [q = name, page_size = "10"],
        Headers = [Authorization = "Bearer " & FoxAPIsKey]
    ])),
    Rows = Table.FromRecords(Source)
in
    Rows
