package p056;

/* JADX INFO: renamed from: ᨈ.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1337 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f6344;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f6345;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.view.View f6347;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f6349;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f6350;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean f6346 = true;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean f6348 = true;

    public C1337(android.view.View view) {
        this.f6347 = view;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int m6144() {
        return this.f6349;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m6145() {
        this.f6344 = this.f6347.getTop();
        this.f6345 = this.f6347.getLeft();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m6146() {
        android.view.View view = this.f6347;
        p116.C2415.m8649(view, this.f6349 - (view.getTop() - this.f6344));
        android.view.View view2 = this.f6347;
        p116.C2415.m8711(view2, this.f6350 - (view2.getLeft() - this.f6345));
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean m6147(int i) {
        if (!this.f6348 || this.f6350 == i) {
            return false;
        }
        this.f6350 = i;
        m6146();
        return true;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean m6148(int i) {
        if (!this.f6346 || this.f6349 == i) {
            return false;
        }
        this.f6349 = i;
        m6146();
        return true;
    }
}
