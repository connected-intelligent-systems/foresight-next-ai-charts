# ForeSightNEXT nilm

![Version: 0.2.0](https://img.shields.io/badge/Version-0.2.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 0.3.0](https://img.shields.io/badge/AppVersion-0.3.0-informational?style=flat-square)

## Install

Build the image from [foresight-next-ai-services](https://github.com/connected-intelligent-systems/foresight-next-ai-services)
with `./build-images.sh`. Load it into your cluster nodes or use `--registry`
and pass the generated values. From the charts repository root run

```sh
helm upgrade --install nilm ./charts/nilm \
  -f ../foresight-next-ai-services/.generated/nilm.yaml \
  --set appliance=kettle --set household=5
```

An image digest takes precedence over the tag. See the [MIT license](LICENSE).

## Source Code

* <https://github.com/connected-intelligent-systems/foresight-next-ai-services>

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` |  |
| appliance | string | `"dishwasher"` | Sets the appliance type for the NILM service. One of: "dishwasher", "fridge-freezer", "washing-machine", "kettle", "microwave", "tv" |
| autoscaling.enabled | bool | `false` |  |
| autoscaling.maxReplicas | int | `100` |  |
| autoscaling.minReplicas | int | `1` |  |
| autoscaling.targetCPUUtilizationPercentage | int | `80` |  |
| fullnameOverride | string | `""` |  |
| household | string | `"5"` | Set the household of the pretrained NILM model. One of: "5", "9" |
| image.digest | string | `""` | Optional sha256 digest from build-images.sh. Takes precedence over the tag. |
| image.pullPolicy | string | `"IfNotPresent"` |  |
| image.repository | string | `"localhost/foresight-next-ai-services/nilm"` |  |
| image.tag | string | `""` | Defaults to the chart appVersion. |
| imagePullSecrets | list | `[]` |  |
| ingress.annotations | object | `{}` |  |
| ingress.className | string | `""` |  |
| ingress.enabled | bool | `false` |  |
| ingress.hosts[0].host | string | `"chart-example.local"` |  |
| ingress.hosts[0].paths[0].path | string | `"/"` |  |
| ingress.hosts[0].paths[0].pathType | string | `"ImplementationSpecific"` |  |
| ingress.tls | list | `[]` |  |
| nameOverride | string | `""` |  |
| nodeSelector | object | `{}` |  |
| podAnnotations | object | `{}` |  |
| podSecurityContext | object | `{}` |  |
| replicaCount | int | `1` |  |
| resources | object | `{}` |  |
| securityContext | object | `{}` |  |
| service.port | int | `8000` |  |
| service.type | string | `"ClusterIP"` |  |
| serviceAccount.annotations | object | `{}` |  |
| serviceAccount.create | bool | `true` |  |
| serviceAccount.name | string | `""` |  |
| tolerations | list | `[]` |  |
