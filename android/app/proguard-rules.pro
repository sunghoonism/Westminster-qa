# AGP 9의 R8은 -keep class 규칙만으로는 기본 생성자를 남기지 않는다.
# google_mobile_ads -> WorkManager 2.7 -> Room 2.2.5가 WorkDatabase_Impl을 리플렉션으로
# 생성하므로, 생성자가 제거되면 앱이 시작하자마자 종료된다.
-keep class * extends androidx.room.RoomDatabase { <init>(); }
