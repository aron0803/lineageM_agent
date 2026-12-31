package com.gamebot.sdk;

/* JADX INFO: loaded from: classes.dex */
public class CrashHandler implements java.lang.Thread.UncaughtExceptionHandler {
    private static android.content.Context mContext;
    private static java.lang.Thread.UncaughtExceptionHandler mDefaultHandler;
    private static com.gamebot.sdk.CrashHandler mInstance;

    /* JADX INFO: renamed from: com.gamebot.sdk.CrashHandler$Ⲩ, reason: contains not printable characters */
    public class C0531 extends p083.C1735<java.util.HashMap<java.lang.String, java.lang.String>> {
        public C0531() {
        }
    }

    private java.lang.String appendPhoneInfo() throws android.content.pm.PackageManager.NameNotFoundException {
        android.content.pm.PackageInfo packageInfo = mContext.getPackageManager().getPackageInfo(mContext.getPackageName(), 1);
        java.lang.String str = new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm:ss", java.util.Locale.TAIWAN).format(new java.util.Date());
        java.util.HashMap map = new java.util.HashMap();
        map.put("time", str);
        map.put("package", packageInfo.packageName);
        map.put("versionName", packageInfo.versionName);
        map.put("os", android.os.Build.VERSION.RELEASE);
        map.put("manufacturer", android.os.Build.MANUFACTURER);
        map.put("model", android.os.Build.MODEL);
        map.put("abi", java.util.Arrays.toString(android.os.Build.SUPPORTED_ABIS));
        return p086.C1742.m7106(map);
    }

    public static com.gamebot.sdk.CrashHandler getInstance() {
        if (mInstance == null) {
            mInstance = new com.gamebot.sdk.CrashHandler();
        }
        return mInstance;
    }

    private void handleException(java.lang.Throwable th) {
        if ((th instanceof android.view.InflateException) || (th instanceof java.util.concurrent.RejectedExecutionException) || (th instanceof java.lang.OutOfMemoryError) || (th instanceof java.lang.CloneNotSupportedException)) {
            return;
        }
        try {
            java.io.PrintWriter printWriter = new java.io.PrintWriter(new java.io.File(mContext.getCacheDir(), java.lang.System.currentTimeMillis() + ".trace"));
            printWriter.println(appendPhoneInfo());
            th.printStackTrace(printWriter);
            printWriter.close();
        } catch (android.content.pm.PackageManager.NameNotFoundException e) {
            e.printStackTrace();
        } catch (java.io.FileNotFoundException e2) {
            e2.printStackTrace();
        }
    }

    public void init(android.content.Context context) {
        mDefaultHandler = java.lang.Thread.getDefaultUncaughtExceptionHandler();
        java.lang.Thread.setDefaultUncaughtExceptionHandler(this);
        mContext = context.getApplicationContext();
    }

    public void reportException() {
        for (java.io.File file : mContext.getCacheDir().listFiles(new java.io.FilenameFilter() { // from class: com.gamebot.sdk.Ⲩ
            @Override // java.io.FilenameFilter
            public final boolean accept(java.io.File file2, java.lang.String str) {
                return str.endsWith(".trace");
            }
        })) {
            try {
                try {
                    java.lang.String strM5479 = p032.C1158.m5479(file, "UTF-8");
                    java.util.HashMap map = (java.util.HashMap) p086.C1742.m7105(strM5479.split("\n")[0], new com.gamebot.sdk.CrashHandler.C0531().m7083());
                    if (map != null && map.containsKey("time")) {
                        if (new java.util.Date().getTime() - new java.text.SimpleDateFormat("yyyy-MM-dd HH:mm:ss", java.util.Locale.TAIWAN).parse((java.lang.String) map.get("time")).getTime() <= 86400000) {
                            android.app.AlertDialog alertDialogCreate = new android.app.AlertDialog.Builder(mContext).setTitle("請把以下助手崩潰內容截圖回報至論壇").setMessage(strM5479).setPositiveButton(android.R.string.ok, (android.content.DialogInterface.OnClickListener) null).create();
                            alertDialogCreate.getWindow().setType(com.gamebot.sdk.Constant.OVERLAY_TYPE);
                            alertDialogCreate.show();
                        }
                    }
                } catch (java.io.IOException e) {
                    e.printStackTrace();
                } catch (java.text.ParseException e2) {
                    e2.printStackTrace();
                }
                file.delete();
            } catch (java.lang.Throwable th) {
                file.delete();
                throw th;
            }
        }
    }

    @Override // java.lang.Thread.UncaughtExceptionHandler
    public void uncaughtException(java.lang.Thread thread, java.lang.Throwable th) {
        if (com.gamebot.sdk.C0539.m2597()) {
            handleException(th);
        }
        java.lang.Thread.UncaughtExceptionHandler uncaughtExceptionHandler = mDefaultHandler;
        if (uncaughtExceptionHandler == null || uncaughtExceptionHandler == this) {
            android.os.Process.killProcess(android.os.Process.myPid());
        } else {
            uncaughtExceptionHandler.uncaughtException(thread, th);
        }
    }
}
