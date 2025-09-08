# airflow 베이스 이미지 불러오기
FROM apache/airflow:2.8.1-python3.9

# 유저 설정
USER root

# 패키지 업데이트 및 설치
RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Airflow 사용자로 전환
USER airflow

# 의존성 파일 복사 후 설치
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 필요 파일 복사
COPY dags/ /opt/airflow/dags
COPY plugins/ /opt/airflow/plugins/

# Airflow 웹서버 실행 (포트 8080)
CMD ["airflow", "webserver"]