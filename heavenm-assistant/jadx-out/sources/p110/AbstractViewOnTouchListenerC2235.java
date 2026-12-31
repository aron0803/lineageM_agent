package p110;

/* JADX INFO: renamed from: 㨒.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractViewOnTouchListenerC2235 implements android.view.View.OnTouchListener {

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public static final int f10448 = android.view.ViewConfiguration.getTapTimeout();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int f10449;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public boolean f10450;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public boolean f10451;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean f10452;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int f10453;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public boolean f10454;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final android.view.View f10460;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public boolean f10462;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public boolean f10464;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public java.lang.Runnable f10465;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p110.AbstractViewOnTouchListenerC2235.C2237 f10455 = new p110.AbstractViewOnTouchListenerC2235.C2237();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.view.animation.Interpolator f10456 = new android.view.animation.AccelerateInterpolator();

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public float[] f10457 = {0.0f, 0.0f};

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public float[] f10458 = {Float.MAX_VALUE, Float.MAX_VALUE};

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public float[] f10463 = {0.0f, 0.0f};

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public float[] f10459 = {0.0f, 0.0f};

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public float[] f10461 = {Float.MAX_VALUE, Float.MAX_VALUE};

    /* JADX INFO: renamed from: 㨒.Ⲩ$ᡋ, reason: contains not printable characters */
    public class RunnableC2236 implements java.lang.Runnable {
        public RunnableC2236() {
        }

        @Override // java.lang.Runnable
        public void run() {
            p110.AbstractViewOnTouchListenerC2235 abstractViewOnTouchListenerC2235 = p110.AbstractViewOnTouchListenerC2235.this;
            if (abstractViewOnTouchListenerC2235.f10450) {
                if (abstractViewOnTouchListenerC2235.f10454) {
                    abstractViewOnTouchListenerC2235.f10454 = false;
                    abstractViewOnTouchListenerC2235.f10455.m8024();
                }
                p110.AbstractViewOnTouchListenerC2235.C2237 c2237 = p110.AbstractViewOnTouchListenerC2235.this.f10455;
                if (c2237.m8013() || !p110.AbstractViewOnTouchListenerC2235.this.m8006()) {
                    p110.AbstractViewOnTouchListenerC2235.this.f10450 = false;
                    return;
                }
                p110.AbstractViewOnTouchListenerC2235 abstractViewOnTouchListenerC2236 = p110.AbstractViewOnTouchListenerC2235.this;
                if (abstractViewOnTouchListenerC2236.f10452) {
                    abstractViewOnTouchListenerC2236.f10452 = false;
                    abstractViewOnTouchListenerC2236.m8001();
                }
                c2237.m8018();
                p110.AbstractViewOnTouchListenerC2235.this.mo8011(c2237.m8015(), c2237.m8016());
                p116.C2415.m8700(p110.AbstractViewOnTouchListenerC2235.this.f10460, this);
            }
        }
    }

    /* JADX INFO: renamed from: 㨒.Ⲩ$Ⲩ, reason: contains not printable characters */
    public static class C2237 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f10469;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public float f10470;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int f10472;

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public int f10474;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public float f10475;

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public float f10476;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public long f10477 = Long.MIN_VALUE;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public long f10468 = -1;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public long f10471 = 0;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public int f10473 = 0;

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public int f10467 = 0;

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public boolean m8013() {
            return this.f10468 > 0 && android.view.animation.AnimationUtils.currentAnimationTimeMillis() > this.f10468 + ((long) this.f10474);
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public void m8014() {
            long jCurrentAnimationTimeMillis = android.view.animation.AnimationUtils.currentAnimationTimeMillis();
            this.f10474 = p110.AbstractViewOnTouchListenerC2235.m7991((int) (jCurrentAnimationTimeMillis - this.f10477), 0, this.f10469);
            this.f10476 = m8025(jCurrentAnimationTimeMillis);
            this.f10468 = jCurrentAnimationTimeMillis;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int m8015() {
            return this.f10473;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int m8016() {
            return this.f10467;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public int m8017() {
            float f = this.f10475;
            return (int) (f / java.lang.Math.abs(f));
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m8018() {
            if (this.f10471 == 0) {
                throw new java.lang.RuntimeException("Cannot compute scroll delta before calling start()");
            }
            long jCurrentAnimationTimeMillis = android.view.animation.AnimationUtils.currentAnimationTimeMillis();
            float fM8019 = m8019(m8025(jCurrentAnimationTimeMillis));
            long j = jCurrentAnimationTimeMillis - this.f10471;
            this.f10471 = jCurrentAnimationTimeMillis;
            float f = j * fM8019;
            this.f10473 = (int) (this.f10470 * f);
            this.f10467 = (int) (f * this.f10475);
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public final float m8019(float f) {
            return ((-4.0f) * f * f) + (f * 4.0f);
        }

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public void m8020(int i) {
            this.f10472 = i;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int m8021() {
            float f = this.f10470;
            return (int) (f / java.lang.Math.abs(f));
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public void m8022(float f, float f2) {
            this.f10470 = f;
            this.f10475 = f2;
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public void m8023(int i) {
            this.f10469 = i;
        }

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public void m8024() {
            long jCurrentAnimationTimeMillis = android.view.animation.AnimationUtils.currentAnimationTimeMillis();
            this.f10477 = jCurrentAnimationTimeMillis;
            this.f10468 = -1L;
            this.f10471 = jCurrentAnimationTimeMillis;
            this.f10476 = 0.5f;
            this.f10473 = 0;
            this.f10467 = 0;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final float m8025(long j) {
            long j2 = this.f10477;
            if (j < j2) {
                return 0.0f;
            }
            long j3 = this.f10468;
            if (j3 < 0 || j < j3) {
                return p110.AbstractViewOnTouchListenerC2235.m7992((j - j2) / this.f10472, 0.0f, 1.0f) * 0.5f;
            }
            float f = this.f10476;
            return (1.0f - f) + (f * p110.AbstractViewOnTouchListenerC2235.m7992((j - j3) / this.f10474, 0.0f, 1.0f));
        }
    }

    public AbstractViewOnTouchListenerC2235(android.view.View view) {
        this.f10460 = view;
        float f = android.content.res.Resources.getSystem().getDisplayMetrics().density;
        float f2 = (int) ((1575.0f * f) + 0.5f);
        m7996(f2, f2);
        float f3 = (int) ((f * 315.0f) + 0.5f);
        m7994(f3, f3);
        m8009(1);
        m7998(Float.MAX_VALUE, Float.MAX_VALUE);
        m8003(0.2f, 0.2f);
        m8004(1.0f, 1.0f);
        m8007(f10448);
        m7995(500);
        m8010(500);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static int m7991(int i, int i2, int i3) {
        if (i > i3) {
            return i3;
        }
        return i < i2 ? i2 : i;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static float m7992(float f, float f2, float f3) {
        if (f > f3) {
            return f3;
        }
        return f < f2 ? f2 : f;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0016  */
    @Override // android.view.View.OnTouchListener
    public boolean onTouch(android.view.View view, android.view.MotionEvent motionEvent) {
        if (!this.f10462) {
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 0) {
            if (actionMasked == 1) {
                m7997();
            } else if (actionMasked != 2) {
                if (actionMasked == 3) {
                    m7997();
                }
            }
            return !this.f10451 && this.f10450;
        }
        this.f10452 = true;
        this.f10464 = false;
        this.f10455.m8022(m8008(0, motionEvent.getX(), view.getWidth(), this.f10460.getWidth()), m8008(1, motionEvent.getY(), view.getHeight(), this.f10460.getHeight()));
        if (!this.f10450 && m8006()) {
            m8000();
        }
        if (this.f10451) {
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final float m7993(float f, float f2, float f3, float f4) {
        float interpolation;
        float fM7992 = m7992(f * f2, 0.0f, f3);
        float fM8005 = m8005(f2 - f4, fM7992) - m8005(f4, fM7992);
        if (fM8005 < 0.0f) {
            interpolation = -this.f10456.getInterpolation(-fM8005);
        } else {
            if (fM8005 <= 0.0f) {
                return 0.0f;
            }
            interpolation = this.f10456.getInterpolation(fM8005);
        }
        return m7992(interpolation, -1.0f, 1.0f);
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public p110.AbstractViewOnTouchListenerC2235 m7994(float f, float f2) {
        float[] fArr = this.f10459;
        fArr[0] = f / 1000.0f;
        fArr[1] = f2 / 1000.0f;
        return this;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public p110.AbstractViewOnTouchListenerC2235 m7995(int i) {
        this.f10455.m8020(i);
        return this;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public p110.AbstractViewOnTouchListenerC2235 m7996(float f, float f2) {
        float[] fArr = this.f10461;
        fArr[0] = f / 1000.0f;
        fArr[1] = f2 / 1000.0f;
        return this;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final void m7997() {
        if (this.f10454) {
            this.f10450 = false;
        } else {
            this.f10455.m8014();
        }
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public p110.AbstractViewOnTouchListenerC2235 m7998(float f, float f2) {
        float[] fArr = this.f10458;
        fArr[0] = f;
        fArr[1] = f2;
        return this;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public abstract boolean mo7999(int i);

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public final void m8000() {
        int i;
        if (this.f10465 == null) {
            this.f10465 = new p110.AbstractViewOnTouchListenerC2235.RunnableC2236();
        }
        this.f10450 = true;
        this.f10454 = true;
        if (this.f10464 || (i = this.f10453) <= 0) {
            this.f10465.run();
        } else {
            p116.C2415.m8692(this.f10460, this.f10465, i);
        }
        this.f10464 = true;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m8001() {
        long jUptimeMillis = android.os.SystemClock.uptimeMillis();
        android.view.MotionEvent motionEventObtain = android.view.MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 3, 0.0f, 0.0f, 0);
        this.f10460.onTouchEvent(motionEventObtain);
        motionEventObtain.recycle();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public abstract boolean mo8002(int i);

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public p110.AbstractViewOnTouchListenerC2235 m8003(float f, float f2) {
        float[] fArr = this.f10457;
        fArr[0] = f;
        fArr[1] = f2;
        return this;
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public p110.AbstractViewOnTouchListenerC2235 m8004(float f, float f2) {
        float[] fArr = this.f10463;
        fArr[0] = f / 1000.0f;
        fArr[1] = f2 / 1000.0f;
        return this;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final float m8005(float f, float f2) {
        if (f2 == 0.0f) {
            return 0.0f;
        }
        int i = this.f10449;
        if (i == 0 || i == 1) {
            if (f < f2) {
                if (f >= 0.0f) {
                    return 1.0f - (f / f2);
                }
                if (this.f10450 && i == 1) {
                    return 1.0f;
                }
            }
        } else if (i == 2 && f < 0.0f) {
            return f / (-f2);
        }
        return 0.0f;
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public boolean m8006() {
        p110.AbstractViewOnTouchListenerC2235.C2237 c2237 = this.f10455;
        int iM8017 = c2237.m8017();
        int iM8021 = c2237.m8021();
        if (iM8017 == 0 || !mo7999(iM8017)) {
            return iM8021 != 0 && mo8002(iM8021);
        }
        return true;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public p110.AbstractViewOnTouchListenerC2235 m8007(int i) {
        this.f10453 = i;
        return this;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final float m8008(int i, float f, float f2, float f3) {
        float fM7993 = m7993(this.f10457[i], f2, this.f10458[i], f);
        if (fM7993 == 0.0f) {
            return 0.0f;
        }
        float f4 = this.f10463[i];
        float f5 = this.f10459[i];
        float f6 = this.f10461[i];
        float f7 = f4 * f3;
        return fM7993 > 0.0f ? m7992(fM7993 * f7, f5, f6) : -m7992((-fM7993) * f7, f5, f6);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public p110.AbstractViewOnTouchListenerC2235 m8009(int i) {
        this.f10449 = i;
        return this;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public p110.AbstractViewOnTouchListenerC2235 m8010(int i) {
        this.f10455.m8023(i);
        return this;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public abstract void mo8011(int i, int i2);

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public p110.AbstractViewOnTouchListenerC2235 m8012(boolean z) {
        if (this.f10462 && !z) {
            m7997();
        }
        this.f10462 = z;
        return this;
    }
}
