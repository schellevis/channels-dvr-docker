docker-upload:
	docker buildx build . --platform linux/amd64,linux/arm64,linux/arm/v7,linux/arm --push -f Dockerfile -t ghcr.io/schellevis/channels-dvr

docker-upload-tve:
	docker buildx build . --platform linux/amd64,linux/arm64 --push -f Dockerfile-TVE -t ghcr.io/schellevis/channels-dvr:tve

docker-upload-arm64: docker-build-arm64
	docker push ghcr.io/schellevis/channels-dvr:arm64
docker-build-arm64:
	docker buildx build . -f Dockerfile-TVE --platform linux/arm64 -t ghcr.io/schellevis/channels-dvr:arm64 --load

docker-upload-arm:
	docker buildx build . -f Dockerfile --platform linux/arm/v7 -t ghcr.io/schellevis/channels-dvr:arm --push

docker-upload-nvidia: docker-build-nvidia
	docker push ghcr.io/schellevis/channels-dvr:nvidia
docker-build-nvidia:
	docker buildx build . --platform linux/amd64 -f Dockerfile-Nvidia -t ghcr.io/schellevis/channels-dvr:nvidia --load

.PHONY: docker-build docker-upload \
  docker-build-tve docker-upload-tve \
  docker-build-nvidia docker-upload-nvidia \
  docker-build-arm docker-upload-arm \
  docker-build-arm64 docker-upload-arm64
