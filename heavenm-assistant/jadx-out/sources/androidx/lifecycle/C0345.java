package androidx.lifecycle;

/* JADX INFO: renamed from: androidx.lifecycle.ฝ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0345 implements androidx.lifecycle.InterfaceC0380 {

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static final androidx.lifecycle.C0345 f1443 = new androidx.lifecycle.C0345();

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.os.Handler f1448;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f1446 = 0;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f1447 = 0;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean f1450 = true;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean f1451 = true;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final androidx.lifecycle.C0375 f1449 = new androidx.lifecycle.C0375(this);

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public java.lang.Runnable f1444 = new androidx.lifecycle.C0345.RunnableC0349();

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public androidx.lifecycle.FragmentC0369.InterfaceC0371 f1445 = new androidx.lifecycle.C0345.C0346();

    /* JADX INFO: renamed from: androidx.lifecycle.ฝ$ᡋ, reason: contains not printable characters */
    public class C0346 implements androidx.lifecycle.FragmentC0369.InterfaceC0371 {
        public C0346() {
        }

        @Override // androidx.lifecycle.FragmentC0369.InterfaceC0371
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void mo1540() {
            androidx.lifecycle.C0345.this.m1539();
        }

        @Override // androidx.lifecycle.FragmentC0369.InterfaceC0371
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void mo1541() {
            androidx.lifecycle.C0345.this.m1536();
        }

        @Override // androidx.lifecycle.FragmentC0369.InterfaceC0371
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo1542() {
        }
    }

    /* JADX INFO: renamed from: androidx.lifecycle.ฝ$ⰼ, reason: contains not printable characters */
    public class C0347 extends androidx.lifecycle.C0359 {

        /* JADX INFO: renamed from: androidx.lifecycle.ฝ$ⰼ$Ⲩ, reason: contains not printable characters */
        public class C0348 extends androidx.lifecycle.C0359 {
            public C0348() {
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityPostResumed(android.app.Activity activity) {
                androidx.lifecycle.C0345.this.m1539();
            }

            @Override // android.app.Application.ActivityLifecycleCallbacks
            public void onActivityPostStarted(android.app.Activity activity) {
                androidx.lifecycle.C0345.this.m1536();
            }
        }

        public C0347() {
        }

        @Override // androidx.lifecycle.C0359, android.app.Application.ActivityLifecycleCallbacks
        public void onActivityCreated(android.app.Activity activity, android.os.Bundle bundle) {
            if (android.os.Build.VERSION.SDK_INT < 29) {
                androidx.lifecycle.FragmentC0369.m1572(activity).m1575(androidx.lifecycle.C0345.this.f1445);
            }
        }

        @Override // androidx.lifecycle.C0359, android.app.Application.ActivityLifecycleCallbacks
        public void onActivityPaused(android.app.Activity activity) {
            androidx.lifecycle.C0345.this.m1535();
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityPreCreated(android.app.Activity activity, android.os.Bundle bundle) {
            activity.registerActivityLifecycleCallbacks(new androidx.lifecycle.C0345.C0347.C0348());
        }

        @Override // androidx.lifecycle.C0359, android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStopped(android.app.Activity activity) {
            androidx.lifecycle.C0345.this.m1537();
        }
    }

    /* JADX INFO: renamed from: androidx.lifecycle.ฝ$Ⲩ, reason: contains not printable characters */
    public class RunnableC0349 implements java.lang.Runnable {
        public RunnableC0349() {
        }

        @Override // java.lang.Runnable
        public void run() {
            androidx.lifecycle.C0345.this.m1534();
            androidx.lifecycle.C0345.this.m1538();
        }
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static androidx.lifecycle.InterfaceC0380 m1531() {
        return f1443;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static void m1532(android.content.Context context) {
        f1443.m1533(context);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m1533(android.content.Context context) {
        this.f1448 = new android.os.Handler();
        this.f1449.m1585(androidx.lifecycle.AbstractC0360.EnumC0361.ON_CREATE);
        ((android.app.Application) context.getApplicationContext()).registerActivityLifecycleCallbacks(new androidx.lifecycle.C0345.C0347());
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void m1534() {
        if (this.f1447 == 0) {
            this.f1450 = true;
            this.f1449.m1585(androidx.lifecycle.AbstractC0360.EnumC0361.ON_PAUSE);
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m1535() {
        int i = this.f1447 - 1;
        this.f1447 = i;
        if (i == 0) {
            this.f1448.postDelayed(this.f1444, 700L);
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m1536() {
        int i = this.f1446 + 1;
        this.f1446 = i;
        if (i == 1 && this.f1451) {
            this.f1449.m1585(androidx.lifecycle.AbstractC0360.EnumC0361.ON_START);
            this.f1451 = false;
        }
    }

    @Override // androidx.lifecycle.InterfaceC0380
    /* JADX INFO: renamed from: Ⲩ */
    public androidx.lifecycle.AbstractC0360 mo120() {
        return this.f1449;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m1537() {
        this.f1446--;
        m1538();
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m1538() {
        if (this.f1446 == 0 && this.f1450) {
            this.f1449.m1585(androidx.lifecycle.AbstractC0360.EnumC0361.ON_STOP);
            this.f1451 = true;
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m1539() {
        int i = this.f1447 + 1;
        this.f1447 = i;
        if (i == 1) {
            if (!this.f1450) {
                this.f1448.removeCallbacks(this.f1444);
            } else {
                this.f1449.m1585(androidx.lifecycle.AbstractC0360.EnumC0361.ON_RESUME);
                this.f1450 = false;
            }
        }
    }
}
