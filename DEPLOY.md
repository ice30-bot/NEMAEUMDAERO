# 보고서 플래너 배포
1. Supabase 프로젝트를 생성하고 SQL Editor에서 schema.sql을 실행합니다 (새 프로젝트 기준).
2. Authentication 설정에서 Anonymous sign-ins를 활성화합니다. 공개 운영 전 CAPTCHA 및 인증 요청 제한을 검토하세요.
3. Project URL 및 publishable key (또는 legacy anon key)를 config.js에 입력합니다. secret/service_role 키는 절대 사용하지 않습니다.
4. GitHub에 공개 저장소 NEMAEUMDAERO에 index.html, config.js를 루트에 업로드합니다.
5. Settings → Pages → Deploy from a branch → main / (root) → Save. 표시된 URL로 접속합니다.
6. PC 및 모바일에서 등록, 수정, 삭제, 완료, 새로고침을 확인합니다. 시크릿 창에서 기존 데이터가 보이지 않는지 확인합니다.

익명 인증은 브라우저별 계정입니다. 다른 기기에서 동일 데이터를 보려면 별도 계정 연결 기능이 필요합니다. 브라우저 데이터를 삭제하면 기존 계정 접근을 잃을 수 있습니다. 기존 LocalStorage 데이터는 자동 이전하지 않습니다. 실서버 연동 테스트는 아직 하지 않았습니다.