package p124;

/* JADX INFO: renamed from: 㺹.㭈, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2548 {

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static final p124.InterfaceC2541 f11147 = new p124.C2538(0.5f);

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public p124.InterfaceC2541 f11148;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public p124.C2542 f11149;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p124.C2552 f11150;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p124.C2552 f11151;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p124.InterfaceC2541 f11152;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p124.C2552 f11153;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public p124.InterfaceC2541 f11154;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public p124.C2542 f11155;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p124.C2552 f11156;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public p124.C2542 f11157;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public p124.C2542 f11158;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public p124.InterfaceC2541 f11159;

    /* JADX INFO: renamed from: 㺹.㭈$ⰼ, reason: contains not printable characters */
    public interface InterfaceC2550 {
        /* JADX INFO: renamed from: Ⲩ */
        p124.InterfaceC2541 mo9144(p124.InterfaceC2541 interfaceC2541);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p124.C2548.C2549 m9147(android.content.Context context, int i, int i2) {
        return m9148(context, i, i2, 0);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static p124.C2548.C2549 m9148(android.content.Context context, int i, int i2, int i3) {
        return m9152(context, i, i2, new p124.C2543(i3));
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static p124.C2548.C2549 m9149(android.content.Context context, android.util.AttributeSet attributeSet, int i, int i2, int i3) {
        return m9151(context, attributeSet, i, i2, new p124.C2543(i3));
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static p124.C2548.C2549 m9150() {
        return new p124.C2548.C2549();
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static p124.C2548.C2549 m9151(android.content.Context context, android.util.AttributeSet attributeSet, int i, int i2, p124.InterfaceC2541 interfaceC2541) {
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p012.C0874.f3868, i, i2);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(p012.C0874.f3993, 0);
        int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(p012.C0874.f3988, 0);
        typedArrayObtainStyledAttributes.recycle();
        return m9152(context, resourceId, resourceId2, interfaceC2541);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p124.C2548.C2549 m9152(android.content.Context context, int i, int i2, p124.InterfaceC2541 interfaceC2541) {
        if (i2 != 0) {
            android.view.ContextThemeWrapper contextThemeWrapper = new android.view.ContextThemeWrapper(context, i);
            i = i2;
            context = contextThemeWrapper;
        }
        android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(i, p012.C0874.f3921);
        try {
            int i3 = typedArrayObtainStyledAttributes.getInt(p012.C0874.f3946, 0);
            int i4 = typedArrayObtainStyledAttributes.getInt(p012.C0874.f4119, i3);
            int i5 = typedArrayObtainStyledAttributes.getInt(p012.C0874.f3900, i3);
            int i6 = typedArrayObtainStyledAttributes.getInt(p012.C0874.f4078, i3);
            int i7 = typedArrayObtainStyledAttributes.getInt(p012.C0874.f4134, i3);
            p124.InterfaceC2541 interfaceC2541M9153 = m9153(typedArrayObtainStyledAttributes, p012.C0874.f4128, interfaceC2541);
            p124.InterfaceC2541 interfaceC2541M9154 = m9153(typedArrayObtainStyledAttributes, p012.C0874.f4003, interfaceC2541M9153);
            p124.InterfaceC2541 interfaceC2541M9155 = m9153(typedArrayObtainStyledAttributes, p012.C0874.f3994, interfaceC2541M9153);
            p124.InterfaceC2541 interfaceC2541M9156 = m9153(typedArrayObtainStyledAttributes, p012.C0874.f4027, interfaceC2541M9153);
            return new p124.C2548.C2549().m9189(i4, interfaceC2541M9154).m9197(i5, interfaceC2541M9155).m9195(i6, interfaceC2541M9156).m9186(i7, m9153(typedArrayObtainStyledAttributes, p012.C0874.f3915, interfaceC2541M9153));
        } finally {
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static p124.InterfaceC2541 m9153(android.content.res.TypedArray typedArray, int i, p124.InterfaceC2541 interfaceC2541) {
        android.util.TypedValue typedValuePeekValue = typedArray.peekValue(i);
        if (typedValuePeekValue != null) {
            int i2 = typedValuePeekValue.type;
            if (i2 == 5) {
                return new p124.C2543(android.util.TypedValue.complexToDimensionPixelSize(typedValuePeekValue.data, typedArray.getResources().getDisplayMetrics()));
            }
            if (i2 == 6) {
                return new p124.C2538(typedValuePeekValue.getFraction(1.0f, 1.0f));
            }
        }
        return interfaceC2541;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static p124.C2548.C2549 m9154(android.content.Context context, android.util.AttributeSet attributeSet, int i, int i2) {
        return m9149(context, attributeSet, i, i2, 0);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public p124.C2542 m9155() {
        return this.f11155;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public p124.C2542 m9156() {
        return this.f11149;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public p124.InterfaceC2541 m9157() {
        return this.f11159;
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public p124.C2548 m9158(p124.C2548.InterfaceC2550 interfaceC2550) {
        return m9162().m9201(interfaceC2550.mo9144(m9157())).m9198(interfaceC2550.mo9144(m9165())).m9193(interfaceC2550.mo9144(m9170())).m9192(interfaceC2550.mo9144(m9168())).m9200();
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public p124.C2542 m9159() {
        return this.f11158;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public p124.C2552 m9160() {
        return this.f11156;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public p124.C2542 m9161() {
        return this.f11157;
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public p124.C2548.C2549 m9162() {
        return new p124.C2548.C2549(this);
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public p124.C2548 m9163(float f) {
        return m9162().m9190(f).m9200();
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public p124.C2552 m9164() {
        return this.f11150;
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public p124.InterfaceC2541 m9165() {
        return this.f11152;
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public boolean m9166(android.graphics.RectF rectF) {
        boolean z = this.f11157.getClass().equals(p124.C2542.class) && this.f11158.getClass().equals(p124.C2542.class) && this.f11149.getClass().equals(p124.C2542.class) && this.f11155.getClass().equals(p124.C2542.class);
        float fMo9085 = this.f11159.mo9085(rectF);
        return z && ((this.f11152.mo9085(rectF) > fMo9085 ? 1 : (this.f11152.mo9085(rectF) == fMo9085 ? 0 : -1)) == 0 && (this.f11148.mo9085(rectF) > fMo9085 ? 1 : (this.f11148.mo9085(rectF) == fMo9085 ? 0 : -1)) == 0 && (this.f11154.mo9085(rectF) > fMo9085 ? 1 : (this.f11154.mo9085(rectF) == fMo9085 ? 0 : -1)) == 0) && ((this.f11150 instanceof p124.C2556) && (this.f11153 instanceof p124.C2556) && (this.f11151 instanceof p124.C2556) && (this.f11156 instanceof p124.C2556));
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public p124.C2552 m9167() {
        return this.f11151;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public p124.InterfaceC2541 m9168() {
        return this.f11154;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public p124.C2552 m9169() {
        return this.f11153;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public p124.InterfaceC2541 m9170() {
        return this.f11148;
    }

    public C2548(p124.C2548.C2549 c2549) {
        this.f11153 = c2549.f11165;
        this.f11150 = c2549.f11162;
        this.f11151 = c2549.f11163;
        this.f11156 = c2549.f11168;
        this.f11159 = c2549.f11171;
        this.f11152 = c2549.f11164;
        this.f11154 = c2549.f11166;
        this.f11148 = c2549.f11160;
        this.f11149 = c2549.f11161;
        this.f11158 = c2549.f11170;
        this.f11155 = c2549.f11167;
        this.f11157 = c2549.f11169;
    }

    /* JADX INFO: renamed from: 㺹.㭈$ᡋ, reason: contains not printable characters */
    public static final class C2549 {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public p124.InterfaceC2541 f11160;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public p124.C2542 f11161;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public p124.C2552 f11162;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p124.C2552 f11163;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public p124.InterfaceC2541 f11164;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p124.C2552 f11165;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public p124.InterfaceC2541 f11166;

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public p124.C2542 f11167;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public p124.C2552 f11168;

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public p124.C2542 f11169;

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public p124.C2542 f11170;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public p124.InterfaceC2541 f11171;

        public C2549() {
            this.f11165 = p124.C2537.m9079();
            this.f11162 = p124.C2537.m9079();
            this.f11163 = p124.C2537.m9079();
            this.f11168 = p124.C2537.m9079();
            this.f11171 = new p124.C2543(0.0f);
            this.f11164 = new p124.C2543(0.0f);
            this.f11166 = new p124.C2543(0.0f);
            this.f11160 = new p124.C2543(0.0f);
            this.f11161 = p124.C2537.m9080();
            this.f11170 = p124.C2537.m9080();
            this.f11167 = p124.C2537.m9080();
            this.f11169 = p124.C2537.m9080();
        }

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public static float m9173(p124.C2552 c2552) {
            if (c2552 instanceof p124.C2556) {
                return ((p124.C2556) c2552).f11187;
            }
            if (c2552 instanceof p124.C2565) {
                return ((p124.C2565) c2552).f11215;
            }
            return -1.0f;
        }

        /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
        public p124.C2548.C2549 m9184(float f) {
            this.f11171 = new p124.C2543(f);
            return this;
        }

        /* JADX INFO: renamed from: խ, reason: contains not printable characters */
        public p124.C2548.C2549 m9185(p124.C2552 c2552) {
            this.f11165 = c2552;
            float fM9173 = m9173(c2552);
            if (fM9173 != -1.0f) {
                m9184(fM9173);
            }
            return this;
        }

        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public p124.C2548.C2549 m9186(int i, p124.InterfaceC2541 interfaceC2541) {
            return m9199(p124.C2537.m9082(i)).m9193(interfaceC2541);
        }

        /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
        public p124.C2548.C2549 m9187(float f) {
            this.f11160 = new p124.C2543(f);
            return this;
        }

        /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
        public p124.C2548.C2549 m9188(p124.C2552 c2552) {
            this.f11162 = c2552;
            float fM9173 = m9173(c2552);
            if (fM9173 != -1.0f) {
                m9194(fM9173);
            }
            return this;
        }

        /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
        public p124.C2548.C2549 m9189(int i, p124.InterfaceC2541 interfaceC2541) {
            return m9185(p124.C2537.m9082(i)).m9201(interfaceC2541);
        }

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public p124.C2548.C2549 m9190(float f) {
            return m9184(f).m9194(f).m9191(f).m9187(f);
        }

        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        public p124.C2548.C2549 m9191(float f) {
            this.f11166 = new p124.C2543(f);
            return this;
        }

        /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
        public p124.C2548.C2549 m9192(p124.InterfaceC2541 interfaceC2541) {
            this.f11166 = interfaceC2541;
            return this;
        }

        /* JADX INFO: renamed from: わ, reason: contains not printable characters */
        public p124.C2548.C2549 m9193(p124.InterfaceC2541 interfaceC2541) {
            this.f11160 = interfaceC2541;
            return this;
        }

        /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
        public p124.C2548.C2549 m9194(float f) {
            this.f11164 = new p124.C2543(f);
            return this;
        }

        /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
        public p124.C2548.C2549 m9195(int i, p124.InterfaceC2541 interfaceC2541) {
            return m9196(p124.C2537.m9082(i)).m9192(interfaceC2541);
        }

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public p124.C2548.C2549 m9196(p124.C2552 c2552) {
            this.f11163 = c2552;
            float fM9173 = m9173(c2552);
            if (fM9173 != -1.0f) {
                m9191(fM9173);
            }
            return this;
        }

        /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
        public p124.C2548.C2549 m9197(int i, p124.InterfaceC2541 interfaceC2541) {
            return m9188(p124.C2537.m9082(i)).m9198(interfaceC2541);
        }

        /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
        public p124.C2548.C2549 m9198(p124.InterfaceC2541 interfaceC2541) {
            this.f11164 = interfaceC2541;
            return this;
        }

        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public p124.C2548.C2549 m9199(p124.C2552 c2552) {
            this.f11168 = c2552;
            float fM9173 = m9173(c2552);
            if (fM9173 != -1.0f) {
                m9187(fM9173);
            }
            return this;
        }

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public p124.C2548 m9200() {
            return new p124.C2548(this);
        }

        /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
        public p124.C2548.C2549 m9201(p124.InterfaceC2541 interfaceC2541) {
            this.f11171 = interfaceC2541;
            return this;
        }

        public C2549(p124.C2548 c2548) {
            this.f11165 = p124.C2537.m9079();
            this.f11162 = p124.C2537.m9079();
            this.f11163 = p124.C2537.m9079();
            this.f11168 = p124.C2537.m9079();
            this.f11171 = new p124.C2543(0.0f);
            this.f11164 = new p124.C2543(0.0f);
            this.f11166 = new p124.C2543(0.0f);
            this.f11160 = new p124.C2543(0.0f);
            this.f11161 = p124.C2537.m9080();
            this.f11170 = p124.C2537.m9080();
            this.f11167 = p124.C2537.m9080();
            this.f11169 = p124.C2537.m9080();
            this.f11165 = c2548.f11153;
            this.f11162 = c2548.f11150;
            this.f11163 = c2548.f11151;
            this.f11168 = c2548.f11156;
            this.f11171 = c2548.f11159;
            this.f11164 = c2548.f11152;
            this.f11166 = c2548.f11154;
            this.f11160 = c2548.f11148;
            this.f11161 = c2548.f11149;
            this.f11170 = c2548.f11158;
            this.f11167 = c2548.f11155;
            this.f11169 = c2548.f11157;
        }
    }

    public C2548() {
        this.f11153 = p124.C2537.m9079();
        this.f11150 = p124.C2537.m9079();
        this.f11151 = p124.C2537.m9079();
        this.f11156 = p124.C2537.m9079();
        this.f11159 = new p124.C2543(0.0f);
        this.f11152 = new p124.C2543(0.0f);
        this.f11154 = new p124.C2543(0.0f);
        this.f11148 = new p124.C2543(0.0f);
        this.f11149 = p124.C2537.m9080();
        this.f11158 = p124.C2537.m9080();
        this.f11155 = p124.C2537.m9080();
        this.f11157 = p124.C2537.m9080();
    }
}
