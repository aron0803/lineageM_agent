package p087;

/* JADX INFO: renamed from: 〡.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractViewOnClickListenerC1756 implements android.view.View.OnClickListener {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final int f9019 = android.view.ViewConfiguration.getDoubleTapTimeout();

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public long f9021 = 0;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.os.Handler f9020 = new android.os.Handler(android.os.Looper.getMainLooper());

    /* JADX INFO: renamed from: 〡.Ⲩ$Ⲩ, reason: contains not printable characters */
    public class RunnableC1757 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f9022;

        public RunnableC1757(android.view.View view) {
            this.f9022 = view;
        }

        @Override // java.lang.Runnable
        public void run() {
            p087.AbstractViewOnClickListenerC1756.this.mo5077(this.f9022);
            p087.AbstractViewOnClickListenerC1756.this.f9021 = 0L;
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(android.view.View view) {
        long jCurrentTimeMillis = java.lang.System.currentTimeMillis();
        if (jCurrentTimeMillis - this.f9021 >= this.f9019) {
            this.f9021 = jCurrentTimeMillis;
            this.f9020.postDelayed(new p087.AbstractViewOnClickListenerC1756.RunnableC1757(view), this.f9019);
        } else {
            this.f9020.removeCallbacksAndMessages(null);
            this.f9021 = 0L;
            mo5076(view);
        }
    }

    /* JADX INFO: renamed from: ᡋ */
    public abstract void mo5076(android.view.View view);

    /* JADX INFO: renamed from: ⰼ */
    public abstract void mo5077(android.view.View view);
}
