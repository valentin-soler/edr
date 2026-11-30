BASE_URL="http://10.10.10.103"

for chemin in /.env /.git/HEAD /.git/config /.env.bak /backup.zip /config.php.bak; do
  printf '%s ' "$(date -Is)"
  curl -sS --max-time 3 -o /dev/null \
    -w '%{http_code} %{url_effective}\n' "${BASE_URL}${chemin}"
  sleep 1
done