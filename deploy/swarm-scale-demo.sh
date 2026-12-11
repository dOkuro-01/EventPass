#!/usr/bin/env bash
set -euo pipefail

service="${1:-api-gateway}"
replicas="${2:-3}"

if [[ ! "$replicas" =~ ^[1-5]$ ]]; then
  echo "Indica entre 1 y 5 réplicas." >&2
  exit 2
fi
if [[ "$service" != "api-gateway" && "$service" != "eventos" ]]; then
  echo "Solo se escalan servicios stateless: api-gateway o eventos." >&2
  exit 2
fi
if [[ "$(docker info --format '{{.Swarm.ControlAvailable}}')" != "true" ]]; then
  echo "Ejecuta este script en un nodo manager Swarm." >&2
  exit 1
fi

docker service scale "eventpass_${service}=${replicas}"

for attempt in {1..60}; do
  ready="$(docker service ls --filter "name=eventpass_${service}" --format '{{.Replicas}}')"
  if [[ "$ready" == "$replicas/$replicas" ]]; then
    echo "Réplicas listas: $ready"
    docker service ps "eventpass_${service}"
    if [[ "$service" == "api-gateway" ]]; then
      for request in {1..10}; do
        status="$(curl -sS -o /dev/null -w '%{http_code}' --max-time 5 \
          http://127.0.0.1:8080/api/eventos)"
        [[ "$status" == "200" ]] || {
          echo "La prueba HTTP $request respondió $status, se esperaba 200." >&2
          exit 1
        }
      done
      echo "Diez solicitudes HTTP respondieron 200 con $ready réplicas."
    fi
    exit 0
  fi
  sleep 5
done

echo "Tiempo agotado esperando $replicas réplicas de eventpass_${service}." >&2
docker service ps --no-trunc "eventpass_${service}" >&2 || true
exit 1
