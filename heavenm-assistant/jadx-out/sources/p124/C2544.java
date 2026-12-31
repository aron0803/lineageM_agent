package p124;

/* JADX INFO: renamed from: 㺹.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2544 extends android.graphics.drawable.Drawable implements p124.InterfaceC2539 {

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public static final android.graphics.Paint f11099 = new android.graphics.Paint(1);

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final android.graphics.Path f11100;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final android.graphics.Paint f11101;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public final p124.C2553.InterfaceC2555 f11102;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final android.graphics.Paint f11103;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final android.graphics.Path f11104;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public p124.C2548 f11105;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p124.C2544.C2546 f11106;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public final android.graphics.RectF f11107;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p124.C2557.AbstractC2562[] f11108;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean f11109;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public boolean f11110;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public final p124.C2553 f11111;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public android.graphics.PorterDuffColorFilter f11112;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final android.graphics.Matrix f11113;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public android.graphics.PorterDuffColorFilter f11114;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final android.graphics.RectF f11115;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p124.C2557.AbstractC2562[] f11116;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final android.graphics.Region f11117;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final p089.C1774 f11118;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final android.graphics.RectF f11119;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final android.graphics.Region f11120;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final java.util.BitSet f11121;

    /* JADX INFO: renamed from: 㺹.㫗$ᡋ, reason: contains not printable characters */
    public class C2545 implements p124.C2548.InterfaceC2550 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ float f11123;

        public C2545(float f) {
            this.f11123 = f;
        }

        @Override // p124.C2548.InterfaceC2550
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p124.InterfaceC2541 mo9144(p124.InterfaceC2541 interfaceC2541) {
            return interfaceC2541 instanceof p124.C2538 ? interfaceC2541 : new p124.C2540(this.f11123, interfaceC2541);
        }
    }

    /* JADX INFO: renamed from: 㺹.㫗$Ⲩ, reason: contains not printable characters */
    public class C2547 implements p124.C2553.InterfaceC2555 {
        public C2547() {
        }

        @Override // p124.C2553.InterfaceC2555
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void mo9145(p124.C2557 c2557, android.graphics.Matrix matrix, int i) {
            p124.C2544.this.f11121.set(i, c2557.m9237());
            p124.C2544.this.f11108[i] = c2557.m9225(matrix);
        }

        @Override // p124.C2553.InterfaceC2555
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo9146(p124.C2557 c2557, android.graphics.Matrix matrix, int i) {
            p124.C2544.this.f11121.set(i + 4, c2557.m9237());
            p124.C2544.this.f11116[i] = c2557.m9225(matrix);
        }
    }

    public /* synthetic */ C2544(p124.C2544.C2546 c2546, p124.C2544.C2547 c2547) {
        this(c2546);
    }

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public static int m9090(int i, int i2) {
        return (i * (i2 + (i2 >>> 7))) >>> 8;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static p124.C2544 m9091(android.content.Context context, float f) {
        int iM7470 = p100.C2077.m7470(context, p012.C0869.f3814, p124.C2544.class.getSimpleName());
        p124.C2544 c2544 = new p124.C2544();
        c2544.m9126(context);
        c2544.m9113(android.content.res.ColorStateList.valueOf(iM7470));
        c2544.m9096(f);
        return c2544;
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(android.graphics.Canvas canvas) {
        this.f11103.setColorFilter(this.f11112);
        int alpha = this.f11103.getAlpha();
        this.f11103.setAlpha(m9090(alpha, this.f11106.f11144));
        this.f11101.setColorFilter(this.f11114);
        this.f11101.setStrokeWidth(this.f11106.f11141);
        int alpha2 = this.f11101.getAlpha();
        this.f11101.setAlpha(m9090(alpha2, this.f11106.f11144));
        if (this.f11109) {
            m9110();
            m9131(m9132(), this.f11100);
            this.f11109 = false;
        }
        m9098(canvas);
        if (m9104()) {
            m9108(canvas);
        }
        if (m9106()) {
            m9101(canvas);
        }
        this.f11103.setAlpha(alpha);
        this.f11101.setAlpha(alpha2);
    }

    @Override // android.graphics.drawable.Drawable
    public android.graphics.drawable.Drawable.ConstantState getConstantState() {
        return this.f11106;
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    @android.annotation.TargetApi(21)
    public void getOutline(android.graphics.Outline outline) {
        if (this.f11106.f11142 == 2) {
            return;
        }
        if (m9142()) {
            outline.setRoundRect(getBounds(), m9134() * this.f11106.f11139);
            return;
        }
        m9131(m9132(), this.f11100);
        if (this.f11100.isConvex() || android.os.Build.VERSION.SDK_INT >= 29) {
            try {
                outline.setConvexPath(this.f11100);
            } catch (java.lang.IllegalArgumentException unused) {
            }
        }
    }

    @Override // android.graphics.drawable.Drawable
    public boolean getPadding(android.graphics.Rect rect) {
        android.graphics.Rect rect2 = this.f11106.f11128;
        if (rect2 == null) {
            return super.getPadding(rect);
        }
        rect.set(rect2);
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public android.graphics.Region getTransparentRegion() {
        this.f11117.set(getBounds());
        m9131(m9132(), this.f11100);
        this.f11120.setPath(this.f11100, this.f11117);
        this.f11117.op(this.f11120, android.graphics.Region.Op.DIFFERENCE);
        return this.f11117;
    }

    @Override // android.graphics.drawable.Drawable
    public void invalidateSelf() {
        this.f11109 = true;
        super.invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public boolean isStateful() {
        if (super.isStateful()) {
            return true;
        }
        android.content.res.ColorStateList colorStateList = this.f11106.f11137;
        if (colorStateList != null && colorStateList.isStateful()) {
            return true;
        }
        android.content.res.ColorStateList colorStateList2 = this.f11106.f11133;
        if (colorStateList2 != null && colorStateList2.isStateful()) {
            return true;
        }
        android.content.res.ColorStateList colorStateList3 = this.f11106.f11145;
        if (colorStateList3 != null && colorStateList3.isStateful()) {
            return true;
        }
        android.content.res.ColorStateList colorStateList4 = this.f11106.f11140;
        return colorStateList4 != null && colorStateList4.isStateful();
    }

    @Override // android.graphics.drawable.Drawable
    public android.graphics.drawable.Drawable mutate() {
        this.f11106 = new p124.C2544.C2546(this.f11106);
        return this;
    }

    @Override // android.graphics.drawable.Drawable
    public void onBoundsChange(android.graphics.Rect rect) {
        this.f11109 = true;
        super.onBoundsChange(rect);
    }

    @Override // android.graphics.drawable.Drawable, p101.C2078.InterfaceC2079
    public boolean onStateChange(int[] iArr) {
        boolean z = m9102(iArr) || m9099();
        if (z) {
            invalidateSelf();
        }
        return z;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i) {
        p124.C2544.C2546 c2546 = this.f11106;
        if (c2546.f11144 != i) {
            c2546.f11144 = i;
            m9119();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(android.graphics.ColorFilter colorFilter) {
        this.f11106.f11132 = colorFilter;
        m9119();
    }

    @Override // p124.InterfaceC2539
    public void setShapeAppearanceModel(p124.C2548 c2548) {
        this.f11106.f11134 = c2548;
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public void setTint(int i) {
        setTintList(android.content.res.ColorStateList.valueOf(i));
    }

    @Override // android.graphics.drawable.Drawable
    public void setTintList(android.content.res.ColorStateList colorStateList) {
        this.f11106.f11137 = colorStateList;
        m9099();
        m9119();
    }

    @Override // android.graphics.drawable.Drawable
    public void setTintMode(android.graphics.PorterDuff.Mode mode) {
        p124.C2544.C2546 c2546 = this.f11106;
        if (c2546.f11124 != mode) {
            c2546.f11124 = mode;
            m9099();
            m9119();
        }
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public int m9093() {
        p124.C2544.C2546 c2546 = this.f11106;
        return (int) (((double) c2546.f11135) * java.lang.Math.sin(java.lang.Math.toRadians(c2546.f11136)));
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final void m9094(android.graphics.RectF rectF, android.graphics.Path path) {
        p124.C2553 c2553 = this.f11111;
        p124.C2544.C2546 c2546 = this.f11106;
        c2553.m9216(c2546.f11134, c2546.f11139, rectF, this.f11102, path);
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public float m9095() {
        return this.f11106.f11129;
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public void m9096(float f) {
        p124.C2544.C2546 c2546 = this.f11106;
        if (c2546.f11127 != f) {
            c2546.f11127 = f;
            m9136();
        }
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public void m9097(android.graphics.Canvas canvas, android.graphics.Paint paint, android.graphics.Path path, android.graphics.RectF rectF) {
        m9140(canvas, paint, path, this.f11106.f11134, rectF);
    }

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public final void m9098(android.graphics.Canvas canvas) {
        if (m9115()) {
            canvas.save();
            m9114(canvas);
            if (!this.f11110) {
                m9112(canvas);
                canvas.restore();
                return;
            }
            int iWidth = (int) (this.f11107.width() - getBounds().width());
            int iHeight = (int) (this.f11107.height() - getBounds().height());
            if (iWidth < 0 || iHeight < 0) {
                throw new java.lang.IllegalStateException("Invalid shadow bounds. Check that the treatments result in a valid path.");
            }
            android.graphics.Bitmap bitmapCreateBitmap = android.graphics.Bitmap.createBitmap(((int) this.f11107.width()) + (this.f11106.f11126 * 2) + iWidth, ((int) this.f11107.height()) + (this.f11106.f11126 * 2) + iHeight, android.graphics.Bitmap.Config.ARGB_8888);
            android.graphics.Canvas canvas2 = new android.graphics.Canvas(bitmapCreateBitmap);
            float f = (getBounds().left - this.f11106.f11126) - iWidth;
            float f2 = (getBounds().top - this.f11106.f11126) - iHeight;
            canvas2.translate(-f, -f2);
            m9112(canvas2);
            canvas.drawBitmap(bitmapCreateBitmap, f, f2, (android.graphics.Paint) null);
            bitmapCreateBitmap.recycle();
            canvas.restore();
        }
    }

    /* JADX INFO: renamed from: ࠇ, reason: contains not printable characters */
    public final boolean m9099() {
        android.graphics.PorterDuffColorFilter porterDuffColorFilter = this.f11112;
        android.graphics.PorterDuffColorFilter porterDuffColorFilter2 = this.f11114;
        p124.C2544.C2546 c2546 = this.f11106;
        this.f11112 = m9133(c2546.f11137, c2546.f11124, this.f11103, true);
        p124.C2544.C2546 c2547 = this.f11106;
        this.f11114 = m9133(c2547.f11133, c2547.f11124, this.f11101, false);
        p124.C2544.C2546 c2548 = this.f11106;
        if (c2548.f11138) {
            this.f11118.m7165(c2548.f11137.getColorForState(getState(), 0));
        }
        return (p132.C2590.m9314(porterDuffColorFilter, this.f11112) && p132.C2590.m9314(porterDuffColorFilter2, this.f11114)) ? false : true;
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public boolean m9100() {
        p127.C2568 c2568 = this.f11106.f11130;
        return c2568 != null && c2568.m9269();
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public final void m9101(android.graphics.Canvas canvas) {
        m9140(canvas, this.f11101, this.f11104, this.f11105, m9117());
    }

    /* JADX INFO: renamed from: མ, reason: contains not printable characters */
    public final boolean m9102(int[] iArr) {
        boolean z;
        int color;
        int colorForState;
        int color2;
        int colorForState2;
        if (this.f11106.f11140 == null || color2 == (colorForState2 = this.f11106.f11140.getColorForState(iArr, (color2 = this.f11103.getColor())))) {
            z = false;
        } else {
            this.f11103.setColor(colorForState2);
            z = true;
        }
        if (this.f11106.f11145 == null || color == (colorForState = this.f11106.f11145.getColorForState(iArr, (color = this.f11101.getColor())))) {
            return z;
        }
        this.f11101.setColor(colorForState);
        return true;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public p124.C2548 m9103() {
        return this.f11106.f11134;
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public final boolean m9104() {
        android.graphics.Paint.Style style = this.f11106.f11131;
        return style == android.graphics.Paint.Style.FILL_AND_STROKE || style == android.graphics.Paint.Style.FILL;
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public android.content.res.ColorStateList m9105() {
        return this.f11106.f11140;
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public final boolean m9106() {
        android.graphics.Paint.Style style = this.f11106.f11131;
        return (style == android.graphics.Paint.Style.FILL_AND_STROKE || style == android.graphics.Paint.Style.STROKE) && this.f11101.getStrokeWidth() > 0.0f;
    }

    /* JADX INFO: renamed from: ᓶ, reason: contains not printable characters */
    public void m9107(float f, int i) {
        m9122(f);
        m9128(android.content.res.ColorStateList.valueOf(i));
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final void m9108(android.graphics.Canvas canvas) {
        m9140(canvas, this.f11103, this.f11100, this.f11106.f11134, m9132());
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public float m9109() {
        return this.f11106.f11125;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final void m9110() {
        p124.C2548 c2548M9158 = m9103().m9158(new p124.C2544.C2545(-m9124()));
        this.f11105 = c2548M9158;
        this.f11111.m9212(c2548M9158, this.f11106.f11139, m9117(), this.f11104);
    }

    /* JADX INFO: renamed from: ឡ, reason: contains not printable characters */
    public void m9111(float f) {
        p124.C2544.C2546 c2546 = this.f11106;
        if (c2546.f11129 != f) {
            c2546.f11129 = f;
            m9136();
        }
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final void m9112(android.graphics.Canvas canvas) {
        this.f11121.cardinality();
        if (this.f11106.f11135 != 0) {
            canvas.drawPath(this.f11100, this.f11118.m7163());
        }
        for (int i = 0; i < 4; i++) {
            this.f11108[i].m9241(this.f11118, this.f11106.f11126, canvas);
            this.f11116[i].m9241(this.f11118, this.f11106.f11126, canvas);
        }
        if (this.f11110) {
            int iM9093 = m9093();
            int iM9143 = m9143();
            canvas.translate(-iM9093, -iM9143);
            canvas.drawPath(this.f11100, f11099);
            canvas.translate(iM9093, iM9143);
        }
    }

    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public void m9113(android.content.res.ColorStateList colorStateList) {
        p124.C2544.C2546 c2546 = this.f11106;
        if (c2546.f11140 != colorStateList) {
            c2546.f11140 = colorStateList;
            onStateChange(getState());
        }
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public final void m9114(android.graphics.Canvas canvas) {
        canvas.translate(m9093(), m9143());
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public final boolean m9115() {
        p124.C2544.C2546 c2546 = this.f11106;
        int i = c2546.f11142;
        if (i == 1 || c2546.f11126 <= 0) {
            return false;
        }
        return i == 2 || m9135();
    }

    /* JADX INFO: renamed from: Ḙ, reason: contains not printable characters */
    public void m9116(float f, android.content.res.ColorStateList colorStateList) {
        m9122(f);
        m9128(colorStateList);
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public final android.graphics.RectF m9117() {
        this.f11115.set(m9132());
        float fM9124 = m9124();
        this.f11115.inset(fM9124, fM9124);
        return this.f11115;
    }

    /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
    public void m9118(int i, int i2, int i3, int i4) {
        p124.C2544.C2546 c2546 = this.f11106;
        if (c2546.f11128 == null) {
            c2546.f11128 = new android.graphics.Rect();
        }
        this.f11106.f11128.set(i, i2, i3, i4);
        invalidateSelf();
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public final void m9119() {
        super.invalidateSelf();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final android.graphics.PorterDuffColorFilter m9120(android.graphics.Paint paint, boolean z) {
        int color;
        int iM9138;
        if (!z || (iM9138 = m9138((color = paint.getColor()))) == color) {
            return null;
        }
        return new android.graphics.PorterDuffColorFilter(iM9138, android.graphics.PorterDuff.Mode.SRC_IN);
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public float m9121() {
        return this.f11106.f11127;
    }

    /* JADX INFO: renamed from: ⲻ, reason: contains not printable characters */
    public void m9122(float f) {
        this.f11106.f11141 = f;
        invalidateSelf();
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public float m9123() {
        return this.f11106.f11134.m9170().mo9085(m9132());
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final float m9124() {
        if (m9106()) {
            return this.f11101.getStrokeWidth() / 2.0f;
        }
        return 0.0f;
    }

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public void m9125(float f) {
        p124.C2544.C2546 c2546 = this.f11106;
        if (c2546.f11139 != f) {
            c2546.f11139 = f;
            this.f11109 = true;
            invalidateSelf();
        }
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public void m9126(android.content.Context context) {
        this.f11106.f11130 = new p127.C2568(context);
        m9136();
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public float m9127() {
        return this.f11106.f11134.m9165().mo9085(m9132());
    }

    /* JADX INFO: renamed from: 㜿, reason: contains not printable characters */
    public void m9128(android.content.res.ColorStateList colorStateList) {
        p124.C2544.C2546 c2546 = this.f11106;
        if (c2546.f11145 != colorStateList) {
            c2546.f11145 = colorStateList;
            onStateChange(getState());
        }
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public float m9129() {
        return this.f11106.f11134.m9168().mo9085(m9132());
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public float m9130() {
        return m9121() + m9109();
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final void m9131(android.graphics.RectF rectF, android.graphics.Path path) {
        m9094(rectF, path);
        if (this.f11106.f11143 != 1.0f) {
            this.f11113.reset();
            android.graphics.Matrix matrix = this.f11113;
            float f = this.f11106.f11143;
            matrix.setScale(f, f, rectF.width() / 2.0f, rectF.height() / 2.0f);
            path.transform(this.f11113);
        }
        path.computeBounds(this.f11107, true);
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public android.graphics.RectF m9132() {
        this.f11119.set(getBounds());
        return this.f11119;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final android.graphics.PorterDuffColorFilter m9133(android.content.res.ColorStateList colorStateList, android.graphics.PorterDuff.Mode mode, android.graphics.Paint paint, boolean z) {
        return (colorStateList == null || mode == null) ? m9120(paint, z) : m9141(colorStateList, mode, z);
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public float m9134() {
        return this.f11106.f11134.m9157().mo9085(m9132());
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public boolean m9135() {
        return (m9142() || this.f11100.isConvex() || android.os.Build.VERSION.SDK_INT >= 29) ? false : true;
    }

    /* JADX INFO: renamed from: 㾪, reason: contains not printable characters */
    public final void m9136() {
        float fM9130 = m9130();
        this.f11106.f11126 = (int) java.lang.Math.ceil(0.75f * fM9130);
        this.f11106.f11135 = (int) java.lang.Math.ceil(fM9130 * 0.25f);
        m9099();
        m9119();
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public int m9137() {
        return this.f11106.f11126;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final int m9138(int i) {
        float fM9130 = m9130() + m9095();
        p127.C2568 c2568 = this.f11106.f11130;
        return c2568 != null ? c2568.m9267(i, fM9130) : i;
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public android.content.res.ColorStateList m9139() {
        return this.f11106.f11137;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final void m9140(android.graphics.Canvas canvas, android.graphics.Paint paint, android.graphics.Path path, p124.C2548 c2548, android.graphics.RectF rectF) {
        if (!c2548.m9166(rectF)) {
            canvas.drawPath(path, paint);
        } else {
            float fMo9085 = c2548.m9165().mo9085(rectF) * this.f11106.f11139;
            canvas.drawRoundRect(rectF, fMo9085, fMo9085, paint);
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final android.graphics.PorterDuffColorFilter m9141(android.content.res.ColorStateList colorStateList, android.graphics.PorterDuff.Mode mode, boolean z) {
        int colorForState = colorStateList.getColorForState(getState(), 0);
        if (z) {
            colorForState = m9138(colorForState);
        }
        return new android.graphics.PorterDuffColorFilter(colorForState, mode);
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public boolean m9142() {
        return this.f11106.f11134.m9166(m9132());
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public int m9143() {
        p124.C2544.C2546 c2546 = this.f11106;
        return (int) (((double) c2546.f11135) * java.lang.Math.cos(java.lang.Math.toRadians(c2546.f11136)));
    }

    public C2544() {
        this(new p124.C2548());
    }

    public C2544(android.content.Context context, android.util.AttributeSet attributeSet, int i, int i2) {
        this(p124.C2548.m9154(context, attributeSet, i, i2).m9200());
    }

    public C2544(p124.C2548 c2548) {
        this(new p124.C2544.C2546(c2548, null));
    }

    public C2544(p124.C2544.C2546 c2546) {
        this.f11108 = new p124.C2557.AbstractC2562[4];
        this.f11116 = new p124.C2557.AbstractC2562[4];
        this.f11121 = new java.util.BitSet(8);
        this.f11113 = new android.graphics.Matrix();
        this.f11100 = new android.graphics.Path();
        this.f11104 = new android.graphics.Path();
        this.f11119 = new android.graphics.RectF();
        this.f11115 = new android.graphics.RectF();
        this.f11117 = new android.graphics.Region();
        this.f11120 = new android.graphics.Region();
        android.graphics.Paint paint = new android.graphics.Paint(1);
        this.f11103 = paint;
        android.graphics.Paint paint2 = new android.graphics.Paint(1);
        this.f11101 = paint2;
        this.f11118 = new p089.C1774();
        this.f11111 = new p124.C2553();
        this.f11107 = new android.graphics.RectF();
        this.f11110 = true;
        this.f11106 = c2546;
        paint2.setStyle(android.graphics.Paint.Style.STROKE);
        paint.setStyle(android.graphics.Paint.Style.FILL);
        android.graphics.Paint paint3 = f11099;
        paint3.setColor(-1);
        paint3.setXfermode(new android.graphics.PorterDuffXfermode(android.graphics.PorterDuff.Mode.DST_OUT));
        m9099();
        m9102(getState());
        this.f11102 = new p124.C2544.C2547();
    }

    /* JADX INFO: renamed from: 㺹.㫗$ⰼ, reason: contains not printable characters */
    public static final class C2546 extends android.graphics.drawable.Drawable.ConstantState {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public android.graphics.PorterDuff.Mode f11124;

        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public float f11125;

        /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
        public int f11126;

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public float f11127;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public android.graphics.Rect f11128;

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public float f11129;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p127.C2568 f11130;

        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        public android.graphics.Paint.Style f11131;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public android.graphics.ColorFilter f11132;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public android.content.res.ColorStateList f11133;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p124.C2548 f11134;

        /* JADX INFO: renamed from: わ, reason: contains not printable characters */
        public int f11135;

        /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
        public int f11136;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public android.content.res.ColorStateList f11137;

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public boolean f11138;

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public float f11139;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public android.content.res.ColorStateList f11140;

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public float f11141;

        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public int f11142;

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public float f11143;

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public int f11144;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public android.content.res.ColorStateList f11145;

        public C2546(p124.C2548 c2548, p127.C2568 c2568) {
            this.f11140 = null;
            this.f11145 = null;
            this.f11133 = null;
            this.f11137 = null;
            this.f11124 = android.graphics.PorterDuff.Mode.SRC_IN;
            this.f11128 = null;
            this.f11143 = 1.0f;
            this.f11139 = 1.0f;
            this.f11144 = 255;
            this.f11129 = 0.0f;
            this.f11127 = 0.0f;
            this.f11125 = 0.0f;
            this.f11142 = 0;
            this.f11126 = 0;
            this.f11135 = 0;
            this.f11136 = 0;
            this.f11138 = false;
            this.f11131 = android.graphics.Paint.Style.FILL_AND_STROKE;
            this.f11134 = c2548;
            this.f11130 = c2568;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public int getChangingConfigurations() {
            return 0;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public android.graphics.drawable.Drawable newDrawable() {
            p124.C2544 c2544 = new p124.C2544(this, null);
            c2544.f11109 = true;
            return c2544;
        }

        public C2546(p124.C2544.C2546 c2546) {
            this.f11140 = null;
            this.f11145 = null;
            this.f11133 = null;
            this.f11137 = null;
            this.f11124 = android.graphics.PorterDuff.Mode.SRC_IN;
            this.f11128 = null;
            this.f11143 = 1.0f;
            this.f11139 = 1.0f;
            this.f11144 = 255;
            this.f11129 = 0.0f;
            this.f11127 = 0.0f;
            this.f11125 = 0.0f;
            this.f11142 = 0;
            this.f11126 = 0;
            this.f11135 = 0;
            this.f11136 = 0;
            this.f11138 = false;
            this.f11131 = android.graphics.Paint.Style.FILL_AND_STROKE;
            this.f11134 = c2546.f11134;
            this.f11130 = c2546.f11130;
            this.f11141 = c2546.f11141;
            this.f11132 = c2546.f11132;
            this.f11140 = c2546.f11140;
            this.f11145 = c2546.f11145;
            this.f11124 = c2546.f11124;
            this.f11137 = c2546.f11137;
            this.f11144 = c2546.f11144;
            this.f11143 = c2546.f11143;
            this.f11135 = c2546.f11135;
            this.f11142 = c2546.f11142;
            this.f11138 = c2546.f11138;
            this.f11139 = c2546.f11139;
            this.f11129 = c2546.f11129;
            this.f11127 = c2546.f11127;
            this.f11125 = c2546.f11125;
            this.f11126 = c2546.f11126;
            this.f11136 = c2546.f11136;
            this.f11133 = c2546.f11133;
            this.f11131 = c2546.f11131;
            if (c2546.f11128 != null) {
                this.f11128 = new android.graphics.Rect(c2546.f11128);
            }
        }
    }
}
