package p074;

/* JADX INFO: renamed from: ℭ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1605 extends androidx.appcompat.widget.AppCompatCheckBox {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static final int f8288 = p012.C0876.f4215;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static final int[][] f8289 = {new int[]{android.R.attr.state_enabled, android.R.attr.state_checked}, new int[]{android.R.attr.state_enabled, -16842912}, new int[]{-16842910, android.R.attr.state_checked}, new int[]{-16842910, -16842912}};

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.content.res.ColorStateList f8290;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean f8291;

    public C1605(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p012.C0869.f3806);
    }

    private android.content.res.ColorStateList getMaterialThemeColorsTintList() {
        if (this.f8290 == null) {
            int[][] iArr = f8289;
            int[] iArr2 = new int[iArr.length];
            int iM7471 = p100.C2077.m7471(this, p012.C0869.f3807);
            int iM7472 = p100.C2077.m7471(this, p012.C0869.f3814);
            int iM7473 = p100.C2077.m7471(this, p012.C0869.f3796);
            iArr2[0] = p100.C2077.m7472(iM7472, iM7471, 1.0f);
            iArr2[1] = p100.C2077.m7472(iM7472, iM7473, 0.54f);
            iArr2[2] = p100.C2077.m7472(iM7472, iM7473, 0.38f);
            iArr2[3] = p100.C2077.m7472(iM7472, iM7473, 0.38f);
            this.f8290 = new android.content.res.ColorStateList(iArr, iArr2);
        }
        return this.f8290;
    }

    @Override // android.widget.TextView, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.f8291 && p110.C2240.m8027(this) == null) {
            setUseMaterialThemeColors(true);
        }
    }

    public void setUseMaterialThemeColors(boolean z) {
        this.f8291 = z;
        if (z) {
            p110.C2240.m8028(this, getMaterialThemeColorsTintList());
        } else {
            p110.C2240.m8028(this, null);
        }
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public C1605(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        int i2 = f8288;
        super(p118.C2517.m9047(context, attributeSet, i, i2), attributeSet, i);
        android.content.Context context2 = getContext();
        android.content.res.TypedArray typedArrayM7487 = p101.C2081.m7487(context2, attributeSet, p012.C0874.f3920, i, i2, new int[0]);
        int i3 = p012.C0874.f4145;
        if (typedArrayM7487.hasValue(i3)) {
            p110.C2240.m8028(this, p058.C1345.m6177(context2, typedArrayM7487, i3));
        }
        this.f8291 = typedArrayM7487.getBoolean(p012.C0874.f3908, false);
        typedArrayM7487.recycle();
    }
}
