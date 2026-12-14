# ForeSightNEXT dispatcher

![Version: 0.2.0](https://img.shields.io/badge/Version-0.2.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 0.1.0](https://img.shields.io/badge/AppVersion-0.1.0-informational?style=flat-square)

## Install

Build the image from [foresight-next-ai-tools](https://github.com/connected-intelligent-systems/foresight-next-ai-tools)
with `./build-images.sh`. Load it into your cluster nodes or use `--registry`
and pass the generated values. From the charts repository root run

```sh
helm upgrade --install dispatcher ./charts/dispatcher \
  -f ../foresight-next-ai-tools/.generated/dispatcher.yaml \
  --set kafka.broker_address=kafka:9092 --set mqtt.host=mqtt
```

An image digest takes precedence over the tag. See the [MIT license](LICENSE).

## Source Code

* <https://github.com/connected-intelligent-systems/foresight-next-ai-tools>

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` |  |
| autoscaling.enabled | bool | `false` |  |
| autoscaling.maxReplicas | int | `100` |  |
| autoscaling.minReplicas | int | `1` |  |
| autoscaling.targetCPUUtilizationPercentage | int | `80` |  |
| fullnameOverride | string | `""` |  |
| image.digest | string | `""` | Optional sha256 digest from build-images.sh. Takes precedence over the tag. |
| image.pullPolicy | string | `"IfNotPresent"` |  |
| image.repository | string | `"localhost/foresight-next-ai-tools/dispatcher"` |  |
| image.tag | string | `""` | Defaults to the chart appVersion. |
| imagePullSecrets | list | `[]` |  |
| kafka.auto_offset_reset | string | `"earliest"` |  |
| kafka.broker_address | string | `"localhost:9094"` |  |
| kafka.consumer_group | string | `"dispatcher"` |  |
| kafka.input_topic_name | string | `"aggregated-power-data"` |  |
| mqtt.enable_tls | bool | `false` |  |
| mqtt.host | string | `"localhost"` |  |
| mqtt.password | string | `""` |  |
| mqtt.port | int | `1883` |  |
| mqtt.username | string | `""` |  |
| nameOverride | string | `""` |  |
| nodeSelector | object | `{}` |  |
| podAnnotations | object | `{}` |  |
| podSecurityContext | object | `{}` |  |
| replicaCount | int | `1` |  |
| resources | object | `{}` |  |
| securityContext | object | `{}` |  |
| serviceAccount.annotations | object | `{}` |  |
| serviceAccount.create | bool | `true` |  |
| serviceAccount.name | string | `""` |  |
| tolerations | list | `[]` |  |
