package p104;

/* JADX INFO: renamed from: 㝬.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2156 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.widget.Toast f10281;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public java.util.Timer f10282 = new java.util.Timer();

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f10283;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public android.view.WindowManager f10284;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public android.view.WindowManager.LayoutParams f10285;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p104.C2156.C2157 f10286;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f10287;

    /* JADX INFO: renamed from: 㝬.ⱍ$Ⲩ, reason: contains not printable characters */
    public class C2157 extends java.util.TimerTask {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p104.C2156 f10288;

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            this.f10288.m7876();
        }

        public C2157(p104.C2156 c2156) {
            this.f10288 = c2156;
        }
    }

    public C2156(android.content.Context context) {
        this.f10284 = (android.view.WindowManager) context.getSystemService("window");
        this.f10281 = android.widget.Toast.makeText(context, "", 0);
        m7874(context);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final void m7874(android.content.Context context) {
        android.view.WindowManager.LayoutParams layoutParams = new android.view.WindowManager.LayoutParams();
        this.f10285 = layoutParams;
        layoutParams.height = -2;
        layoutParams.width = -2;
        layoutParams.format = -3;
        layoutParams.windowAnimations = android.R.style.Animation.Toast;
        if (android.os.Build.VERSION.SDK_INT >= 26) {
            layoutParams.type = 2038;
        } else {
            layoutParams.type = 2002;
        }
        layoutParams.flags = 152;
        layoutParams.setTitle("Toast");
        int identifier = android.content.res.Resources.getSystem().getIdentifier("config_toastDefaultGravity", "Integer", "android");
        this.f10283 = identifier == 0 ? 81 : context.getResources().getInteger(identifier);
        int identifier2 = android.content.res.Resources.getSystem().getIdentifier("toast_y_offset", "dimen", "android");
        if (identifier2 == 0) {
            identifier2 = com.gamebot.sdk.C0543.f2343;
        }
        this.f10287 = context.getResources().getDimensionPixelSize(identifier2);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public synchronized void m7875(java.lang.CharSequence charSequence, int i) throws java.lang.Throwable {
        try {
            try {
                m7877(charSequence, i, this.f10283, 0, 0);
            } catch (java.lang.Throwable th) {
                th = th;
                throw th;
            }
        } catch (java.lang.Throwable th2) {
            th = th2;
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public synchronized void m7876() {
        this.f10286.cancel();
        this.f10286 = null;
        if (this.f10281.getView().getParent() != null) {
            this.f10284.removeView(this.f10281.getView());
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public synchronized void m7877(java.lang.CharSequence charSequence, int i, int i2, int i3, int i4) {
        try {
            android.view.WindowManager.LayoutParams layoutParams = this.f10285;
            layoutParams.gravity = i2;
            if (i2 == this.f10283) {
                layoutParams.x = 0;
                layoutParams.y = this.f10287;
            } else {
                layoutParams.x = i3;
                layoutParams.y = i4;
            }
            p104.C2156.C2157 c2157 = this.f10286;
            if (c2157 != null) {
                c2157.cancel();
                this.f10286 = null;
                this.f10281.setText(charSequence);
            } else {
                this.f10281.setText(charSequence);
                this.f10284.addView(this.f10281.getView(), this.f10285);
            }
            p104.C2156.C2157 c2158 = new p104.C2156.C2157(this);
            this.f10286 = c2158;
            if (i < 0) {
                i = Integer.MAX_VALUE;
            } else if (i >= 0 && i < 2000) {
                i = 2000;
            }
            this.f10282.schedule(c2158, i);
        } catch (java.lang.Throwable th) {
            throw th;
        }
    }
}
