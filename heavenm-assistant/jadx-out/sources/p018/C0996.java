package p018;

/* JADX INFO: renamed from: ఓ.䊌, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0996 extends android.util.Property<android.graphics.drawable.Drawable, java.lang.Integer> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final android.util.Property<android.graphics.drawable.Drawable, java.lang.Integer> f4559 = new p018.C0996();

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.util.WeakHashMap<android.graphics.drawable.Drawable, java.lang.Integer> f4560;

    public C0996() {
        super(java.lang.Integer.class, "drawableAlphaCompat");
        this.f4560 = new java.util.WeakHashMap<>();
    }

    @Override // android.util.Property
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void set(android.graphics.drawable.Drawable drawable, java.lang.Integer num) {
        drawable.setAlpha(num.intValue());
    }

    @Override // android.util.Property
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public java.lang.Integer get(android.graphics.drawable.Drawable drawable) {
        return java.lang.Integer.valueOf(drawable.getAlpha());
    }
}
