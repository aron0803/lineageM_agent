package p058;

/* JADX INFO: renamed from: ᬉ.㷘, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1349 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final boolean f6360;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public android.graphics.Typeface f6361;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final android.content.res.ColorStateList f6362;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean f6363 = false;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.content.res.ColorStateList f6364;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.content.res.ColorStateList f6365;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final int f6366;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final float f6367;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final java.lang.String f6368;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final float f6369;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final android.content.res.ColorStateList f6370;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final float f6371;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final float f6372;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final int f6373;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final int f6374;

    /* JADX INFO: renamed from: ᬉ.㷘$ᡋ, reason: contains not printable characters */
    public class C1350 extends p058.AbstractC1346 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ p058.AbstractC1346 f6375;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ android.text.TextPaint f6377;

        public C1350(android.text.TextPaint textPaint, p058.AbstractC1346 abstractC1346) {
            this.f6377 = textPaint;
            this.f6375 = abstractC1346;
        }

        @Override // p058.AbstractC1346
        /* JADX INFO: renamed from: ᡋ */
        public void mo2996(android.graphics.Typeface typeface, boolean z) {
            p058.C1349.this.m6190(this.f6377, typeface);
            this.f6375.mo2996(typeface, z);
        }

        @Override // p058.AbstractC1346
        /* JADX INFO: renamed from: Ⲩ */
        public void mo2997(int i) {
            this.f6375.mo2997(i);
        }
    }

    /* JADX INFO: renamed from: ᬉ.㷘$Ⲩ, reason: contains not printable characters */
    public class C1351 extends p079.C1696.AbstractC1700 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ p058.AbstractC1346 f6379;

        public C1351(p058.AbstractC1346 abstractC1346) {
            this.f6379 = abstractC1346;
        }

        @Override // p079.C1696.AbstractC1700
        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public void mo6194(int i) {
            p058.C1349.this.f6363 = true;
            this.f6379.mo2997(i);
        }

        @Override // p079.C1696.AbstractC1700
        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public void mo6195(android.graphics.Typeface typeface) {
            p058.C1349 c1349 = p058.C1349.this;
            c1349.f6361 = android.graphics.Typeface.create(typeface, c1349.f6374);
            p058.C1349.this.f6363 = true;
            this.f6379.mo2996(p058.C1349.this.f6361, false);
        }
    }

    public C1349(android.content.Context context, int i) {
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(i, p012.C0874.f3914);
        this.f6367 = typedArrayObtainStyledAttributes.getDimension(p012.C0874.f4074, 0.0f);
        this.f6364 = p058.C1345.m6177(context, typedArrayObtainStyledAttributes, p012.C0874.f3989);
        this.f6365 = p058.C1345.m6177(context, typedArrayObtainStyledAttributes, p012.C0874.f3891);
        this.f6370 = p058.C1345.m6177(context, typedArrayObtainStyledAttributes, p012.C0874.f3983);
        this.f6374 = typedArrayObtainStyledAttributes.getInt(p012.C0874.f4001, 0);
        this.f6366 = typedArrayObtainStyledAttributes.getInt(p012.C0874.f4032, 1);
        int iM6179 = p058.C1345.m6179(typedArrayObtainStyledAttributes, p012.C0874.f4152, p012.C0874.f4040);
        this.f6373 = typedArrayObtainStyledAttributes.getResourceId(iM6179, 0);
        this.f6368 = typedArrayObtainStyledAttributes.getString(iM6179);
        this.f6360 = typedArrayObtainStyledAttributes.getBoolean(p012.C0874.f4043, false);
        this.f6362 = p058.C1345.m6177(context, typedArrayObtainStyledAttributes, p012.C0874.f4036);
        this.f6372 = typedArrayObtainStyledAttributes.getFloat(p012.C0874.f4070, 0.0f);
        this.f6369 = typedArrayObtainStyledAttributes.getFloat(p012.C0874.f4130, 0.0f);
        this.f6371 = typedArrayObtainStyledAttributes.getFloat(p012.C0874.f3864, 0.0f);
        typedArrayObtainStyledAttributes.recycle();
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m6186(android.content.Context context, p058.AbstractC1346 abstractC1346) {
        if (p058.C1352.m6196()) {
            m6188(context);
        } else {
            m6191();
        }
        int i = this.f6373;
        if (i == 0) {
            this.f6363 = true;
        }
        if (this.f6363) {
            abstractC1346.mo2996(this.f6361, true);
            return;
        }
        try {
            p079.C1696.m6939(context, i, new p058.C1349.C1351(abstractC1346), null);
        } catch (android.content.res.Resources.NotFoundException unused) {
            this.f6363 = true;
            abstractC1346.mo2997(1);
        } catch (java.lang.Exception unused2) {
            this.f6363 = true;
            abstractC1346.mo2997(-3);
        }
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public void m6187(android.content.Context context, android.text.TextPaint textPaint, p058.AbstractC1346 abstractC1346) {
        m6192(context, textPaint, abstractC1346);
        android.content.res.ColorStateList colorStateList = this.f6364;
        textPaint.setColor(colorStateList != null ? colorStateList.getColorForState(textPaint.drawableState, colorStateList.getDefaultColor()) : -16777216);
        float f = this.f6371;
        float f2 = this.f6372;
        float f3 = this.f6369;
        android.content.res.ColorStateList colorStateList2 = this.f6362;
        textPaint.setShadowLayer(f, f2, f3, colorStateList2 != null ? colorStateList2.getColorForState(textPaint.drawableState, colorStateList2.getDefaultColor()) : 0);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.graphics.Typeface m6188(android.content.Context context) {
        if (this.f6363) {
            return this.f6361;
        }
        if (!context.isRestricted()) {
            try {
                android.graphics.Typeface typefaceM6943 = p079.C1696.m6943(context, this.f6373);
                this.f6361 = typefaceM6943;
                if (typefaceM6943 != null) {
                    this.f6361 = android.graphics.Typeface.create(typefaceM6943, this.f6374);
                }
            } catch (android.content.res.Resources.NotFoundException | java.lang.UnsupportedOperationException | java.lang.Exception unused) {
            }
        }
        m6191();
        this.f6363 = true;
        return this.f6361;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m6189(android.content.Context context, android.text.TextPaint textPaint, p058.AbstractC1346 abstractC1346) {
        m6190(textPaint, m6193());
        m6186(context, new p058.C1349.C1350(textPaint, abstractC1346));
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public void m6190(android.text.TextPaint textPaint, android.graphics.Typeface typeface) {
        textPaint.setTypeface(typeface);
        int i = (~typeface.getStyle()) & this.f6374;
        textPaint.setFakeBoldText((i & 1) != 0);
        textPaint.setTextSkewX((i & 2) != 0 ? -0.25f : 0.0f);
        textPaint.setTextSize(this.f6367);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final void m6191() {
        java.lang.String str;
        if (this.f6361 == null && (str = this.f6368) != null) {
            this.f6361 = android.graphics.Typeface.create(str, this.f6374);
        }
        if (this.f6361 == null) {
            int i = this.f6366;
            if (i == 1) {
                this.f6361 = android.graphics.Typeface.SANS_SERIF;
            } else if (i == 2) {
                this.f6361 = android.graphics.Typeface.SERIF;
            } else if (i != 3) {
                this.f6361 = android.graphics.Typeface.DEFAULT;
            } else {
                this.f6361 = android.graphics.Typeface.MONOSPACE;
            }
            this.f6361 = android.graphics.Typeface.create(this.f6361, this.f6374);
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public void m6192(android.content.Context context, android.text.TextPaint textPaint, p058.AbstractC1346 abstractC1346) {
        if (p058.C1352.m6196()) {
            m6190(textPaint, m6188(context));
        } else {
            m6189(context, textPaint, abstractC1346);
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.graphics.Typeface m6193() {
        m6191();
        return this.f6361;
    }
}
