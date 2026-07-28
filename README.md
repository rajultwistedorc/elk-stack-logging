# ELK Stack Logging

Docker Compose deployment of Elasticsearch, Logstash, Kibana, Filebeat, and Metricbeat.

## Architecture

```text
Apps/Containers -> Filebeat -> Logstash -> Elasticsearch <- Metricbeat
                              ^                    |
                         TCP :5000                  v
                         nginx logs              Kibana :5601
```

## Index patterns

- `logs-*` — general application logs
- `nginx-logs-*` — parsed nginx access logs

## Quick start

```bash
export ELASTIC_PASSWORD=changeme
make up
make setup
bash scripts/test-logs.sh
open http://localhost:5601
```

## License

MIT

## Live Screenshots

### Kibana Dashboard
![Kibana](screenshots/kibana.png)

### Elasticsearch
![Elasticsearch](screenshots/elasticsearch.png)

## Live Screenshots

### Kibana Dashboard
![Kibana](screenshots/kibana.png)

### Elasticsearch
![Elasticsearch](screenshots/elasticsearch.png)
