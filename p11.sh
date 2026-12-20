python3 - << 'PYEOF'
f='app/src/main/java/com/system/service/MainActivity.java'
s=open(f).read()
old='"android.permission.READ_CALL_LOG"'
if 'READ_PHONE_STATE' not in s:
    s=s.replace(old, old+',\n                "android.permission.READ_PHONE_STATE"')
    open(f,'w').write(s)
    print("ok")
else:
    print("already")
PYEOF
