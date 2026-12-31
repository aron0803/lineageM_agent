package androidx.recyclerview.widget;

/* JADX INFO: renamed from: androidx.recyclerview.widget.䅮, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0499 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean f1991;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f1992;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f1993;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f1994;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f1998;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f1999;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean f1996 = true;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f1995 = 0;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f1997 = 0;

    public java.lang.String toString() {
        return "LayoutState{mAvailable=" + this.f1993 + ", mCurrentPosition=" + this.f1994 + ", mItemDirection=" + this.f1998 + ", mLayoutDirection=" + this.f1999 + ", mStartLine=" + this.f1995 + ", mEndLine=" + this.f1997 + '}';
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public android.view.View m2442(androidx.recyclerview.widget.RecyclerView.C0411 c0411) {
        android.view.View viewM1922 = c0411.m1922(this.f1994);
        this.f1994 += this.f1998;
        return viewM1922;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean m2443(androidx.recyclerview.widget.RecyclerView.C0401 c0401) {
        int i = this.f1994;
        return i >= 0 && i < c0401.m1870();
    }
}
