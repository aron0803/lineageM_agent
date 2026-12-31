package p141;

/* JADX INFO: renamed from: 䆛.Ṝ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2694 extends android.widget.SeekBar {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p141.C2700 f11594;

    public C2694(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p078.C1688.f8524);
    }

    @Override // android.widget.AbsSeekBar, android.widget.ProgressBar, android.view.View
    public void drawableStateChanged() {
        super.drawableStateChanged();
        this.f11594.m9622();
    }

    @Override // android.widget.AbsSeekBar, android.widget.ProgressBar, android.view.View
    public void jumpDrawablesToCurrentState() {
        super.jumpDrawablesToCurrentState();
        this.f11594.m9623();
    }

    @Override // android.widget.AbsSeekBar, android.widget.ProgressBar, android.view.View
    public synchronized void onDraw(android.graphics.Canvas canvas) {
        super.onDraw(canvas);
        this.f11594.m9625(canvas);
    }

    public C2694(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        p141.C2748.m9801(this, getContext());
        p141.C2700 c2700 = new p141.C2700(this);
        this.f11594 = c2700;
        c2700.mo9497(attributeSet, i);
    }
}
