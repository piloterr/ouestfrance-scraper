// Ouest-France Article API – Node.js example (Node 18+, native fetch, ES module)
// Usage: PILOTERR_API_KEY=your-key node article.mjs

const params = new URLSearchParams({
  "query": "https://www.ouest-france.fr/monde/cuba/commentaire-attaque-americaine-sur-cuba-limperialisme-chaotique-de-donald-trump-832c7c8e-02c2-11f2-a58a-82dd8596aa49",
});

const response = await fetch(`https://api.piloterr.com/v2/ouestfrance/article?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY },
  signal: AbortSignal.timeout(120_000),
});

if (!response.ok) {
  console.error(`Piloterr error ${response.status}: ${await response.text()}`);
  process.exit(1);
}

console.log(JSON.stringify(await response.json(), null, 2));
