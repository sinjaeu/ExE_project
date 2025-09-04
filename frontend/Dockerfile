# 노드 버전 18 설정
FROM node:18-alpine

# 작업 디렉토리 설정
WORKDIR /app

# 패키지 파일 복사 및 의존성 설치
COPY package*.json ./
RUN npm ci --only=production

# 소스 코드 복사
COPY . .

# Next.js 빌드 실행
RUN npm run build

# 포트 3000 노출
EXPOSE 3000

# Next.js 애플리케이션 실행
CMD ["npm", "start"]