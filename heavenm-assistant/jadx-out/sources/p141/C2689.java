package p141;

/* JADX INFO: renamed from: 䆛.ᱼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2689 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.content.res.TypedArray f11581;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.util.TypedValue f11582;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.content.Context f11583;

    public C2689(android.content.Context context, android.content.res.TypedArray typedArray) {
        this.f11583 = context;
        this.f11581 = typedArray;
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public static p141.C2689 m9561(android.content.Context context, android.util.AttributeSet attributeSet, int[] iArr, int i, int i2) {
        return new p141.C2689(context, context.obtainStyledAttributes(attributeSet, iArr, i, i2));
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public static p141.C2689 m9562(android.content.Context context, int i, int[] iArr) {
        return new p141.C2689(context, context.obtainStyledAttributes(i, iArr));
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public static p141.C2689 m9563(android.content.Context context, android.util.AttributeSet attributeSet, int[] iArr) {
        return new p141.C2689(context, context.obtainStyledAttributes(attributeSet, iArr));
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public android.graphics.drawable.Drawable m9564(int i) {
        int resourceId;
        if (!this.f11581.hasValue(i) || (resourceId = this.f11581.getResourceId(i, 0)) == 0) {
            return null;
        }
        return p141.C2657.m9465().m9471(this.f11583, resourceId, true);
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public java.lang.CharSequence m9565(int i) {
        return this.f11581.getText(i);
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public android.content.res.TypedArray m9566() {
        return this.f11581;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public java.lang.String m9567(int i) {
        return this.f11581.getString(i);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public float m9568(int i, float f) {
        return this.f11581.getFloat(i, f);
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public int m9569(int i, int i2) {
        return this.f11581.getResourceId(i, i2);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int m9570(int i, int i2) {
        return this.f11581.getColor(i, i2);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.content.res.ColorStateList m9571(int i) {
        int resourceId;
        android.content.res.ColorStateList colorStateListM4339;
        return (!this.f11581.hasValue(i) || (resourceId = this.f11581.getResourceId(i, 0)) == 0 || (colorStateListM4339 = p002.C0824.m4339(this.f11583, resourceId)) == null) ? this.f11581.getColorStateList(i) : colorStateListM4339;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int m9572(int i, int i2) {
        return this.f11581.getDimensionPixelSize(i, i2);
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public void m9573() {
        this.f11581.recycle();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public boolean m9574(int i, boolean z) {
        return this.f11581.getBoolean(i, z);
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public boolean m9575(int i) {
        return this.f11581.hasValue(i);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public android.graphics.drawable.Drawable m9576(int i) {
        int resourceId;
        return (!this.f11581.hasValue(i) || (resourceId = this.f11581.getResourceId(i, 0)) == 0) ? this.f11581.getDrawable(i) : p002.C0824.m4338(this.f11583, resourceId);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int m9577(int i, int i2) {
        return this.f11581.getInt(i, i2);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public float m9578(int i, float f) {
        return this.f11581.getDimension(i, f);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public int m9579(int i, int i2) {
        return this.f11581.getInteger(i, i2);
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public java.lang.CharSequence[] m9580(int i) {
        return this.f11581.getTextArray(i);
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public android.graphics.Typeface m9581(int i, int i2, p079.C1696.AbstractC1700 abstractC1700) {
        int resourceId = this.f11581.getResourceId(i, 0);
        if (resourceId == 0) {
            return null;
        }
        if (this.f11582 == null) {
            this.f11582 = new android.util.TypedValue();
        }
        return p079.C1696.m6945(this.f11583, resourceId, this.f11582, i2, abstractC1700);
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public int m9582(int i, int i2) {
        return this.f11581.getLayoutDimension(i, i2);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int m9583(int i, int i2) {
        return this.f11581.getDimensionPixelOffset(i, i2);
    }
}
