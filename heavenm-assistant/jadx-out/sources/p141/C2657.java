package p141;

/* JADX INFO: renamed from: 䆛.Խ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2657 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final android.graphics.PorterDuff.Mode f11514 = android.graphics.PorterDuff.Mode.SRC_IN;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static p141.C2657 f11515;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p141.C2690 f11516;

    /* JADX INFO: renamed from: 䆛.Խ$Ⲩ, reason: contains not printable characters */
    public class C2658 implements p141.C2690.InterfaceC2692 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final int[] f11520 = {p078.C1692.f8860, p078.C1692.f8864, p078.C1692.f8845};

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final int[] f11517 = {p078.C1692.f8833, p078.C1692.f8857, p078.C1692.f8850, p078.C1692.f8825, p078.C1692.f8861, p078.C1692.f8846, p078.C1692.f8828};

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final int[] f11518 = {p078.C1692.f8827, p078.C1692.f8826, p078.C1692.f8854, p078.C1692.f8830, p078.C1692.f8832, p078.C1692.f8848, p078.C1692.f8841};

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final int[] f11521 = {p078.C1692.f8844, p078.C1692.f8835, p078.C1692.f8840};

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final int[] f11522 = {p078.C1692.f8839, p078.C1692.f8838};

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final int[] f11519 = {p078.C1692.f8842, p078.C1692.f8852, p078.C1692.f8856, p078.C1692.f8823};

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public final android.content.res.ColorStateList m9472(android.content.Context context, int i) {
            int iM9799 = p141.C2748.m9799(context, p078.C1688.f8529);
            return new android.content.res.ColorStateList(new int[][]{p141.C2748.f11793, p141.C2748.f11800, p141.C2748.f11794, p141.C2748.f11792}, new int[]{p141.C2748.m9798(context, p078.C1688.f8538), p029.C1106.m5249(iM9799, i), p029.C1106.m5249(iM9799, i), i});
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public final android.content.res.ColorStateList m9473(android.content.Context context) {
            return m9472(context, p141.C2748.m9799(context, p078.C1688.f8535));
        }

        @Override // p141.C2690.InterfaceC2692
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public android.graphics.PorterDuff.Mode mo9474(int i) {
            if (i == p078.C1692.f8834) {
                return android.graphics.PorterDuff.Mode.MULTIPLY;
            }
            return null;
        }

        @Override // p141.C2690.InterfaceC2692
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public android.graphics.drawable.Drawable mo9475(p141.C2690 c2690, android.content.Context context, int i) {
            if (i == p078.C1692.f8862) {
                return new android.graphics.drawable.LayerDrawable(new android.graphics.drawable.Drawable[]{c2690.m9593(context, p078.C1692.f8835), c2690.m9593(context, p078.C1692.f8854)});
            }
            if (i == p078.C1692.f8824) {
                return m9481(c2690, context, p078.C1690.f8572);
            }
            if (i == p078.C1692.f8831) {
                return m9481(c2690, context, p078.C1690.f8582);
            }
            if (i == p078.C1692.f8822) {
                return m9481(c2690, context, p078.C1690.f8579);
            }
            return null;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final boolean m9476(int[] iArr, int i) {
            for (int i2 : iArr) {
                if (i2 == i) {
                    return true;
                }
            }
            return false;
        }

        /* JADX WARN: Code duplicated, block: B:23:0x0050  */
        /* JADX WARN: Code duplicated, block: B:25:0x0056  */
        /* JADX WARN: Code duplicated, block: B:28:0x0067  */
        /* JADX WARN: Code duplicated, block: B:30:0x006b A[RETURN] */
        @Override // p141.C2690.InterfaceC2692
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean mo9477(android.content.Context context, int i, android.graphics.drawable.Drawable drawable) {
            int i2;
            boolean z;
            int iRound;
            android.graphics.PorterDuff.Mode mode = p141.C2657.f11514;
            if (!m9476(this.f11520, i)) {
                if (m9476(this.f11518, i)) {
                    i2 = p078.C1688.f8525;
                } else {
                    if (m9476(this.f11521, i)) {
                        mode = android.graphics.PorterDuff.Mode.MULTIPLY;
                    } else {
                        if (i == p078.C1692.f8853) {
                            iRound = java.lang.Math.round(40.8f);
                            i2 = 16842800;
                            mode = mode;
                        } else if (i != p078.C1692.f8858) {
                            i2 = 0;
                            z = false;
                            iRound = -1;
                        }
                        z = true;
                    }
                    mode = mode;
                    iRound = -1;
                    i2 = 16842801;
                    z = true;
                }
                if (z) {
                    return false;
                }
                if (p141.C2663.m9492(drawable)) {
                    drawable = drawable.mutate();
                }
                drawable.setColorFilter(p141.C2657.m9467(p141.C2748.m9799(context, i2), mode));
                if (iRound != -1) {
                    drawable.setAlpha(iRound);
                }
                return true;
            }
            i2 = p078.C1688.f8517;
            z = true;
            iRound = -1;
            if (z) {
                return false;
            }
            if (p141.C2663.m9492(drawable)) {
                drawable = drawable.mutate();
            }
            drawable.setColorFilter(p141.C2657.m9467(p141.C2748.m9799(context, i2), mode));
            if (iRound != -1) {
                drawable.setAlpha(iRound);
            }
            return true;
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public final android.content.res.ColorStateList m9478(android.content.Context context) {
            return m9472(context, 0);
        }

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public final android.content.res.ColorStateList m9479(android.content.Context context) {
            int[][] iArr = new int[3][];
            int[] iArr2 = new int[3];
            int i = p078.C1688.f8512;
            android.content.res.ColorStateList colorStateListM9803 = p141.C2748.m9803(context, i);
            if (colorStateListM9803 == null || !colorStateListM9803.isStateful()) {
                iArr[0] = p141.C2748.f11793;
                iArr2[0] = p141.C2748.m9798(context, i);
                iArr[1] = p141.C2748.f11795;
                iArr2[1] = p141.C2748.m9799(context, p078.C1688.f8525);
                iArr[2] = p141.C2748.f11792;
                iArr2[2] = p141.C2748.m9799(context, i);
            } else {
                int[] iArr3 = p141.C2748.f11793;
                iArr[0] = iArr3;
                iArr2[0] = colorStateListM9803.getColorForState(iArr3, 0);
                iArr[1] = p141.C2748.f11795;
                iArr2[1] = p141.C2748.m9799(context, p078.C1688.f8525);
                iArr[2] = p141.C2748.f11792;
                iArr2[2] = colorStateListM9803.getDefaultColor();
            }
            return new android.content.res.ColorStateList(iArr, iArr2);
        }

        @Override // p141.C2690.InterfaceC2692
        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public android.content.res.ColorStateList mo9480(android.content.Context context, int i) {
            if (i == p078.C1692.f8863) {
                return p002.C0824.m4339(context, p078.C1686.f8467);
            }
            if (i == p078.C1692.f8851) {
                return p002.C0824.m4339(context, p078.C1686.f8460);
            }
            if (i == p078.C1692.f8834) {
                return m9479(context);
            }
            if (i == p078.C1692.f8843) {
                return m9482(context);
            }
            if (i == p078.C1692.f8837) {
                return m9478(context);
            }
            if (i == p078.C1692.f8866) {
                return m9473(context);
            }
            if (i == p078.C1692.f8847 || i == p078.C1692.f8859) {
                return p002.C0824.m4339(context, p078.C1686.f8465);
            }
            if (m9476(this.f11517, i)) {
                return p141.C2748.m9803(context, p078.C1688.f8517);
            }
            if (m9476(this.f11522, i)) {
                return p002.C0824.m4339(context, p078.C1686.f8466);
            }
            if (m9476(this.f11519, i)) {
                return p002.C0824.m4339(context, p078.C1686.f8462);
            }
            if (i == p078.C1692.f8865) {
                return p002.C0824.m4339(context, p078.C1686.f8463);
            }
            return null;
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public final android.graphics.drawable.LayerDrawable m9481(p141.C2690 c2690, android.content.Context context, int i) {
            android.graphics.drawable.BitmapDrawable bitmapDrawable;
            android.graphics.drawable.BitmapDrawable bitmapDrawable2;
            android.graphics.drawable.BitmapDrawable bitmapDrawable3;
            int dimensionPixelSize = context.getResources().getDimensionPixelSize(i);
            android.graphics.drawable.Drawable drawableM9593 = c2690.m9593(context, p078.C1692.f8855);
            android.graphics.drawable.Drawable drawableM9594 = c2690.m9593(context, p078.C1692.f8849);
            if ((drawableM9593 instanceof android.graphics.drawable.BitmapDrawable) && drawableM9593.getIntrinsicWidth() == dimensionPixelSize && drawableM9593.getIntrinsicHeight() == dimensionPixelSize) {
                bitmapDrawable = (android.graphics.drawable.BitmapDrawable) drawableM9593;
                bitmapDrawable2 = new android.graphics.drawable.BitmapDrawable(bitmapDrawable.getBitmap());
            } else {
                android.graphics.Bitmap bitmapCreateBitmap = android.graphics.Bitmap.createBitmap(dimensionPixelSize, dimensionPixelSize, android.graphics.Bitmap.Config.ARGB_8888);
                android.graphics.Canvas canvas = new android.graphics.Canvas(bitmapCreateBitmap);
                drawableM9593.setBounds(0, 0, dimensionPixelSize, dimensionPixelSize);
                drawableM9593.draw(canvas);
                bitmapDrawable = new android.graphics.drawable.BitmapDrawable(bitmapCreateBitmap);
                bitmapDrawable2 = new android.graphics.drawable.BitmapDrawable(bitmapCreateBitmap);
            }
            bitmapDrawable2.setTileModeX(android.graphics.Shader.TileMode.REPEAT);
            if ((drawableM9594 instanceof android.graphics.drawable.BitmapDrawable) && drawableM9594.getIntrinsicWidth() == dimensionPixelSize && drawableM9594.getIntrinsicHeight() == dimensionPixelSize) {
                bitmapDrawable3 = (android.graphics.drawable.BitmapDrawable) drawableM9594;
            } else {
                android.graphics.Bitmap bitmapCreateBitmap2 = android.graphics.Bitmap.createBitmap(dimensionPixelSize, dimensionPixelSize, android.graphics.Bitmap.Config.ARGB_8888);
                android.graphics.Canvas canvas2 = new android.graphics.Canvas(bitmapCreateBitmap2);
                drawableM9594.setBounds(0, 0, dimensionPixelSize, dimensionPixelSize);
                drawableM9594.draw(canvas2);
                bitmapDrawable3 = new android.graphics.drawable.BitmapDrawable(bitmapCreateBitmap2);
            }
            android.graphics.drawable.LayerDrawable layerDrawable = new android.graphics.drawable.LayerDrawable(new android.graphics.drawable.Drawable[]{bitmapDrawable, bitmapDrawable3, bitmapDrawable2});
            layerDrawable.setId(0, android.R.id.background);
            layerDrawable.setId(1, android.R.id.secondaryProgress);
            layerDrawable.setId(2, android.R.id.progress);
            return layerDrawable;
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public final android.content.res.ColorStateList m9482(android.content.Context context) {
            return m9472(context, p141.C2748.m9799(context, p078.C1688.f8538));
        }

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public final void m9483(android.graphics.drawable.Drawable drawable, int i, android.graphics.PorterDuff.Mode mode) {
            if (p141.C2663.m9492(drawable)) {
                drawable = drawable.mutate();
            }
            if (mode == null) {
                mode = p141.C2657.f11514;
            }
            drawable.setColorFilter(p141.C2657.m9467(i, mode));
        }

        @Override // p141.C2690.InterfaceC2692
        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public boolean mo9484(android.content.Context context, int i, android.graphics.drawable.Drawable drawable) {
            if (i == p078.C1692.f8829) {
                android.graphics.drawable.LayerDrawable layerDrawable = (android.graphics.drawable.LayerDrawable) drawable;
                android.graphics.drawable.Drawable drawableFindDrawableByLayerId = layerDrawable.findDrawableByLayerId(android.R.id.background);
                int i2 = p078.C1688.f8517;
                m9483(drawableFindDrawableByLayerId, p141.C2748.m9799(context, i2), p141.C2657.f11514);
                m9483(layerDrawable.findDrawableByLayerId(android.R.id.secondaryProgress), p141.C2748.m9799(context, i2), p141.C2657.f11514);
                m9483(layerDrawable.findDrawableByLayerId(android.R.id.progress), p141.C2748.m9799(context, p078.C1688.f8525), p141.C2657.f11514);
                return true;
            }
            if (i != p078.C1692.f8824 && i != p078.C1692.f8831 && i != p078.C1692.f8822) {
                return false;
            }
            android.graphics.drawable.LayerDrawable layerDrawable2 = (android.graphics.drawable.LayerDrawable) drawable;
            m9483(layerDrawable2.findDrawableByLayerId(android.R.id.background), p141.C2748.m9798(context, p078.C1688.f8517), p141.C2657.f11514);
            android.graphics.drawable.Drawable drawableFindDrawableByLayerId2 = layerDrawable2.findDrawableByLayerId(android.R.id.secondaryProgress);
            int i3 = p078.C1688.f8525;
            m9483(drawableFindDrawableByLayerId2, p141.C2748.m9799(context, i3), p141.C2657.f11514);
            m9483(layerDrawable2.findDrawableByLayerId(android.R.id.progress), p141.C2748.m9799(context, i3), p141.C2657.f11514);
            return true;
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static synchronized void m9463() {
        if (f11515 == null) {
            p141.C2657 c2657 = new p141.C2657();
            f11515 = c2657;
            c2657.f11516 = p141.C2690.m9588();
            f11515.f11516.m9600(new p141.C2657.C2658());
        }
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static void m9464(android.graphics.drawable.Drawable drawable, p141.C2661 c2661, int[] iArr) {
        p141.C2690.m9586(drawable, c2661, iArr);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static synchronized p141.C2657 m9465() {
        try {
            if (f11515 == null) {
                m9463();
            }
        } catch (java.lang.Throwable th) {
            throw th;
        }
        return f11515;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static synchronized android.graphics.PorterDuffColorFilter m9467(int i, android.graphics.PorterDuff.Mode mode) {
        return p141.C2690.m9589(i, mode);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public synchronized android.graphics.drawable.Drawable m9468(android.content.Context context, int i) {
        return this.f11516.m9593(context, i);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public synchronized android.content.res.ColorStateList m9469(android.content.Context context, int i) {
        return this.f11516.m9602(context, i);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public synchronized void m9470(android.content.Context context) {
        this.f11516.m9592(context);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public synchronized android.graphics.drawable.Drawable m9471(android.content.Context context, int i, boolean z) {
        return this.f11516.m9604(context, i, z);
    }
}
