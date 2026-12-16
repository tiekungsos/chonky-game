FROM node:22-bookworm-slim
WORKDIR /app
ENV NODE_ENV=production HOST=0.0.0.0 PORT=3874 GAME_SLUG=chonky NAKA_REQUIRED=1 RESULT_PATH=/data/pending-results.json LEAGUE_FILE=/data/league.json
RUN mkdir -p /data && chown node:node /data
ADD chonky-v20.tar.gz ./
USER node
EXPOSE 3874
HEALTHCHECK --interval=15s --timeout=4s --start-period=10s --retries=3 CMD ["node","-e","fetch('http://127.0.0.1:'+process.env.PORT+'/readyz',{signal:AbortSignal.timeout(3000)}).then(r=>process.exit(r.ok?0:1)).catch(()=>process.exit(1))"]
CMD ["node","server.cjs"]
