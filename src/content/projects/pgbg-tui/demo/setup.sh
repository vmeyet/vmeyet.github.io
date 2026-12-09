# Sourced by demo.tape: points pgbg at the throwaway database of demo.tape's header, under an empty home.

demo="$(mktemp -d)"
export HOME="$demo" XDG_CONFIG_HOME="$demo/.config" XDG_DATA_HOME="$demo/.local/share"
export SHOP_PGPASSWORD=demo
mkdir -p "$XDG_CONFIG_HOME/pgbg" "$XDG_DATA_HOME/pgbg/queries/shop/orders"

cat > "$XDG_CONFIG_HOME/pgbg/config.toml" <<'EOF'
[connections.shop]
tier = "local"
url = "postgres://nina@localhost:55432/shop"
password = { env = "SHOP_PGPASSWORD" }
EOF

cat > "$XDG_DATA_HOME/pgbg/queries/shop/orders/daily.sql" <<'EOF'
SELECT day, count(*) AS orders, sum(total) AS revenue
FROM orders
GROUP BY day
ORDER BY day
EOF

echo 'SELECT name, city FROM customers ORDER BY name' > "$XDG_DATA_HOME/pgbg/queries/shop/customers.sql"
cd "$demo" || return
