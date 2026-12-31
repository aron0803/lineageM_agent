package p089;

/* JADX INFO: renamed from: レ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1774 {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public android.graphics.Paint f9058;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.graphics.Paint f9059;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.graphics.Paint f9060;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f9061;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.graphics.Paint f9062;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final android.graphics.Path f9063;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f9064;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f9065;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static final int[] f9054 = new int[3];

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static final float[] f9057 = {0.0f, 0.5f, 1.0f};

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static final int[] f9055 = new int[4];

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static final float[] f9056 = {0.0f, 0.0f, 0.5f, 1.0f};

    public C1774() {
        this(-16777216);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m7162(android.graphics.Canvas canvas, android.graphics.Matrix matrix, android.graphics.RectF rectF, int i) {
        rectF.bottom += i;
        rectF.offset(0.0f, -i);
        int[] iArr = f9054;
        iArr[0] = this.f9061;
        iArr[1] = this.f9065;
        iArr[2] = this.f9064;
        android.graphics.Paint paint = this.f9060;
        float f = rectF.left;
        paint.setShader(new android.graphics.LinearGradient(f, rectF.top, f, rectF.bottom, iArr, f9057, android.graphics.Shader.TileMode.CLAMP));
        canvas.save();
        canvas.concat(matrix);
        canvas.drawRect(rectF, this.f9060);
        canvas.restore();
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public android.graphics.Paint m7163() {
        return this.f9062;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m7164(android.graphics.Canvas canvas, android.graphics.Matrix matrix, android.graphics.RectF rectF, int i, float f, float f2) {
        float f3;
        boolean z = f2 < 0.0f;
        android.graphics.Path path = this.f9063;
        if (z) {
            int[] iArr = f9055;
            iArr[0] = 0;
            iArr[1] = this.f9061;
            iArr[2] = this.f9065;
            iArr[3] = this.f9064;
            f3 = f;
        } else {
            path.rewind();
            path.moveTo(rectF.centerX(), rectF.centerY());
            f3 = f;
            path.arcTo(rectF, f3, f2);
            path.close();
            float f4 = -i;
            rectF.inset(f4, f4);
            int[] iArr2 = f9055;
            iArr2[0] = 0;
            iArr2[1] = this.f9064;
            iArr2[2] = this.f9065;
            iArr2[3] = this.f9061;
        }
        float fWidth = rectF.width() / 2.0f;
        if (fWidth <= 0.0f) {
            return;
        }
        float f5 = 1.0f - (i / fWidth);
        float[] fArr = f9056;
        fArr[1] = f5;
        fArr[2] = ((1.0f - f5) / 2.0f) + f5;
        this.f9059.setShader(new android.graphics.RadialGradient(rectF.centerX(), rectF.centerY(), fWidth, f9055, fArr, android.graphics.Shader.TileMode.CLAMP));
        canvas.save();
        canvas.concat(matrix);
        if (!z) {
            canvas.clipPath(path, android.graphics.Region.Op.DIFFERENCE);
            canvas.drawPath(path, this.f9058);
        }
        canvas.drawArc(rectF, f3, f2, true, this.f9059);
        canvas.restore();
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public void m7165(int i) {
        this.f9064 = p029.C1106.m5250(i, 68);
        this.f9065 = p029.C1106.m5250(i, 20);
        this.f9061 = p029.C1106.m5250(i, 0);
        this.f9062.setColor(this.f9064);
    }

    public C1774(int i) {
        this.f9063 = new android.graphics.Path();
        this.f9058 = new android.graphics.Paint();
        this.f9062 = new android.graphics.Paint();
        m7165(i);
        this.f9058.setColor(0);
        android.graphics.Paint paint = new android.graphics.Paint(4);
        this.f9059 = paint;
        paint.setStyle(android.graphics.Paint.Style.FILL);
        this.f9060 = new android.graphics.Paint(paint);
    }
}
