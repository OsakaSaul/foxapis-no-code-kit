// FoxAPIs for Airtable: Scripting extension (no marketplace, no review). In your base: Extensions > Add an extension > Scripting, paste this, Run.
// Fills a table called "Form D raises" (fields: Issuer, State, Filed, Offering USD, Source) with the newest filings. Every row has its source link.
// Put your key in the script's settings input (input.config) named apiKey. Credits are charged by FoxAPIs for rows returned: https://foxapis.com/pricing?ref=airtable
const cfg = input.config({
  title: 'FoxAPIs: new Form D raises',
  items: [
    input.config.text('apiKey', { label: 'FoxAPIs key (free: https://foxapis.com/trial?ref=airtable)' }),
    input.config.text('state', { label: 'US state, two letters' }),
    input.config.number('limit', { label: 'How many rows (max 50)' }),
  ],
});
const table = base.getTable('Form D raises');
const url = 'https://api.foxapis.com/v1/raises/form-d/list?state=' + encodeURIComponent(cfg.state || '') + '&limit=' + Math.min(50, cfg.limit || 10);
const res = await fetch(url, { headers: { Authorization: 'Bearer ' + cfg.apiKey } });
if (!res.ok) throw new Error('FoxAPIs answered ' + res.status + '. Check the key.');
const body = await res.json();
const known = new Set((await table.selectRecordsAsync({ fields: ['Source'] })).records.map((r) => r.getCellValueAsString('Source')));
const fresh = (body.rows || []).filter((r) => !known.has(r.source_url));
for (let i = 0; i < fresh.length; i += 50) {
  await table.createRecordsAsync(fresh.slice(i, i + 50).map((r) => ({
    fields: { Issuer: r.issuer || '', State: r.state || '', Filed: r.filed || '', 'Offering USD': Number(r.offering_usd) || null, Source: r.source_url || '' },
  })));
}
output.text(fresh.length + ' new rows added, ' + ((body.rows || []).length - fresh.length) + ' already there.');
