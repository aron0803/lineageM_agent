package p018;

/* JADX INFO: renamed from: ఓ.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0994 extends android.util.Property<android.view.ViewGroup, java.lang.Float> {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final android.util.Property<android.view.ViewGroup, java.lang.Float> f4555 = new p018.C0994("childrenAlpha");

    public C0994(java.lang.String str) {
        super(java.lang.Float.class, str);
    }

    @Override // android.util.Property
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public void set(android.view.ViewGroup viewGroup, java.lang.Float f) {
        float fFloatValue = f.floatValue();
        viewGroup.setTag(p012.C0871.f3852, f);
        int childCount = viewGroup.getChildCount();
        for (int i = 0; i < childCount; i++) {
            viewGroup.getChildAt(i).setAlpha(fFloatValue);
        }
    }

    @Override // android.util.Property
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public java.lang.Float get(android.view.ViewGroup viewGroup) {
        java.lang.Float f = (java.lang.Float) viewGroup.getTag(p012.C0871.f3852);
        return f != null ? f : java.lang.Float.valueOf(1.0f);
    }
}
