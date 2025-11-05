docker run -it --rm --gpus all --shm-size=64g \
  --name awml -p 6006:6006 \
  -v $PWD/:/workspace \
  -v /data/sata0_8T/ntt/fy25/20250924/data:/data \
  -v /data/sata0_8T/ntt/fy25/20250924/configs:/configs \
  -v /data/sata0_8T/ntt/fy25/20250924/checkpoints:/checkpoints \
  -e CUBLAS_WORKSPACE_CONFIG=:4096:8 \
  autoware-ml:v2.3
