package p141;

/* JADX INFO: renamed from: 䆛.㵑, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2732 extends p141.C2720 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.ref.WeakReference<android.content.Context> f11734;

    public C2732(android.content.Context context, android.content.res.Resources resources) {
        super(resources);
        this.f11734 = new java.lang.ref.WeakReference<>(context);
    }

    @Override // android.content.res.Resources
    public android.graphics.drawable.Drawable getDrawable(int i) {
        android.graphics.drawable.Drawable drawableM9684 = m9684(i);
        android.content.Context context = this.f11734.get();
        if (drawableM9684 != null && context != null) {
            p141.C2690.m9588().m9597(context, i, drawableM9684);
        }
        return drawableM9684;
    }
}
