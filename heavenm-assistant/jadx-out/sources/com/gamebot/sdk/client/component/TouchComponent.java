package com.gamebot.sdk.client.component;

/* JADX INFO: loaded from: classes.dex */
public class TouchComponent extends com.gamebot.sdk.client.component.BaseComponent<com.gamebot.sdk.listener.BaseScriptThreadListener> {
    private int mHeight;
    private int mScreenHeight;
    private int mScreenWidth;
    private int mWidth;

    public TouchComponent(com.gamebot.sdk.listener.BaseScriptThreadListener baseScriptThreadListener) {
        super(baseScriptThreadListener);
    }

    private android.graphics.Point translate(int i, int i2) {
        android.view.WindowManager windowManager = (android.view.WindowManager) this.mListener.getContext().getSystemService("window");
        int rotation = windowManager.getDefaultDisplay().getRotation();
        android.graphics.Point point = new android.graphics.Point();
        windowManager.getDefaultDisplay().getSize(point);
        if (p086.C1741.m7100()) {
            return new android.graphics.Point((int) (((double) i) * (((double) this.mScreenWidth) / ((double) this.mWidth))), (int) (((double) i2) * (((double) this.mScreenHeight) / ((double) this.mHeight))));
        }
        if (rotation != 1) {
            if (rotation == 2) {
                i = (point.x - 1) - i;
                i2 = (point.y - 1) - i2;
            } else if (rotation == 3) {
                i2 = (point.x - 1) - i2;
            }
            int i3 = i2;
            i2 = i;
            i = i3;
        } else {
            i = (point.y - 1) - i;
        }
        return new android.graphics.Point((int) (((double) i2) * (((double) this.mScreenWidth) / ((double) this.mWidth))), (int) (((double) i) * (((double) this.mScreenHeight) / ((double) this.mHeight))));
    }

    public int getScreenHeight() {
        return this.mScreenHeight;
    }

    public int getScreenWidth() {
        return this.mScreenWidth;
    }

    public void setResolution(android.content.Context context, int i, int i2) {
        this.mWidth = i;
        this.mHeight = i2;
        android.graphics.Point pointM7098 = p086.C1741.m7098(context);
        this.mScreenWidth = pointM7098.x;
        this.mScreenHeight = pointM7098.y;
    }

    public void swipe(int i, int i2, int i3, int i4) {
        android.graphics.Point pointTranslate = translate(i, i2);
        android.graphics.Point pointTranslate2 = translate(i3, i4);
        sendRequest(new p061.C1419(110, pointTranslate.x, pointTranslate.y, pointTranslate2.x, pointTranslate2.y, 0));
    }

    public void tap(int i, int i2) {
        tap(i, i2, 50);
    }

    public void tapEx(int i, int i2, int i3, boolean z) {
        android.graphics.Point pointTranslate = z ? translate(i, i2) : new android.graphics.Point(i, i2);
        sendRequest(new p061.C1427(101, pointTranslate.x, pointTranslate.y, 0, i3));
    }

    public void touchDown(int i, int i2) {
        touchDown(i, i2, 0);
    }

    public void touchMove(int i, int i2) {
        touchMove(i, i2, 0);
    }

    public void touchMoveTo(int i, int i2) {
        touchMoveTo(i, i2, 0);
    }

    public void touchUp() {
        touchUp(0);
    }

    public void tap(int i, int i2, int i3) {
        android.graphics.Point pointTranslate = translate(i, i2);
        sendRequest(new p061.C1427(101, pointTranslate.x, pointTranslate.y, 0, i3));
    }

    public void touchDown(int i, int i2, int i3) {
        android.graphics.Point pointTranslate = translate(i, i2);
        sendRequest(new p061.C1427(103, pointTranslate.x, pointTranslate.y, i3));
    }

    public void touchMove(int i, int i2, int i3) {
        android.graphics.Point pointTranslate = translate(i, i2);
        sendRequest(new p061.C1427(105, pointTranslate.x, pointTranslate.y, i3));
    }

    public void touchMoveTo(int i, int i2, int i3) {
        android.graphics.Point pointTranslate = translate(i, i2);
        sendRequest(new p061.C1427(111, pointTranslate.x, pointTranslate.y, i3));
    }

    public void touchUp(int i) {
        sendRequest(new p061.C1427(104, i));
    }

    public void swipe(int i, int i2, int i3, int i4, int i5) {
        android.graphics.Point pointTranslate = translate(i, i2);
        android.graphics.Point pointTranslate2 = translate(i3, i4);
        sendRequest(new p061.C1419(102, pointTranslate.x, pointTranslate.y, pointTranslate2.x, pointTranslate2.y, i5));
    }
}
