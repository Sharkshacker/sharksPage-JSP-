Sharks 웹페이지 취약점 버전 입니다.

## 실행

```
docker compose up -d --build
```

- 사이트: http://localhost:8080
- 업로드 파일: http://localhost:8081/userupload/
- 처음 켜면 DB 준비에 30초쯤 걸립니다.

## 초기 상태로 되돌리기

```
docker compose down -v
docker compose up -d --build
```

가입한 계정, 작성한 글, 올린 파일이 모두 사라지고 `db/init.sql` 의 초기 데이터만 남습니다.
`down` 에서 `-v` 를 빼면 데이터가 유지됩니다.
