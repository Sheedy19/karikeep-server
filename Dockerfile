FROM denoland/deno:bin AS deno
FROM python:3.12-slim
COPY --from=deno /deno /usr/local/bin/deno
COPY karikeep.zip /tmp/
RUN python -m zipfile -e /tmp/karikeep.zip /srv
WORKDIR /srv/karikeep
RUN pip install --no-cache-dir -r requirements.txt
CMD uvicorn app:app --host 0.0.0.0 --port ${PORT:-10000}
