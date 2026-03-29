# voxtral-tts

Internal-only Voxtral TTS provider container for AetherVoice-X.

This container mirrors the proven host flow:
- `pip install -U vllm`
- `pip install git+https://github.com/vllm-project/vllm-omni.git`
- `vllm serve <model> --omni`
- plus `--enforce-eager` to avoid known torch.compile startup crashes on this lane.

## Security posture
- No published host port in `docker-compose.yml`
- Service is reachable only on Docker mesh alias `voxtral-tts-provider`

## Bring-up
```bash
cd ~/aetherpro/voice-x/experiments/voxtral-tts
cp .env.example .env
# create shared mesh once if needed
# docker network create aether-voice-mesh

docker compose up -d --build
```

## Verify inside provider repo
```bash
docker compose logs -f voxtral-tts-provider

docker compose exec voxtral-tts-provider \
  curl -sS http://127.0.0.1:8000/v1/audio/voices | jq
```

## Wire AetherVoice-X
Set in `AetherVoice-X/.env`:
```bash
VOXTRAL_TTS_BASE_URL=http://voxtral-tts-provider:8000
```

Then rebuild only core `tts` + `frontend`:
```bash
cd ~/aetherpro/voice-x/AetherVoice-X
docker compose up -d --build --force-recreate tts frontend
```
