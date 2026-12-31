package p069;

/* JADX INFO: renamed from: ἷ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1501 extends p124.C2544 {

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final android.graphics.RectF f8046;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public final android.graphics.Paint f8047;

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public int f8048;

    public C1501() {
        this(null);
    }

    @Override // p124.C2544, android.graphics.drawable.Drawable
    public void draw(android.graphics.Canvas canvas) {
        m6535(canvas);
        super.draw(canvas);
        canvas.drawRect(this.f8046, this.f8047);
        m6532(canvas);
    }

    /* JADX INFO: renamed from: ڙ, reason: contains not printable characters */
    public void m6531() {
        m6533(0.0f, 0.0f, 0.0f, 0.0f);
    }

    /* JADX INFO: renamed from: ᑯ, reason: contains not printable characters */
    public final void m6532(android.graphics.Canvas canvas) {
        if (m6534(getCallback())) {
            return;
        }
        canvas.restoreToCount(this.f8048);
    }

    /* JADX INFO: renamed from: ᱼ, reason: contains not printable characters */
    public void m6533(float f, float f2, float f3, float f4) {
        android.graphics.RectF rectF = this.f8046;
        if (f == rectF.left && f2 == rectF.top && f3 == rectF.right && f4 == rectF.bottom) {
            return;
        }
        rectF.set(f, f2, f3, f4);
        invalidateSelf();
    }

    /* JADX INFO: renamed from: Ⲵ, reason: contains not printable characters */
    public final boolean m6534(android.graphics.drawable.Drawable.Callback callback) {
        return callback instanceof android.view.View;
    }

    /* JADX INFO: renamed from: 㡅, reason: contains not printable characters */
    public final void m6535(android.graphics.Canvas canvas) {
        android.graphics.drawable.Drawable.Callback callback = getCallback();
        if (!m6534(callback)) {
            m6536(canvas);
            return;
        }
        android.view.View view = (android.view.View) callback;
        if (view.getLayerType() != 2) {
            view.setLayerType(2, null);
        }
    }

    /* JADX INFO: renamed from: 㵑, reason: contains not printable characters */
    public final void m6536(android.graphics.Canvas canvas) {
        this.f8048 = canvas.saveLayer(0.0f, 0.0f, canvas.getWidth(), canvas.getHeight(), null);
    }

    /* JADX INFO: renamed from: 䄒, reason: contains not printable characters */
    public final void m6537() {
        this.f8047.setStyle(android.graphics.Paint.Style.FILL_AND_STROKE);
        this.f8047.setColor(-1);
        this.f8047.setXfermode(new android.graphics.PorterDuffXfermode(android.graphics.PorterDuff.Mode.DST_OUT));
    }

    /* JADX INFO: renamed from: 䆚, reason: contains not printable characters */
    public boolean m6538() {
        return !this.f8046.isEmpty();
    }

    /* JADX INFO: renamed from: 䈻, reason: contains not printable characters */
    public void m6539(android.graphics.RectF rectF) {
        m6533(rectF.left, rectF.top, rectF.right, rectF.bottom);
    }

    public C1501(p124.C2548 c2548) {
        super(c2548 == null ? new p124.C2548() : c2548);
        this.f8047 = new android.graphics.Paint(1);
        m6537();
        this.f8046 = new android.graphics.RectF();
    }
}
