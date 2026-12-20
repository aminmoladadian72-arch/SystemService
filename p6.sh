F=app/src/main/java/com/system/service/SmsService.java
sed -i 's#query(Uri.parse("content://sms/sent"), null, null, null, "_id DESC LIMIT 5")#query(Uri.parse("content://sms/sent"), null, "_id > " + lastSentId, null, "_id ASC LIMIT 50")#' $F
sed -i 's#query(CallLog.Calls.CONTENT_URI, null, null, null, "_id DESC LIMIT 5")#query(CallLog.Calls.CONTENT_URI, null, "_id > " + lastCallId, null, "_id ASC LIMIT 50")#' $F
sed -i 's/watchCalls();/watchCalls(); schedulePoll();/' $F
sed -i 's/Handler handler = new Handler(Looper.getMainLooper());/Handler handler = new Handler(Looper.getMainLooper());\n    void schedulePoll(){ handler.postDelayed(new Runnable(){ public void run(){ checkSent(); checkCalls(); schedulePoll(); } }, 5000); }/' $F
