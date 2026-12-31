package androidx.fragment.app;

/* JADX INFO: renamed from: androidx.fragment.app.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0316<E> extends androidx.fragment.app.AbstractC0314 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.app.Activity f1357;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.content.Context f1358;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final androidx.fragment.app.AbstractC0254 f1359;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final android.os.Handler f1360;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final int f1361;

    public AbstractC0316(androidx.fragment.app.ActivityC0333 activityC0333) {
        this(activityC0333, activityC0333, new android.os.Handler(), 0);
    }

    @Override // androidx.fragment.app.AbstractC0314
    /* JADX INFO: renamed from: Խ */
    public boolean mo1092() {
        return true;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public void mo1443() {
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean mo1444(androidx.fragment.app.Fragment fragment) {
        return true;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public android.app.Activity m1445() {
        return this.f1357;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public android.view.LayoutInflater mo1446() {
        return android.view.LayoutInflater.from(this.f1358);
    }

    @Override // androidx.fragment.app.AbstractC0314
    /* JADX INFO: renamed from: ⱍ */
    public android.view.View mo1093(int i) {
        return null;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public android.content.Context m1447() {
        return this.f1358;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public android.os.Handler m1448() {
        return this.f1360;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public abstract E mo1449();

    public AbstractC0316(android.app.Activity activity, android.content.Context context, android.os.Handler handler, int i) {
        this.f1359 = new androidx.fragment.app.C0252();
        this.f1357 = activity;
        this.f1358 = (android.content.Context) p132.C2588.m9308(context, "context == null");
        this.f1360 = (android.os.Handler) p132.C2588.m9308(handler, "handler == null");
        this.f1361 = i;
    }
}
