<?php
// Ouest-France Article API – PHP example (ext-curl)
// Usage: PILOTERR_API_KEY=your-key php article.php

$params = http_build_query([
    'query' => 'https://www.ouest-france.fr/leditiondusoir/2026-12-04/comment-fabrique-t-on-le-sucre-on-a-visite-l-une-des-19-usines-francaises-voici-les-secrets-d-une-recette-inchangee-depuis-200-ans-2089cbff-84ff-4c2f-b57a-4768c710c90d',
]);

$ch = curl_init('https://api.piloterr.com/v2/ouestfrance/article?' . $params);
curl_setopt_array($ch, [
    CURLOPT_RETURNTRANSFER => true,
    CURLOPT_TIMEOUT => 120,
    CURLOPT_HTTPHEADER => ['x-api-key: ' . getenv('PILOTERR_API_KEY')],
]);

$body = curl_exec($ch);
$status = curl_getinfo($ch, CURLINFO_HTTP_CODE);
curl_close($ch);

if ($status !== 200) {
    fwrite(STDERR, "Piloterr error $status: $body\n");
    exit(1);
}

$data = json_decode($body, true);
echo json_encode($data, JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE), PHP_EOL;
