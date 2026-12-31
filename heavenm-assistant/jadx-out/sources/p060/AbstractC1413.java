package p060;

/* JADX INFO: renamed from: ᯤ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC1413 extends p060.AbstractC1414 {

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int f6465;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public android.view.LayoutInflater f6466;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int f6467;

    @java.lang.Deprecated
    public AbstractC1413(android.content.Context context, int i, android.database.Cursor cursor, boolean z) {
        super(context, cursor, z);
        this.f6465 = i;
        this.f6467 = i;
        this.f6466 = (android.view.LayoutInflater) context.getSystemService("layout_inflater");
    }

    @Override // p060.AbstractC1414
    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.view.View mo6279(android.content.Context context, android.database.Cursor cursor, android.view.ViewGroup viewGroup) {
        return this.f6466.inflate(this.f6465, viewGroup, false);
    }

    @Override // p060.AbstractC1414
    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public android.view.View mo6280(android.content.Context context, android.database.Cursor cursor, android.view.ViewGroup viewGroup) {
        return this.f6466.inflate(this.f6467, viewGroup, false);
    }
}
