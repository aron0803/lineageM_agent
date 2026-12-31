package p098;

/* JADX INFO: renamed from: 㙼.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2043 extends android.text.style.ClickableSpan {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final int f9748;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p098.C2044 f9749;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final int f9750;

    public C2043(int i, p098.C2044 c2044, int i2) {
        this.f9748 = i;
        this.f9749 = c2044;
        this.f9750 = i2;
    }

    @Override // android.text.style.ClickableSpan
    public void onClick(android.view.View view) {
        android.os.Bundle bundle = new android.os.Bundle();
        bundle.putInt("ACCESSIBILITY_CLICKABLE_SPAN_ID", this.f9748);
        this.f9749.m7381(this.f9750, bundle);
    }
}
