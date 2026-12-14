# ForeSightNEXT AI charts

Version **0.2.0** deploys the self-built ForeSightNEXT images.

| Chart | Image source | Default tag |
| --- | --- | --- |
| [Aggregator](charts/aggregator/README.md) | [AI Tools](https://github.com/connected-intelligent-systems/foresight-next-ai-tools) | `0.1.0` |
| [Dispatcher](charts/dispatcher/README.md) | AI Tools | `0.1.0` |
| [Load forecasting](charts/load-forecasting/README.md) | [AI Services](https://github.com/connected-intelligent-systems/foresight-next-ai-services) | `0.3.0` |
| [NILM](charts/nilm/README.md) | AI Services | `0.3.0` |
| [Wakeup detection](charts/wakeup-detection/README.md) | AI Services | `0.3.0` |

## Install from a checkout

Install Helm and configure access to your Kubernetes cluster. These examples
assume sibling checkouts. In each source repository, run `./build-images.sh`
for local use or `./build-images.sh --registry registry.example.org/foresight`
to publish to your registry. For local builds, import the exact `localhost/…`
tags into every relevant node's container runtime. The default pull policy is
`IfNotPresent`. For private registries configure `imagePullSecrets`.

```sh
services=../foresight-next-ai-services/.generated
tools=../foresight-next-ai-tools/.generated
helm upgrade --install kettle ./charts/nilm -f "$services/nilm.yaml" \
  --set appliance=kettle --set household=5
helm upgrade --install forecast ./charts/load-forecasting -f "$services/load-forecasting.yaml"
helm upgrade --install wakeup ./charts/wakeup-detection -f "$services/wakeup-detection.yaml"
helm upgrade --install aggregator ./charts/aggregator -f "$tools/aggregator.yaml" \
  --set kafka.broker_address=kafka:9092
helm upgrade --install dispatcher ./charts/dispatcher -f "$tools/dispatcher.yaml" \
  --set kafka.broker_address=kafka:9092 --set mqtt.host=mqtt
```

Provide reachable Kafka and MQTT brokers for the tools. Adapt the example
hostnames and credentials to your environment. Use only trusted input topics
as the dispatcher sends data to the URLs in the messages. When upgrading,
check the consumer groups. The new defaults are `aggregator` and `dispatcher`.
Keep the existing `kafka.consumer_group` explicitly if you need its offsets.

## Images and upgrades

Registry builds supply `image.digest`. A digest takes precedence over
`image.tag`, which otherwise defaults to the chart's `appVersion`. Clear
`image.digest` when switching back to a tag. Do not reuse legacy registry
values during upgrades. The AI services expose `/health` on port 8000 for
the startup, readiness and liveness probes.

For NVIDIA nodes use the values from an AI Services `--gpu` build. Configure
the NVIDIA device plugin and request the GPU in your additional values file.

```yaml
resources:
  limits:
    nvidia.com/gpu: 1
nodeSelector:
  kubernetes.io/arch: amd64
```

## Chart repository and checks

After a chart version is published, it can also be installed from the Helm
repository. Check available versions before using `--version 0.2.0`.

```sh
helm repo add foresight-next-ai-charts https://connected-intelligent-systems.github.io/foresight-next-ai-charts
helm repo update foresight-next-ai-charts
helm search repo foresight-next-ai-charts --versions
```

Run `./scripts/test-charts.sh` to lint, package and render all five charts
without a cluster. Regenerate chart READMEs with `helm-docs --chart-search-root charts`.

## License and credits

Each package includes the [MIT license](LICENSE). For model and dependency
notices see the corresponding image source repository.

Sebastian Alberternst <sebastian.alberternst@dfki.de>
