# syntax=docker/dockerfile:1
FROM node:22-alpine

WORKDIR /app

COPY package.json pnpm-lock.yaml ./
RUN npm install -g pnpm@9 && pnpm install

COPY . .
RUN pnpm build

FROM node:22-alpine
WORKDIR /app

ENV NODE_ENV=production

RUN npm install -g serve

COPY --from=0 /app/dist ./dist

EXPOSE 4321

CMD ["serve", "dist", "-l", "4321", "-n"]