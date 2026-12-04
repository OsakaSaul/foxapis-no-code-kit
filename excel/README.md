# FoxAPIs in Excel (Power Query)

Three Power Query functions: Form D raises by state, layoff notices, company search. Open `FoxAPIs.pq`, paste each function into its own blank query as its header says, create a text parameter query `FoxAPIsKey` with your key (https://foxapis.com/trial?ref=excel), then invoke. No add-in, no macro, no workbook file.

The calls were tested with a test key outside Excel (HTTP 200, rows returned). The M code has NOT been run in Excel. Excel may ask you to set the data source privacy level on first use.
