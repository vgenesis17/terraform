resource "kubernetes_config_map" "fluentbit_config" {
  metadata {
    name      = "fluent-bit-config"
    namespace = kubernetes_namespace.logging.metadata[0].name
  }

  data = {
    "fluent-bit.conf" = <<EOT
[SERVICE]
    Flush        1
    Daemon       Off
    Log_Level    trace

[INPUT]
    Name         tail
    Path              /var/log/containers/*.log
    Tag               kube.*
    Refresh_Interval  5
    Skip_Long_Lines   On
    mem_buf_limit  500MB
    Read_from_Head On

[FILTER]
    Name              kubernetes
    Match             kube.*
    kube_tag_prefix kube.var.log.containers.
    Kube_URL    https://kubernetes.default.svc:443
    Kube_CA_File /var/run/secrets/kubernetes.io/serviceaccount/ca.crt
    Kube_Token_File /var/run/secrets/kubernetes.io/serviceaccount/token
    Merge_Log   On

[OUTPUT]
    Name         splunk
    Match        kube.*
    Host         splunk.${kubernetes_namespace.logging.metadata[0].name}.svc.cluster.local
    Port         8088
    TLS          On
    TLS.Verify   Off
    splunk_token ${kubernetes_secret.splunk_hec.data["token"]}
    Retry_Limit     False
    net.keepalive   Off
    event_index        main
    event_sourcetype   kube:container
EOT
  }
}