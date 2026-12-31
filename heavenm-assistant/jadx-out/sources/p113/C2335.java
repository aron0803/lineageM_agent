package p113;

/* JADX INFO: renamed from: 㬸.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2335 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final java.lang.reflect.Field f10851;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final java.lang.reflect.Field f10852;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static final java.lang.reflect.Method f10853;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.lang.Class<?> f10854;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static final android.os.Handler f10855 = new android.os.Handler(android.os.Looper.getMainLooper());

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static final java.lang.reflect.Method f10856;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final java.lang.reflect.Method f10857;

    /* JADX INFO: renamed from: 㬸.ᡋ$ᡋ, reason: contains not printable characters */
    public class RunnableC2336 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.app.Application f10858;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ p113.C2335.C2339 f10859;

        public RunnableC2336(android.app.Application application, p113.C2335.C2339 c2339) {
            this.f10858 = application;
            this.f10859 = c2339;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f10858.unregisterActivityLifecycleCallbacks(this.f10859);
        }
    }

    /* JADX INFO: renamed from: 㬸.ᡋ$ⰼ, reason: contains not printable characters */
    public class RunnableC2337 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.Object f10860;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.Object f10861;

        public RunnableC2337(java.lang.Object obj, java.lang.Object obj2) {
            this.f10860 = obj;
            this.f10861 = obj2;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                java.lang.reflect.Method method = p113.C2335.f10856;
                if (method != null) {
                    method.invoke(this.f10860, this.f10861, java.lang.Boolean.FALSE, "AppCompat recreation");
                } else {
                    p113.C2335.f10857.invoke(this.f10860, this.f10861, java.lang.Boolean.FALSE);
                }
            } catch (java.lang.RuntimeException e) {
                if (e.getClass() == java.lang.RuntimeException.class && e.getMessage() != null && e.getMessage().startsWith("Unable to stop")) {
                    throw e;
                }
            } catch (java.lang.Throwable unused) {
            }
        }
    }

    /* JADX INFO: renamed from: 㬸.ᡋ$Ⲩ, reason: contains not printable characters */
    public class RunnableC2338 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ p113.C2335.C2339 f10862;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.Object f10863;

        public RunnableC2338(p113.C2335.C2339 c2339, java.lang.Object obj) {
            this.f10862 = c2339;
            this.f10863 = obj;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f10862.f10867 = this.f10863;
        }
    }

    static {
        java.lang.Class<?> clsM8502 = m8502();
        f10854 = clsM8502;
        f10851 = m8499();
        f10852 = m8501();
        f10856 = m8504(clsM8502);
        f10857 = m8500(clsM8502);
        f10853 = m8505(clsM8502);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static boolean m8497(java.lang.Object obj, int i, android.app.Activity activity) {
        try {
            java.lang.Object obj2 = f10852.get(activity);
            if (obj2 == obj && activity.hashCode() == i) {
                f10855.postAtFrontOfQueue(new p113.C2335.RunnableC2337(f10851.get(activity), obj2));
                return true;
            }
        } catch (java.lang.Throwable unused) {
        }
        return false;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static boolean m8498(android.app.Activity activity) {
        java.lang.Object obj;
        if (android.os.Build.VERSION.SDK_INT >= 28) {
            activity.recreate();
            return true;
        }
        if (m8503() && f10853 == null) {
            return false;
        }
        if (f10857 == null && f10856 == null) {
            return false;
        }
        try {
            java.lang.Object obj2 = f10852.get(activity);
            if (obj2 == null || (obj = f10851.get(activity)) == null) {
                return false;
            }
            android.app.Application application = activity.getApplication();
            p113.C2335.C2339 c2339 = new p113.C2335.C2339(activity);
            application.registerActivityLifecycleCallbacks(c2339);
            f10855.post(new p113.C2335.RunnableC2338(c2339, obj2));
            try {
                if (m8503()) {
                    java.lang.reflect.Method method = f10853;
                    java.lang.Boolean bool = java.lang.Boolean.FALSE;
                    method.invoke(obj, obj2, null, null, 0, bool, null, null, bool, bool);
                } else {
                    activity.recreate();
                }
                return true;
            } finally {
                f10855.post(new p113.C2335.RunnableC2336(application, c2339));
            }
        } catch (java.lang.Throwable unused) {
            return false;
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.lang.reflect.Field m8499() {
        try {
            java.lang.reflect.Field declaredField = android.app.Activity.class.getDeclaredField("mMainThread");
            declaredField.setAccessible(true);
            return declaredField;
        } catch (java.lang.Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.reflect.Method m8500(java.lang.Class<?> cls) {
        if (cls == null) {
            return null;
        }
        try {
            java.lang.reflect.Method declaredMethod = cls.getDeclaredMethod("performStopActivity", android.os.IBinder.class, java.lang.Boolean.TYPE);
            declaredMethod.setAccessible(true);
            return declaredMethod;
        } catch (java.lang.Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static java.lang.reflect.Field m8501() {
        try {
            java.lang.reflect.Field declaredField = android.app.Activity.class.getDeclaredField("mToken");
            declaredField.setAccessible(true);
            return declaredField;
        } catch (java.lang.Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.Class<?> m8502() {
        try {
            return java.lang.Class.forName("android.app.ActivityThread");
        } catch (java.lang.Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static boolean m8503() {
        int i = android.os.Build.VERSION.SDK_INT;
        return i == 26 || i == 27;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.lang.reflect.Method m8504(java.lang.Class<?> cls) {
        if (cls == null) {
            return null;
        }
        try {
            java.lang.reflect.Method declaredMethod = cls.getDeclaredMethod("performStopActivity", android.os.IBinder.class, java.lang.Boolean.TYPE, java.lang.String.class);
            declaredMethod.setAccessible(true);
            return declaredMethod;
        } catch (java.lang.Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static java.lang.reflect.Method m8505(java.lang.Class<?> cls) {
        if (m8503() && cls != null) {
            try {
                java.lang.Class cls2 = java.lang.Integer.TYPE;
                java.lang.Class cls3 = java.lang.Boolean.TYPE;
                java.lang.reflect.Method declaredMethod = cls.getDeclaredMethod("requestRelaunchActivity", android.os.IBinder.class, java.util.List.class, java.util.List.class, cls2, cls3, android.content.res.Configuration.class, android.content.res.Configuration.class, cls3, cls3);
                declaredMethod.setAccessible(true);
                return declaredMethod;
            } catch (java.lang.Throwable unused) {
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: 㬸.ᡋ$㷘, reason: contains not printable characters */
    public static final class C2339 implements android.app.Application.ActivityLifecycleCallbacks {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public android.app.Activity f10864;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final int f10865;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public java.lang.Object f10867;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public boolean f10868 = false;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public boolean f10869 = false;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public boolean f10866 = false;

        public C2339(android.app.Activity activity) {
            this.f10864 = activity;
            this.f10865 = activity.hashCode();
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityDestroyed(android.app.Activity activity) {
            if (this.f10864 == activity) {
                this.f10864 = null;
                this.f10869 = true;
            }
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityPaused(android.app.Activity activity) {
            if (!this.f10869 || this.f10866 || this.f10868 || !p113.C2335.m8497(this.f10867, this.f10865, activity)) {
                return;
            }
            this.f10866 = true;
            this.f10867 = null;
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStarted(android.app.Activity activity) {
            if (this.f10864 == activity) {
                this.f10868 = true;
            }
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityResumed(android.app.Activity activity) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStopped(android.app.Activity activity) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityCreated(android.app.Activity activity, android.os.Bundle bundle) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivitySaveInstanceState(android.app.Activity activity, android.os.Bundle bundle) {
        }
    }
}
