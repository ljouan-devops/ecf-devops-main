# Exemples de requêtes Kibana (KQL) à capturer pour l'ECF

> À utiliser dans Discover après création d'un Data View (ex: `logstash-*`).

## 1) Logs du namespace default
`kubernetes.namespace : "default"`

## 2) Logs du namespace observability
`kubernetes.namespace : "observability"`

## 3) Erreurs (selon contenu des logs)
`message : ("Exception" or "ERROR" or "error")`

## 4) Logs d'un pod Spring Boot
`kubernetes.pod.name : "hello-spring*"`

## 5) Logs d'un container précis
`kubernetes.container.name : "hello-spring"`
