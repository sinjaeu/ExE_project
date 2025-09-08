# Apache Spark 공식 이미지 사용
FROM apache/spark:3.5.0

# 작업 디렉토리 설정
WORKDIR /app

# root 권한으로 변경
USER root

# Python 패키지 설치
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 디렉토리 생성
RUN mkdir -p /app/data

# Spark 애플리케이션 복사
COPY src/ ./src/
COPY data/ ./data/

# 포트 노출
EXPOSE 7077 8080 8081 4040

# 스크립트 실행
COPY start-spark.sh .
RUN chmod +x start-spark.sh

CMD ["./start-spark.sh"]