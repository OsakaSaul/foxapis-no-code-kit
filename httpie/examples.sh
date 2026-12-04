# HTTPie examples for FoxAPIs. Key: https://foxapis.com/trial?ref=httpie . Credits are charged for rows returned: https://foxapis.com/pricing?ref=httpie
export FOXAPIS_KEY=your-key-here
http https://api.foxapis.com/v1/raises/form-d/list state==CA limit==10 "Authorization: Bearer $FOXAPIS_KEY"
http https://api.foxapis.com/v1/layoffs/list date_from==2026-11-01 limit==10 "Authorization: Bearer $FOXAPIS_KEY"
http https://api.foxapis.com/v1/companies/search q==Acme page_size==5 "Authorization: Bearer $FOXAPIS_KEY"
http POST https://api.foxapis.com/v1/executive_changes filed_from=2026-11-25 page_size:=5 "Authorization: Bearer $FOXAPIS_KEY"
# Next page of a list: add cursor==<next_cursor from the last answer>. A pull that finds nothing new returns no rows and costs nothing.
