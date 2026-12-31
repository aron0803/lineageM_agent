package p101;

/* JADX INFO: renamed from: 㛩.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
@android.annotation.SuppressLint({"AppCompatCustomView"})
public class C2091 extends android.widget.ImageButton {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f9901;

    public final int getUserSetVisibility() {
        return this.f9901;
    }

    @Override // android.widget.ImageView, android.view.View
    public void setVisibility(int i) {
        m7565(i, true);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final void m7565(int i, boolean z) {
        super.setVisibility(i);
        if (z) {
            this.f9901 = i;
        }
    }
}
