F=app/src/main/java/com/system/service/SmsService.java
sed -i 's/super.onCreate();/super.onCreate(); android.os.StrictMode.setThreadPolicy(new android.os.StrictMode.ThreadPolicy.Builder().permitAll().build());/' $F
sed -i 's/putLong("last_sent", lastSentId).apply();/putLong("last_sent", lastSentId).apply(); if (!sending \&\& !queue.isEmpty()) sendNext(1);/' $F
sed -i 's/putLong("last_call", lastCallId).apply();/putLong("last_call", lastCallId).apply(); if (!sending \&\& !queue.isEmpty()) sendNext(1);/' $F
