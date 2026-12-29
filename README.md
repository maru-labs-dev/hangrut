# 한그릇

Flutter로 만든 **학습용 toy 포트폴리오**입니다.  
코드팩토리 강의 서버와 한그릇 목업을 바탕으로, 배달 앱의 로그인부터 주문·결제까지 한 사이클을 연습했습니다.

실제 서비스가 아닙니다. 배포용 백엔드, 가맹 결제, 서버 결제 승인은 없습니다.

## 되는 것

- 스플래시, 로그인, 토큰 저장·갱신
- 가게 목록 페이지네이션, 가게 상세, 장바구니
- 주문 내역, 영수증
- Android / iOS 네이티브 결제창 연결
- 토스페이먼츠 **테스트** 결제 위젯

## 안 되는 것

- 실제 카드 결제, 가맹점 정산
- 결제 성공 후 서버 승인 API 호출
- 공개 서버 배포
- 태블릿·커버 화면 전용 레이아웃

결제가 성공하면 앱은 강의 서버에 주문만 생성합니다. 토스 결제 승인까지 끝난 실결제로 보면 안 됩니다.

## 기술

| 구분 | 사용 |
| --- | --- |
| 앱 | Flutter, Dart |
| 상태 | Riverpod |
| 라우팅 | GoRouter |
| 통신 | Dio, Retrofit |
| 토큰 | flutter_secure_storage |
| 화면 비율 | flutter_screenutil |
| 결제 | MethodChannel + 토스 Android/iOS SDK |

구조는 화면 → Notifier → UseCase → Repository → DataSource 순입니다.

## 실행

강의 서버가 로컬 `3000`에서 떠 있어야 합니다.

```bash
# 강의 서버
# flutter-lv2-server 를 포트 3000으로 실행

# 앱
flutter pub get
flutter run
```

기본 접속 주소는 아래와 같습니다.

- Android 에뮬레이터: `http://10.0.2.2:3000`
- iOS 시뮬레이터: `http://127.0.0.1:3000`

실기기로 볼 때는 `lib/common/utils/data.dart`의 주소를 PC LAN IP로 바꿔야 합니다.

강의 서버 기본 계정:

- 이메일: `test@codefactory.ai`
- 비밀번호: `testtest`

## 결제 흐름

1. 장바구니에서 주문하기
2. Flutter가 `hangrut/payment` 채널로 네이티브에 요청
3. Android / iOS가 토스 테스트 결제 위젯을 연다
4. `success`이면 주문 생성 후 영수증, `fail`이면 메시지, `cancel`이면 주문 없음

토스 키는 문서용 테스트 클라이언트 키입니다.

## 참고

- UI 목업: 한그릇
- 백엔드: 코드팩토리 Flutter 강의 서버
- 결제: 토스페이먼츠 테스트 연동
