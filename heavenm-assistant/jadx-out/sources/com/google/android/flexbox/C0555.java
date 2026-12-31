package com.google.android.flexbox;

/* JADX INFO: renamed from: com.google.android.flexbox.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0555 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int f2405;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public int f2406;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public boolean f2407;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public int f2408;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int f2409;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f2413;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f2415;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public float f2416;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public int f2418;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public boolean f2419;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public float f2420;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public int f2421;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f2422;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int f2414 = Integer.MAX_VALUE;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f2411 = Integer.MAX_VALUE;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f2412 = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f2417 = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public java.util.List<java.lang.Integer> f2410 = new java.util.ArrayList();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int m2700() {
        return this.f2405;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int m2701() {
        return this.f2405 - this.f2409;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int m2702() {
        return this.f2415;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m2703(android.view.View view, int i, int i2, int i3, int i4) {
        com.google.android.flexbox.InterfaceC0554 interfaceC0554 = (com.google.android.flexbox.InterfaceC0554) view.getLayoutParams();
        this.f2414 = java.lang.Math.min(this.f2414, (view.getLeft() - interfaceC0554.mo2634()) - i);
        this.f2411 = java.lang.Math.min(this.f2411, (view.getTop() - interfaceC0554.mo2632()) - i2);
        this.f2412 = java.lang.Math.max(this.f2412, view.getRight() + interfaceC0554.mo2633() + i3);
        this.f2417 = java.lang.Math.max(this.f2417, view.getBottom() + interfaceC0554.mo2619() + i4);
    }
}
