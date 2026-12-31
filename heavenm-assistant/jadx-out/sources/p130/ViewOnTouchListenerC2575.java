package p130;

/* JADX INFO: renamed from: 㿆.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class ViewOnTouchListenerC2575 implements android.view.View.OnTouchListener {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.app.Dialog f11230;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final int f11231;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final int f11232;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final int f11233;

    public ViewOnTouchListenerC2575(android.app.Dialog dialog, android.graphics.Rect rect) {
        this.f11230 = dialog;
        this.f11231 = rect.left;
        this.f11232 = rect.top;
        this.f11233 = android.view.ViewConfiguration.get(dialog.getContext()).getScaledWindowTouchSlop();
    }

    @Override // android.view.View.OnTouchListener
    public boolean onTouch(android.view.View view, android.view.MotionEvent motionEvent) {
        android.view.View viewFindViewById = view.findViewById(android.R.id.content);
        int left = this.f11231 + viewFindViewById.getLeft();
        int width = viewFindViewById.getWidth() + left;
        int top = this.f11232 + viewFindViewById.getTop();
        if (new android.graphics.RectF(left, top, width, viewFindViewById.getHeight() + top).contains(motionEvent.getX(), motionEvent.getY())) {
            return false;
        }
        android.view.MotionEvent motionEventObtain = android.view.MotionEvent.obtain(motionEvent);
        if (motionEvent.getAction() == 1) {
            motionEventObtain.setAction(4);
        }
        if (android.os.Build.VERSION.SDK_INT < 28) {
            motionEventObtain.setAction(0);
            int i = this.f11233;
            motionEventObtain.setLocation((-i) - 1, (-i) - 1);
        }
        view.performClick();
        return this.f11230.onTouchEvent(motionEventObtain);
    }
}
