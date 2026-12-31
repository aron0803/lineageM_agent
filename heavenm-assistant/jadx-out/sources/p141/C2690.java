package p141;

/* JADX INFO: renamed from: 䆛.Ḙ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2690 {

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static p141.C2690 f11585;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p137.C2615<java.lang.String, p141.C2690.InterfaceC2691> f11587;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p137.C2603<java.lang.String> f11588;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean f11589;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.util.WeakHashMap<android.content.Context, p137.C2603<android.content.res.ColorStateList>> f11590;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public p141.C2690.InterfaceC2692 f11591;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.util.WeakHashMap<android.content.Context, p137.C2616<java.lang.ref.WeakReference<android.graphics.drawable.Drawable.ConstantState>>> f11592 = new java.util.WeakHashMap<>(0);

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public android.util.TypedValue f11593;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static final android.graphics.PorterDuff.Mode f11584 = android.graphics.PorterDuff.Mode.SRC_IN;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static final p141.C2690.C2693 f11586 = new p141.C2690.C2693(6);

    /* JADX INFO: renamed from: 䆛.Ḙ$ᡋ, reason: contains not printable characters */
    public interface InterfaceC2691 {
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        android.graphics.drawable.Drawable m9607(android.content.Context context, org.xmlpull.v1.XmlPullParser xmlPullParser, android.util.AttributeSet attributeSet, android.content.res.Resources.Theme theme);
    }

    /* JADX INFO: renamed from: 䆛.Ḙ$ⰼ, reason: contains not printable characters */
    public interface InterfaceC2692 {
        /* JADX INFO: renamed from: ᡋ */
        android.graphics.PorterDuff.Mode mo9474(int i);

        /* JADX INFO: renamed from: ⰼ */
        android.graphics.drawable.Drawable mo9475(p141.C2690 c2690, android.content.Context context, int i);

        /* JADX INFO: renamed from: Ⲩ */
        boolean mo9477(android.content.Context context, int i, android.graphics.drawable.Drawable drawable);

        /* JADX INFO: renamed from: 㷘 */
        android.content.res.ColorStateList mo9480(android.content.Context context, int i);

        /* JADX INFO: renamed from: 䊌 */
        boolean mo9484(android.content.Context context, int i, android.graphics.drawable.Drawable drawable);
    }

    /* JADX INFO: renamed from: 䆛.Ḙ$Ⲩ, reason: contains not printable characters */
    public static class C2693 extends p137.C2617<java.lang.Integer, android.graphics.PorterDuffColorFilter> {
        public C2693(int i) {
            super(i);
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public static int m9608(int i, android.graphics.PorterDuff.Mode mode) {
            return ((i + 31) * 31) + mode.hashCode();
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public android.graphics.PorterDuffColorFilter m9609(int i, android.graphics.PorterDuff.Mode mode) {
            return m9413(java.lang.Integer.valueOf(m9608(i, mode)));
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public android.graphics.PorterDuffColorFilter m9610(int i, android.graphics.PorterDuff.Mode mode, android.graphics.PorterDuffColorFilter porterDuffColorFilter) {
            return m9417(java.lang.Integer.valueOf(m9608(i, mode)), porterDuffColorFilter);
        }
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public static boolean m9584(android.graphics.drawable.Drawable drawable) {
        return (drawable instanceof p049.C1302) || "android.graphics.drawable.VectorDrawable".equals(drawable.getClass().getName());
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public static void m9586(android.graphics.drawable.Drawable drawable, p141.C2661 c2661, int[] iArr) {
        if (!p141.C2663.m9492(drawable) || drawable.mutate() == drawable) {
            boolean z = c2661.f11528;
            if (z || c2661.f11526) {
                drawable.setColorFilter(m9587(z ? c2661.f11527 : null, c2661.f11526 ? c2661.f11525 : f11584, iArr));
            } else {
                drawable.clearColorFilter();
            }
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static android.graphics.PorterDuffColorFilter m9587(android.content.res.ColorStateList colorStateList, android.graphics.PorterDuff.Mode mode, int[] iArr) {
        if (colorStateList == null || mode == null) {
            return null;
        }
        return m9589(colorStateList.getColorForState(iArr, 0), mode);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static synchronized p141.C2690 m9588() {
        try {
            if (f11585 == null) {
                p141.C2690 c2690 = new p141.C2690();
                f11585 = c2690;
                m9585(c2690);
            }
        } catch (java.lang.Throwable th) {
            throw th;
        }
        return f11585;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static synchronized android.graphics.PorterDuffColorFilter m9589(int i, android.graphics.PorterDuff.Mode mode) {
        android.graphics.PorterDuffColorFilter porterDuffColorFilterM9609;
        p141.C2690.C2693 c2693 = f11586;
        porterDuffColorFilterM9609 = c2693.m9609(i, mode);
        if (porterDuffColorFilterM9609 == null) {
            porterDuffColorFilterM9609 = new android.graphics.PorterDuffColorFilter(i, mode);
            c2693.m9610(i, mode, porterDuffColorFilterM9609);
        }
        return porterDuffColorFilterM9609;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static long m9590(android.util.TypedValue typedValue) {
        return (((long) typedValue.assetCookie) << 32) | ((long) typedValue.data);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final synchronized android.graphics.drawable.Drawable m9591(android.content.Context context, long j) {
        p137.C2616<java.lang.ref.WeakReference<android.graphics.drawable.Drawable.ConstantState>> c2616 = this.f11592.get(context);
        if (c2616 == null) {
            return null;
        }
        java.lang.ref.WeakReference<android.graphics.drawable.Drawable.ConstantState> weakReferenceM9407 = c2616.m9407(j);
        if (weakReferenceM9407 != null) {
            android.graphics.drawable.Drawable.ConstantState constantState = weakReferenceM9407.get();
            if (constantState != null) {
                return constantState.newDrawable(context.getResources());
            }
            c2616.m9409(j);
        }
        return null;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public synchronized void m9592(android.content.Context context) {
        p137.C2616<java.lang.ref.WeakReference<android.graphics.drawable.Drawable.ConstantState>> c2616 = this.f11592.get(context);
        if (c2616 != null) {
            c2616.m9404();
        }
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public synchronized android.graphics.drawable.Drawable m9593(android.content.Context context, int i) {
        return m9604(context, i, false);
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public android.graphics.PorterDuff.Mode m9594(int i) {
        p141.C2690.InterfaceC2692 interfaceC2692 = this.f11591;
        if (interfaceC2692 == null) {
            return null;
        }
        return interfaceC2692.mo9474(i);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final void m9595(android.content.Context context, int i, android.content.res.ColorStateList colorStateList) {
        if (this.f11590 == null) {
            this.f11590 = new java.util.WeakHashMap<>();
        }
        p137.C2603<android.content.res.ColorStateList> c2603 = this.f11590.get(context);
        if (c2603 == null) {
            c2603 = new p137.C2603<>();
            this.f11590.put(context, c2603);
        }
        c2603.m9344(i, colorStateList);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final void m9596(android.content.Context context) {
        if (this.f11589) {
            return;
        }
        this.f11589 = true;
        android.graphics.drawable.Drawable drawableM9593 = m9593(context, p139.C2651.f11382);
        if (drawableM9593 == null || !m9584(drawableM9593)) {
            this.f11589 = false;
            throw new java.lang.IllegalStateException("This app has been built with an incorrect configuration. Please configure your build for VectorDrawableCompat.");
        }
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public boolean m9597(android.content.Context context, int i, android.graphics.drawable.Drawable drawable) {
        p141.C2690.InterfaceC2692 interfaceC2692 = this.f11591;
        return interfaceC2692 != null && interfaceC2692.mo9477(context, i, drawable);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final synchronized boolean m9598(android.content.Context context, long j, android.graphics.drawable.Drawable drawable) {
        try {
            android.graphics.drawable.Drawable.ConstantState constantState = drawable.getConstantState();
            if (constantState == null) {
                return false;
            }
            p137.C2616<java.lang.ref.WeakReference<android.graphics.drawable.Drawable.ConstantState>> c2616 = this.f11592.get(context);
            if (c2616 == null) {
                c2616 = new p137.C2616<>();
                this.f11592.put(context, c2616);
            }
            c2616.m9400(j, new java.lang.ref.WeakReference<>(constantState));
            return true;
        } catch (java.lang.Throwable th) {
            throw th;
        }
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public synchronized android.graphics.drawable.Drawable m9599(android.content.Context context, p141.C2659 c2659, int i) {
        try {
            android.graphics.drawable.Drawable drawableM9603 = m9603(context, i);
            if (drawableM9603 == null) {
                drawableM9603 = c2659.m9684(i);
            }
            if (drawableM9603 == null) {
                return null;
            }
            return m9601(context, i, false, drawableM9603);
        } catch (java.lang.Throwable th) {
            throw th;
        }
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public synchronized void m9600(p141.C2690.InterfaceC2692 interfaceC2692) {
        this.f11591 = interfaceC2692;
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final android.graphics.drawable.Drawable m9601(android.content.Context context, int i, boolean z, android.graphics.drawable.Drawable drawable) {
        android.content.res.ColorStateList colorStateListM9602 = m9602(context, i);
        if (colorStateListM9602 == null) {
            p141.C2690.InterfaceC2692 interfaceC2692 = this.f11591;
            if ((interfaceC2692 == null || !interfaceC2692.mo9484(context, i, drawable)) && !m9597(context, i, drawable) && z) {
                return null;
            }
            return drawable;
        }
        if (p141.C2663.m9492(drawable)) {
            drawable = drawable.mutate();
        }
        android.graphics.drawable.Drawable drawableM4351 = p003.C0826.m4351(drawable);
        p003.C0826.m4343(drawableM4351, colorStateListM9602);
        android.graphics.PorterDuff.Mode modeM9594 = m9594(i);
        if (modeM9594 != null) {
            p003.C0826.m4352(drawableM4351, modeM9594);
        }
        return drawableM4351;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public synchronized android.content.res.ColorStateList m9602(android.content.Context context, int i) {
        android.content.res.ColorStateList colorStateListM9605;
        colorStateListM9605 = m9605(context, i);
        if (colorStateListM9605 == null) {
            p141.C2690.InterfaceC2692 interfaceC2692 = this.f11591;
            colorStateListM9605 = interfaceC2692 == null ? null : interfaceC2692.mo9480(context, i);
            if (colorStateListM9605 != null) {
                m9595(context, i, colorStateListM9605);
            }
        }
        return colorStateListM9605;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final android.graphics.drawable.Drawable m9603(android.content.Context context, int i) {
        int next;
        p137.C2615<java.lang.String, p141.C2690.InterfaceC2691> c2615 = this.f11587;
        if (c2615 == null || c2615.isEmpty()) {
            return null;
        }
        p137.C2603<java.lang.String> c2603 = this.f11588;
        if (c2603 != null) {
            java.lang.String strM9350 = c2603.m9350(i);
            if ("appcompat_skip_skip".equals(strM9350) || (strM9350 != null && this.f11587.get(strM9350) == null)) {
                return null;
            }
        } else {
            this.f11588 = new p137.C2603<>();
        }
        if (this.f11593 == null) {
            this.f11593 = new android.util.TypedValue();
        }
        android.util.TypedValue typedValue = this.f11593;
        android.content.res.Resources resources = context.getResources();
        resources.getValue(i, typedValue, true);
        long jM9590 = m9590(typedValue);
        android.graphics.drawable.Drawable drawableM9591 = m9591(context, jM9590);
        if (drawableM9591 != null) {
            return drawableM9591;
        }
        java.lang.CharSequence charSequence = typedValue.string;
        if (charSequence != null && charSequence.toString().endsWith(".xml")) {
            try {
                android.content.res.XmlResourceParser xml = resources.getXml(i);
                android.util.AttributeSet attributeSetAsAttributeSet = android.util.Xml.asAttributeSet(xml);
                do {
                    next = xml.next();
                    if (next == 2) {
                        break;
                    }
                } while (next != 1);
                if (next != 2) {
                    throw new org.xmlpull.v1.XmlPullParserException("No start tag found");
                }
                java.lang.String name = xml.getName();
                this.f11588.m9344(i, name);
                p141.C2690.InterfaceC2691 interfaceC2691 = this.f11587.get(name);
                if (interfaceC2691 != null) {
                    drawableM9591 = interfaceC2691.m9607(context, xml, attributeSetAsAttributeSet, context.getTheme());
                }
                if (drawableM9591 != null) {
                    drawableM9591.setChangingConfigurations(typedValue.changingConfigurations);
                    m9598(context, jM9590, drawableM9591);
                }
            } catch (java.lang.Exception unused) {
            }
        }
        if (drawableM9591 == null) {
            this.f11588.m9344(i, "appcompat_skip_skip");
        }
        return drawableM9591;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public synchronized android.graphics.drawable.Drawable m9604(android.content.Context context, int i, boolean z) {
        android.graphics.drawable.Drawable drawableM9603;
        try {
            m9596(context);
            drawableM9603 = m9603(context, i);
            if (drawableM9603 == null) {
                drawableM9603 = m9606(context, i);
            }
            if (drawableM9603 == null) {
                drawableM9603 = p066.C1488.m6511(context, i);
            }
            if (drawableM9603 != null) {
                drawableM9603 = m9601(context, i, z, drawableM9603);
            }
            if (drawableM9603 != null) {
                p141.C2663.m9490(drawableM9603);
            }
        } catch (java.lang.Throwable th) {
            throw th;
        }
        return drawableM9603;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final android.content.res.ColorStateList m9605(android.content.Context context, int i) {
        p137.C2603<android.content.res.ColorStateList> c2603;
        java.util.WeakHashMap<android.content.Context, p137.C2603<android.content.res.ColorStateList>> weakHashMap = this.f11590;
        if (weakHashMap == null || (c2603 = weakHashMap.get(context)) == null) {
            return null;
        }
        return c2603.m9350(i);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final android.graphics.drawable.Drawable m9606(android.content.Context context, int i) {
        if (this.f11593 == null) {
            this.f11593 = new android.util.TypedValue();
        }
        android.util.TypedValue typedValue = this.f11593;
        context.getResources().getValue(i, typedValue, true);
        long jM9590 = m9590(typedValue);
        android.graphics.drawable.Drawable drawableM9591 = m9591(context, jM9590);
        if (drawableM9591 != null) {
            return drawableM9591;
        }
        p141.C2690.InterfaceC2692 interfaceC2692 = this.f11591;
        android.graphics.drawable.Drawable drawableMo9475 = interfaceC2692 == null ? null : interfaceC2692.mo9475(this, context, i);
        if (drawableMo9475 != null) {
            drawableMo9475.setChangingConfigurations(typedValue.changingConfigurations);
            m9598(context, jM9590, drawableMo9475);
        }
        return drawableMo9475;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public static void m9585(p141.C2690 c2690) {
    }
}
