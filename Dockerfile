FROM node:26.15.0-alpine

ENV NODE_USE_ENV_PROXY=1

RUN npm install --no-audit --no-fund -g yarn@1.22.22 && npm cache clean --force

COPY package.json ./
COPY yarn.lock ./

RUN yarn install --frozen-lockfile
COPY src/ src/

EXPOSE 3000
ENTRYPOINT ["node", "src/index.js"]
