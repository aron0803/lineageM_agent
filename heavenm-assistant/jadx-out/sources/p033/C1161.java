package p033;

/* JADX INFO: renamed from: ᑭ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1161 {

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public static final boolean f5040 = true;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int f5041;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public android.graphics.drawable.LayerDrawable f5043;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public android.graphics.PorterDuff.Mode f5045;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p124.C2548 f5047;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f5048;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f5049;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final com.google.android.material.button.MaterialButton f5050;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f5051;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public android.content.res.ColorStateList f5052;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f5053;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public android.content.res.ColorStateList f5054;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public boolean f5055;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public android.content.res.ColorStateList f5056;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f5057;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f5058;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean f5046 = false;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean f5044 = false;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public boolean f5042 = false;

    public C1161(com.google.android.material.button.MaterialButton materialButton, p124.C2548 c2548) {
        this.f5050 = materialButton;
        this.f5047 = c2548;
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public void m5494(android.graphics.PorterDuff.Mode mode) {
        if (this.f5045 != mode) {
            this.f5045 = mode;
            if (m5515() == null || this.f5045 == null) {
                return;
            }
            p003.C0826.m4352(m5515(), this.f5045);
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public android.content.res.ColorStateList m5495() {
        return this.f5052;
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public void m5496(android.content.res.ColorStateList colorStateList) {
        if (this.f5056 != colorStateList) {
            this.f5056 = colorStateList;
            if (m5515() != null) {
                p003.C0826.m4343(m5515(), this.f5056);
            }
        }
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public void m5497(int i) {
        if (m5515() != null) {
            m5515().setTint(i);
        }
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public void m5498(boolean z) {
        this.f5055 = z;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final android.graphics.drawable.InsetDrawable m5499(android.graphics.drawable.Drawable drawable) {
        return new android.graphics.drawable.InsetDrawable(drawable, this.f5048, this.f5058, this.f5053, this.f5049);
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public void m5500(int i) {
        if (this.f5041 != i) {
            this.f5041 = i;
            m5516();
        }
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public void m5501(android.content.res.TypedArray typedArray) {
        this.f5048 = typedArray.getDimensionPixelOffset(p012.C0874.f4156, 0);
        this.f5053 = typedArray.getDimensionPixelOffset(p012.C0874.f4059, 0);
        this.f5058 = typedArray.getDimensionPixelOffset(p012.C0874.f4045, 0);
        this.f5049 = typedArray.getDimensionPixelOffset(p012.C0874.f3924, 0);
        int i = p012.C0874.f4068;
        if (typedArray.hasValue(i)) {
            int dimensionPixelSize = typedArray.getDimensionPixelSize(i, -1);
            this.f5051 = dimensionPixelSize;
            m5513(this.f5047.m9163(dimensionPixelSize));
            this.f5042 = true;
        }
        this.f5041 = typedArray.getDimensionPixelSize(p012.C0874.f3926, 0);
        this.f5045 = p101.C2093.m7571(typedArray.getInt(p012.C0874.f4150, -1), android.graphics.PorterDuff.Mode.SRC_IN);
        this.f5056 = p058.C1345.m6177(this.f5050.getContext(), typedArray, p012.C0874.f3930);
        this.f5052 = p058.C1345.m6177(this.f5050.getContext(), typedArray, p012.C0874.f3937);
        this.f5054 = p058.C1345.m6177(this.f5050.getContext(), typedArray, p012.C0874.f4115);
        this.f5055 = typedArray.getBoolean(p012.C0874.f3878, false);
        int dimensionPixelSize2 = typedArray.getDimensionPixelSize(p012.C0874.f3887, 0);
        int iM8695 = p116.C2415.m8695(this.f5050);
        int paddingTop = this.f5050.getPaddingTop();
        int iM8660 = p116.C2415.m8660(this.f5050);
        int paddingBottom = this.f5050.getPaddingBottom();
        if (typedArray.hasValue(p012.C0874.f4042)) {
            m5518();
        } else {
            this.f5050.setInternalBackground(m5509());
            p124.C2544 c2544M5515 = m5515();
            if (c2544M5515 != null) {
                c2544M5515.m9096(dimensionPixelSize2);
            }
        }
        p116.C2415.m8697(this.f5050, iM8695 + this.f5048, paddingTop + this.f5058, iM8660 + this.f5053, paddingBottom + this.f5049);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int m5502() {
        return this.f5041;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean m5503() {
        return this.f5055;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int m5504() {
        return this.f5051;
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public void m5505(boolean z) {
        this.f5046 = z;
        m5516();
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p124.InterfaceC2539 m5506() {
        android.graphics.drawable.LayerDrawable layerDrawable = this.f5043;
        if (layerDrawable == null || layerDrawable.getNumberOfLayers() <= 1) {
            return null;
        }
        return this.f5043.getNumberOfLayers() > 2 ? (p124.InterfaceC2539) this.f5043.getDrawable(2) : (p124.InterfaceC2539) this.f5043.getDrawable(1);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.content.res.ColorStateList m5507() {
        return this.f5054;
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public void m5508(android.content.res.ColorStateList colorStateList) {
        if (this.f5052 != colorStateList) {
            this.f5052 = colorStateList;
            m5516();
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.graphics.drawable.Drawable m5509() {
        p124.C2544 c2544 = new p124.C2544(this.f5047);
        c2544.m9126(this.f5050.getContext());
        p003.C0826.m4343(c2544, this.f5056);
        android.graphics.PorterDuff.Mode mode = this.f5045;
        if (mode != null) {
            p003.C0826.m4352(c2544, mode);
        }
        c2544.m9116(this.f5041, this.f5052);
        p124.C2544 c2545 = new p124.C2544(this.f5047);
        c2545.setTint(0);
        c2545.m9107(this.f5041, this.f5046 ? p100.C2077.m7471(this.f5050, p012.C0869.f3814) : 0);
        if (f5040) {
            p124.C2544 c2546 = new p124.C2544(this.f5047);
            this.f5057 = c2546;
            p003.C0826.m4342(c2546, -1);
            android.graphics.drawable.RippleDrawable rippleDrawable = new android.graphics.drawable.RippleDrawable(p073.C1601.m6781(this.f5054), m5499(new android.graphics.drawable.LayerDrawable(new android.graphics.drawable.Drawable[]{c2545, c2544})), this.f5057);
            this.f5043 = rippleDrawable;
            return rippleDrawable;
        }
        p073.C1602 c1602 = new p073.C1602(this.f5047);
        this.f5057 = c1602;
        p003.C0826.m4343(c1602, p073.C1601.m6781(this.f5054));
        android.graphics.drawable.LayerDrawable layerDrawable = new android.graphics.drawable.LayerDrawable(new android.graphics.drawable.Drawable[]{c2545, c2544, this.f5057});
        this.f5043 = layerDrawable;
        return m5499(layerDrawable);
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public void m5510(int i) {
        if (this.f5042 && this.f5051 == i) {
            return;
        }
        this.f5051 = i;
        this.f5042 = true;
        m5513(this.f5047.m9163(i));
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public void m5511(android.content.res.ColorStateList colorStateList) {
        if (this.f5054 != colorStateList) {
            this.f5054 = colorStateList;
            boolean z = f5040;
            if (z && (this.f5050.getBackground() instanceof android.graphics.drawable.RippleDrawable)) {
                ((android.graphics.drawable.RippleDrawable) this.f5050.getBackground()).setColor(p073.C1601.m6781(colorStateList));
            } else {
                if (z || !(this.f5050.getBackground() instanceof p073.C1602)) {
                    return;
                }
                ((p073.C1602) this.f5050.getBackground()).setTintList(p073.C1601.m6781(colorStateList));
            }
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public p124.C2548 m5512() {
        return this.f5047;
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public void m5513(p124.C2548 c2548) {
        this.f5047 = c2548;
        m5521(c2548);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public android.graphics.PorterDuff.Mode m5514() {
        return this.f5045;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p124.C2544 m5515() {
        return m5522(false);
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public final void m5516() {
        p124.C2544 c2544M5515 = m5515();
        p124.C2544 c2544M5517 = m5517();
        if (c2544M5515 != null) {
            c2544M5515.m9116(this.f5041, this.f5052);
            if (c2544M5517 != null) {
                c2544M5517.m9107(this.f5041, this.f5046 ? p100.C2077.m7471(this.f5050, p012.C0869.f3814) : 0);
            }
        }
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final p124.C2544 m5517() {
        return m5522(true);
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public void m5518() {
        this.f5044 = true;
        this.f5050.setSupportBackgroundTintList(this.f5056);
        this.f5050.setSupportBackgroundTintMode(this.f5045);
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public android.content.res.ColorStateList m5519() {
        return this.f5056;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean m5520() {
        return this.f5044;
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public final void m5521(p124.C2548 c2548) {
        if (m5515() != null) {
            m5515().setShapeAppearanceModel(c2548);
        }
        if (m5517() != null) {
            m5517().setShapeAppearanceModel(c2548);
        }
        if (m5506() != null) {
            m5506().setShapeAppearanceModel(c2548);
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p124.C2544 m5522(boolean z) {
        android.graphics.drawable.LayerDrawable layerDrawable = this.f5043;
        if (layerDrawable == null || layerDrawable.getNumberOfLayers() <= 0) {
            return null;
        }
        return f5040 ? (p124.C2544) ((android.graphics.drawable.LayerDrawable) ((android.graphics.drawable.InsetDrawable) this.f5043.getDrawable(0)).getDrawable()).getDrawable(!z ? 1 : 0) : (p124.C2544) this.f5043.getDrawable(!z ? 1 : 0);
    }
}
