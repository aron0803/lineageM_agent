package p141;

/* JADX INFO: renamed from: 䆛.㧷, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2723 extends android.widget.RatingBar {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p141.C2667 f11704;

    public C2723(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p078.C1688.f8520);
    }

    @Override // android.widget.RatingBar, android.widget.AbsSeekBar, android.widget.ProgressBar, android.view.View
    public synchronized void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        android.graphics.Bitmap bitmapM9496 = this.f11704.m9496();
        if (bitmapM9496 != null) {
            setMeasuredDimension(android.view.View.resolveSizeAndState(bitmapM9496.getWidth() * getNumStars(), i, 0), getMeasuredHeight());
        }
    }

    public C2723(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        p141.C2748.m9801(this, getContext());
        p141.C2667 c2667 = new p141.C2667(this);
        this.f11704 = c2667;
        c2667.mo9497(attributeSet, i);
    }
}
