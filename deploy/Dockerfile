# The Calendaria Duastella server (API + website) in one image.
# Build from the repo root: docker compose -f deploy/docker-compose.yml build

# Build stage: installs the npm packages. The full image has the compilers
# better-sqlite3 needs if no prebuilt binary matches.
FROM node:22-bookworm AS deps
WORKDIR /app/server
COPY server/package.json server/package-lock.json ./
RUN npm ci --omit=dev

# Runtime stage: only Node, the packages and the code.
FROM node:22-bookworm-slim
ENV NODE_ENV=production
WORKDIR /app/server
COPY --from=deps /app/server/node_modules ./node_modules
COPY server/package.json ./
COPY server/src ./src
COPY website /app/website
# The Claude Code CLI, for AI_PROVIDER=claude-cli (testing on a personal
# subscription by the accounts in AI_CLI_EMAILS; see server/src/ai.js).
RUN npm install -g @anthropic-ai/claude-code@2.1.325 && npm cache clean --force
# The SQLite database lives here, on a volume (see docker-compose.yml).
RUN mkdir -p /app/server/data && chown -R node:node /app/server/data
USER node
EXPOSE 3000
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD node -e "fetch('http://localhost:3000/api/health').then(r=>process.exit(r.ok?0:1)).catch(()=>process.exit(1))"
CMD ["node", "src/index.js"]
