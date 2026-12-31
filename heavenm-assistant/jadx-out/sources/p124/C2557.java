package p124;

/* JADX INFO: renamed from: 㺹.䆛, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2557 {

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f11189;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    @java.lang.Deprecated
    public float f11190;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    @java.lang.Deprecated
    public float f11191;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    @java.lang.Deprecated
    public float f11192;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    @java.lang.Deprecated
    public float f11193;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    @java.lang.Deprecated
    public float f11195;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    @java.lang.Deprecated
    public float f11196;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final java.util.List<p124.C2557.AbstractC2560> f11194 = new java.util.ArrayList();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final java.util.List<p124.C2557.AbstractC2562> f11188 = new java.util.ArrayList();

    /* JADX INFO: renamed from: 㺹.䆛$ᡋ, reason: contains not printable characters */
    public static class C2558 extends p124.C2557.AbstractC2562 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p124.C2557.C2563 f11197;

        public C2558(p124.C2557.C2563 c2563) {
            this.f11197 = c2563;
        }

        @Override // p124.C2557.AbstractC2562
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo9238(android.graphics.Matrix matrix, p089.C1774 c1774, int i, android.graphics.Canvas canvas) {
            c1774.m7164(canvas, matrix, new android.graphics.RectF(this.f11197.m9257(), this.f11197.m9252(), this.f11197.m9258(), this.f11197.m9260()), i, this.f11197.m9261(), this.f11197.m9253());
        }
    }

    /* JADX INFO: renamed from: 㺹.䆛$ⰼ, reason: contains not printable characters */
    public static class C2559 extends p124.C2557.AbstractC2562 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p124.C2557.C2564 f11198;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final float f11199;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final float f11200;

        public C2559(p124.C2557.C2564 c2564, float f, float f2) {
            this.f11198 = c2564;
            this.f11199 = f;
            this.f11200 = f2;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public float m9239() {
            return (float) java.lang.Math.toDegrees(java.lang.Math.atan((this.f11198.f11214 - this.f11200) / (this.f11198.f11213 - this.f11199)));
        }

        @Override // p124.C2557.AbstractC2562
        /* JADX INFO: renamed from: Ⲩ */
        public void mo9238(android.graphics.Matrix matrix, p089.C1774 c1774, int i, android.graphics.Canvas canvas) {
            android.graphics.RectF rectF = new android.graphics.RectF(0.0f, 0.0f, (float) java.lang.Math.hypot(this.f11198.f11214 - this.f11200, this.f11198.f11213 - this.f11199), 0.0f);
            android.graphics.Matrix matrix2 = new android.graphics.Matrix(matrix);
            matrix2.preTranslate(this.f11199, this.f11200);
            matrix2.preRotate(m9239());
            c1774.m7162(canvas, matrix2, rectF, i);
        }
    }

    /* JADX INFO: renamed from: 㺹.䆛$ⱍ, reason: contains not printable characters */
    public static abstract class AbstractC2560 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.graphics.Matrix f11201 = new android.graphics.Matrix();

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public abstract void mo9240(android.graphics.Matrix matrix, android.graphics.Path path);
    }

    /* JADX INFO: renamed from: 㺹.䆛$Ⲩ, reason: contains not printable characters */
    public class C2561 extends p124.C2557.AbstractC2562 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ java.util.List f11202;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ android.graphics.Matrix f11203;

        public C2561(java.util.List list, android.graphics.Matrix matrix) {
            this.f11202 = list;
            this.f11203 = matrix;
        }

        @Override // p124.C2557.AbstractC2562
        /* JADX INFO: renamed from: Ⲩ */
        public void mo9238(android.graphics.Matrix matrix, p089.C1774 c1774, int i, android.graphics.Canvas canvas) {
            java.util.Iterator it = this.f11202.iterator();
            while (it.hasNext()) {
                ((p124.C2557.AbstractC2562) it.next()).mo9238(this.f11203, c1774, i, canvas);
            }
        }
    }

    /* JADX INFO: renamed from: 㺹.䆛$㫗, reason: contains not printable characters */
    public static abstract class AbstractC2562 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static final android.graphics.Matrix f11205 = new android.graphics.Matrix();

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final void m9241(p089.C1774 c1774, int i, android.graphics.Canvas canvas) {
            mo9238(f11205, c1774, i, canvas);
        }

        /* JADX INFO: renamed from: Ⲩ */
        public abstract void mo9238(android.graphics.Matrix matrix, p089.C1774 c1774, int i, android.graphics.Canvas canvas);
    }

    /* JADX INFO: renamed from: 㺹.䆛$㷘, reason: contains not printable characters */
    public static class C2563 extends p124.C2557.AbstractC2560 {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public static final android.graphics.RectF f11206 = new android.graphics.RectF();

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        @java.lang.Deprecated
        public float f11207;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        @java.lang.Deprecated
        public float f11208;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        @java.lang.Deprecated
        public float f11209;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        @java.lang.Deprecated
        public float f11210;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        @java.lang.Deprecated
        public float f11211;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        @java.lang.Deprecated
        public float f11212;

        public C2563(float f, float f2, float f3, float f4) {
            m9259(f);
            m9256(f2);
            m9251(f3);
            m9250(f4);
        }

        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public final void m9250(float f) {
            this.f11212 = f;
        }

        /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
        public final void m9251(float f) {
            this.f11211 = f;
        }

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public final float m9252() {
            return this.f11208;
        }

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public final float m9253() {
            return this.f11210;
        }

        @Override // p124.C2557.AbstractC2560
        /* JADX INFO: renamed from: Ⲩ */
        public void mo9240(android.graphics.Matrix matrix, android.graphics.Path path) {
            android.graphics.Matrix matrix2 = this.f11201;
            matrix.invert(matrix2);
            path.transform(matrix2);
            android.graphics.RectF rectF = f11206;
            rectF.set(m9257(), m9252(), m9258(), m9260());
            path.arcTo(rectF, m9261(), m9253(), false);
            path.transform(matrix);
        }

        /* JADX INFO: renamed from: わ, reason: contains not printable characters */
        public final void m9254(float f) {
            this.f11209 = f;
        }

        /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
        public final void m9255(float f) {
            this.f11210 = f;
        }

        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public final void m9256(float f) {
            this.f11208 = f;
        }

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public final float m9257() {
            return this.f11207;
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public final float m9258() {
            return this.f11211;
        }

        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public final void m9259(float f) {
            this.f11207 = f;
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public final float m9260() {
            return this.f11212;
        }

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public final float m9261() {
            return this.f11209;
        }
    }

    /* JADX INFO: renamed from: 㺹.䆛$䊌, reason: contains not printable characters */
    public static class C2564 extends p124.C2557.AbstractC2560 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public float f11213;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public float f11214;

        @Override // p124.C2557.AbstractC2560
        /* JADX INFO: renamed from: Ⲩ */
        public void mo9240(android.graphics.Matrix matrix, android.graphics.Path path) {
            android.graphics.Matrix matrix2 = this.f11201;
            matrix.invert(matrix2);
            path.transform(matrix2);
            path.lineTo(this.f11213, this.f11214);
            path.transform(matrix);
        }
    }

    public C2557() {
        m9222(0.0f, 0.0f);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final float m9217() {
        return this.f11192;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final void m9218(float f) {
        this.f11196 = f;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public final void m9219(float f) {
        this.f11191 = f;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public void m9220(float f, float f2, float f3, float f4) {
        m9228(f);
        m9230(f2);
        m9219(f);
        m9227(f2);
        m9218(f3);
        m9234((f3 + f4) % 360.0f);
        this.f11194.clear();
        this.f11188.clear();
        this.f11189 = false;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public float m9221() {
        return this.f11191;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public void m9222(float f, float f2) {
        m9220(f, f2, 270.0f, 0.0f);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final void m9223(float f) {
        if (m9229() == f) {
            return;
        }
        float fM9229 = ((f - m9229()) + 360.0f) % 360.0f;
        if (fM9229 > 180.0f) {
            return;
        }
        p124.C2557.C2563 c2563 = new p124.C2557.C2563(m9221(), m9235(), m9221(), m9235());
        c2563.m9254(m9229());
        c2563.m9255(fM9229);
        this.f11188.add(new p124.C2557.C2558(c2563));
        m9218(f);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final void m9224(p124.C2557.AbstractC2562 abstractC2562, float f, float f2) {
        m9223(f);
        this.f11188.add(abstractC2562);
        m9218(f2);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p124.C2557.AbstractC2562 m9225(android.graphics.Matrix matrix) {
        m9223(m9217());
        return new p124.C2557.C2561(new java.util.ArrayList(this.f11188), matrix);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m9226(float f, float f2, float f3, float f4, float f5, float f6) {
        p124.C2557.C2563 c2563 = new p124.C2557.C2563(f, f2, f3, f4);
        c2563.m9254(f5);
        c2563.m9255(f6);
        this.f11194.add(c2563);
        p124.C2557.C2558 c2558 = new p124.C2557.C2558(c2563);
        float f7 = f5 + f6;
        boolean z = f6 < 0.0f;
        if (z) {
            f5 = (f5 + 180.0f) % 360.0f;
        }
        m9224(c2558, f5, z ? (180.0f + f7) % 360.0f : f7);
        double d = f7;
        m9219(((f + f3) * 0.5f) + (((f3 - f) / 2.0f) * ((float) java.lang.Math.cos(java.lang.Math.toRadians(d)))));
        m9227(((f2 + f4) * 0.5f) + (((f4 - f2) / 2.0f) * ((float) java.lang.Math.sin(java.lang.Math.toRadians(d)))));
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public final void m9227(float f) {
        this.f11195 = f;
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public final void m9228(float f) {
        this.f11193 = f;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final float m9229() {
        return this.f11196;
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final void m9230(float f) {
        this.f11190 = f;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public float m9231() {
        return this.f11193;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m9232(android.graphics.Matrix matrix, android.graphics.Path path) {
        int size = this.f11194.size();
        for (int i = 0; i < size; i++) {
            this.f11194.get(i).mo9240(matrix, path);
        }
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public float m9233() {
        return this.f11190;
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final void m9234(float f) {
        this.f11192 = f;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public float m9235() {
        return this.f11195;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public void m9236(float f, float f2) {
        p124.C2557.C2564 c2564 = new p124.C2557.C2564();
        c2564.f11213 = f;
        c2564.f11214 = f2;
        this.f11194.add(c2564);
        p124.C2557.C2559 c2559 = new p124.C2557.C2559(c2564, m9221(), m9235());
        m9224(c2559, c2559.m9239() + 270.0f, c2559.m9239() + 270.0f);
        m9219(f);
        m9227(f2);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public boolean m9237() {
        return this.f11189;
    }
}
