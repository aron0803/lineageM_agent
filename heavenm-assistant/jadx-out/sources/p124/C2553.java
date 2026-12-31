package p124;

/* JADX INFO: renamed from: 㺹.㿊, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2553 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p124.C2557[] f11177 = new p124.C2557[4];

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.graphics.Matrix[] f11174 = new android.graphics.Matrix[4];

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.graphics.Matrix[] f11175 = new android.graphics.Matrix[4];

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final android.graphics.PointF f11179 = new android.graphics.PointF();

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final android.graphics.Path f11181 = new android.graphics.Path();

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final android.graphics.Path f11176 = new android.graphics.Path();

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final p124.C2557 f11178 = new p124.C2557();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final float[] f11172 = new float[2];

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final float[] f11173 = new float[2];

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean f11180 = true;

    /* JADX INFO: renamed from: 㺹.㿊$ᡋ, reason: contains not printable characters */
    public static final class C2554 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final android.graphics.Path f11182;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final android.graphics.RectF f11183;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p124.C2548 f11184;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final p124.C2553.InterfaceC2555 f11185;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final float f11186;

        public C2554(p124.C2548 c2548, float f, android.graphics.RectF rectF, p124.C2553.InterfaceC2555 interfaceC2555, android.graphics.Path path) {
            this.f11185 = interfaceC2555;
            this.f11184 = c2548;
            this.f11186 = f;
            this.f11183 = rectF;
            this.f11182 = path;
        }
    }

    /* JADX INFO: renamed from: 㺹.㿊$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2555 {
        /* JADX INFO: renamed from: ᡋ */
        void mo9145(p124.C2557 c2557, android.graphics.Matrix matrix, int i);

        /* JADX INFO: renamed from: Ⲩ */
        void mo9146(p124.C2557 c2557, android.graphics.Matrix matrix, int i);
    }

    public C2553() {
        for (int i = 0; i < 4; i++) {
            this.f11177[i] = new p124.C2557();
            this.f11174[i] = new android.graphics.Matrix();
            this.f11175[i] = new android.graphics.Matrix();
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final p124.C2552 m9204(int i, p124.C2548 c2548) {
        if (i == 1) {
            return c2548.m9167();
        }
        if (i != 2) {
            return i != 3 ? c2548.m9164() : c2548.m9169();
        }
        return c2548.m9160();
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final float m9205(android.graphics.RectF rectF, int i) {
        float[] fArr = this.f11172;
        p124.C2557 c2557 = this.f11177[i];
        fArr[0] = c2557.f11191;
        fArr[1] = c2557.f11195;
        this.f11174[i].mapPoints(fArr);
        return (i == 1 || i == 3) ? java.lang.Math.abs(rectF.centerX() - this.f11172[0]) : java.lang.Math.abs(rectF.centerY() - this.f11172[1]);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final void m9206(p124.C2553.C2554 c2554, int i) {
        this.f11172[0] = this.f11177[i].m9231();
        this.f11172[1] = this.f11177[i].m9233();
        this.f11174[i].mapPoints(this.f11172);
        if (i == 0) {
            android.graphics.Path path = c2554.f11182;
            float[] fArr = this.f11172;
            path.moveTo(fArr[0], fArr[1]);
        } else {
            android.graphics.Path path2 = c2554.f11182;
            float[] fArr2 = this.f11172;
            path2.lineTo(fArr2[0], fArr2[1]);
        }
        this.f11177[i].m9232(this.f11174[i], c2554.f11182);
        p124.C2553.InterfaceC2555 interfaceC2555 = c2554.f11185;
        if (interfaceC2555 != null) {
            interfaceC2555.mo9145(this.f11177[i], this.f11174[i], i);
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final void m9207(p124.C2553.C2554 c2554, int i) {
        int i2 = (i + 1) % 4;
        this.f11172[0] = this.f11177[i].m9221();
        this.f11172[1] = this.f11177[i].m9235();
        this.f11174[i].mapPoints(this.f11172);
        this.f11173[0] = this.f11177[i2].m9231();
        this.f11173[1] = this.f11177[i2].m9233();
        this.f11174[i2].mapPoints(this.f11173);
        float[] fArr = this.f11172;
        float f = fArr[0];
        float[] fArr2 = this.f11173;
        float fMax = java.lang.Math.max(((float) java.lang.Math.hypot(f - fArr2[0], fArr[1] - fArr2[1])) - 0.001f, 0.0f);
        float fM9205 = m9205(c2554.f11183, i);
        this.f11178.m9222(0.0f, 0.0f);
        p124.C2542 c2542M9214 = m9214(i, c2554.f11184);
        c2542M9214.mo7304(fMax, fM9205, c2554.f11186, this.f11178);
        android.graphics.Path path = new android.graphics.Path();
        this.f11178.m9232(this.f11175[i], path);
        if (this.f11180 && (c2542M9214.m9086() || m9211(path, i) || m9211(path, i2))) {
            path.op(path, this.f11176, android.graphics.Path.Op.DIFFERENCE);
            this.f11172[0] = this.f11178.m9231();
            this.f11172[1] = this.f11178.m9233();
            this.f11175[i].mapPoints(this.f11172);
            android.graphics.Path path2 = this.f11181;
            float[] fArr3 = this.f11172;
            path2.moveTo(fArr3[0], fArr3[1]);
            this.f11178.m9232(this.f11175[i], this.f11181);
        } else {
            this.f11178.m9232(this.f11175[i], c2554.f11182);
        }
        p124.C2553.InterfaceC2555 interfaceC2555 = c2554.f11185;
        if (interfaceC2555 != null) {
            interfaceC2555.mo9146(this.f11178, this.f11175[i], i);
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final void m9208(int i, android.graphics.RectF rectF, android.graphics.PointF pointF) {
        if (i == 1) {
            pointF.set(rectF.right, rectF.bottom);
            return;
        }
        if (i == 2) {
            pointF.set(rectF.left, rectF.bottom);
        } else if (i != 3) {
            pointF.set(rectF.right, rectF.top);
        } else {
            pointF.set(rectF.left, rectF.top);
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final float m9209(int i) {
        return (i + 1) * 90;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final p124.InterfaceC2541 m9210(int i, p124.C2548 c2548) {
        if (i == 1) {
            return c2548.m9168();
        }
        if (i != 2) {
            return i != 3 ? c2548.m9165() : c2548.m9157();
        }
        return c2548.m9170();
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final boolean m9211(android.graphics.Path path, int i) {
        android.graphics.Path path2 = new android.graphics.Path();
        this.f11177[i].m9232(this.f11174[i], path2);
        android.graphics.RectF rectF = new android.graphics.RectF();
        path.computeBounds(rectF, true);
        path2.computeBounds(rectF, true);
        path.op(path2, android.graphics.Path.Op.INTERSECT);
        path.computeBounds(rectF, true);
        return !rectF.isEmpty() || (rectF.width() > 1.0f && rectF.height() > 1.0f);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m9212(p124.C2548 c2548, float f, android.graphics.RectF rectF, android.graphics.Path path) {
        m9216(c2548, f, rectF, null, path);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public final void m9213(p124.C2553.C2554 c2554, int i) {
        m9204(i, c2554.f11184).m9202(this.f11177[i], 90.0f, c2554.f11186, c2554.f11183, m9210(i, c2554.f11184));
        float fM9209 = m9209(i);
        this.f11174[i].reset();
        m9208(i, c2554.f11183, this.f11179);
        android.graphics.Matrix matrix = this.f11174[i];
        android.graphics.PointF pointF = this.f11179;
        matrix.setTranslate(pointF.x, pointF.y);
        this.f11174[i].preRotate(fM9209);
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final p124.C2542 m9214(int i, p124.C2548 c2548) {
        if (i == 1) {
            return c2548.m9155();
        }
        if (i != 2) {
            return i != 3 ? c2548.m9159() : c2548.m9156();
        }
        return c2548.m9161();
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public final void m9215(int i) {
        this.f11172[0] = this.f11177[i].m9221();
        this.f11172[1] = this.f11177[i].m9235();
        this.f11174[i].mapPoints(this.f11172);
        float fM9209 = m9209(i);
        this.f11175[i].reset();
        android.graphics.Matrix matrix = this.f11175[i];
        float[] fArr = this.f11172;
        matrix.setTranslate(fArr[0], fArr[1]);
        this.f11175[i].preRotate(fM9209);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m9216(p124.C2548 c2548, float f, android.graphics.RectF rectF, p124.C2553.InterfaceC2555 interfaceC2555, android.graphics.Path path) {
        path.rewind();
        this.f11181.rewind();
        this.f11176.rewind();
        this.f11176.addRect(rectF, android.graphics.Path.Direction.CW);
        p124.C2553.C2554 c2554 = new p124.C2553.C2554(c2548, f, rectF, interfaceC2555, path);
        for (int i = 0; i < 4; i++) {
            m9213(c2554, i);
            m9215(i);
        }
        for (int i2 = 0; i2 < 4; i2++) {
            m9206(c2554, i2);
            m9207(c2554, i2);
        }
        path.close();
        this.f11181.close();
        if (this.f11181.isEmpty()) {
            return;
        }
        path.op(this.f11181, android.graphics.Path.Op.UNION);
    }
}
