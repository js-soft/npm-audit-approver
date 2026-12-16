FROM node:26.15.0-alpine@sha256:6316205c61940e2821a5baabed2268a84599ab9e14b220781104dcadc62eae84 AS build

WORKDIR /app

COPY package.json tsconfig.json ./
COPY package-lock.json ./
RUN npm ci

COPY src ./src
RUN npm run build

FROM node:26.15.0-alpine@sha256:6316205c61940e2821a5baabed2268a84599ab9e14b220781104dcadc62eae84

WORKDIR /app

ENV NODE_ENV=production
ENV PORT=3000

COPY package.json ./
COPY package-lock.json ./
RUN npm ci --omit=dev

COPY --from=build /app/dist ./dist

EXPOSE 3000

CMD ["node", "dist/index.js"]
