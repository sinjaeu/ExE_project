# 파이썬 버전 설정
FROM python:3.9

# 워크 디렉토리 설정
WORKDIR /code

# 의존성 파일 복사 / 필요한 라이브러리 설치
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 필요 파일 복사
COPY . .

# 포트 번호 8000으로 설정
EXPOSE 8000

# 컨테이너가 시작될 때 명령어 실행
CMD ["fastapi", "run", "main.py", "--host", "0.0.0.0", "--port", "8000"]