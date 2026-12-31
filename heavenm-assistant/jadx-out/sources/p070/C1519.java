package p070;

/* JADX INFO: renamed from: Ὗ.ฝ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1519 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final boolean f8110;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final boolean f8111;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final boolean f8112;

    static {
        int i = android.os.Build.VERSION.SDK_INT;
        f8112 = true;
        f8110 = true;
        f8111 = i >= 28;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static android.graphics.Bitmap m6637(android.view.View view, android.graphics.Matrix matrix, android.graphics.RectF rectF, android.view.ViewGroup viewGroup) {
        boolean z;
        boolean zIsAttachedToWindow;
        int iIndexOfChild;
        android.view.ViewGroup viewGroup2;
        if (f8112) {
            z = !view.isAttachedToWindow();
            zIsAttachedToWindow = viewGroup == null ? false : viewGroup.isAttachedToWindow();
        } else {
            z = false;
            zIsAttachedToWindow = false;
        }
        boolean z2 = f8110;
        android.graphics.Bitmap bitmapCreateBitmap = null;
        if (!z2 || !z) {
            iIndexOfChild = 0;
            viewGroup2 = null;
        } else {
            if (!zIsAttachedToWindow) {
                return null;
            }
            viewGroup2 = (android.view.ViewGroup) view.getParent();
            iIndexOfChild = viewGroup2.indexOfChild(view);
            viewGroup.getOverlay().add(view);
        }
        int iRound = java.lang.Math.round(rectF.width());
        int iRound2 = java.lang.Math.round(rectF.height());
        if (iRound > 0 && iRound2 > 0) {
            float fMin = java.lang.Math.min(1.0f, 1048576.0f / (iRound * iRound2));
            int iRound3 = java.lang.Math.round(iRound * fMin);
            int iRound4 = java.lang.Math.round(iRound2 * fMin);
            matrix.postTranslate(-rectF.left, -rectF.top);
            matrix.postScale(fMin, fMin);
            if (f8111) {
                android.graphics.Picture picture = new android.graphics.Picture();
                android.graphics.Canvas canvasBeginRecording = picture.beginRecording(iRound3, iRound4);
                canvasBeginRecording.concat(matrix);
                view.draw(canvasBeginRecording);
                picture.endRecording();
                bitmapCreateBitmap = android.graphics.Bitmap.createBitmap(picture);
            } else {
                bitmapCreateBitmap = android.graphics.Bitmap.createBitmap(iRound3, iRound4, android.graphics.Bitmap.Config.ARGB_8888);
                android.graphics.Canvas canvas = new android.graphics.Canvas(bitmapCreateBitmap);
                canvas.concat(matrix);
                view.draw(canvas);
            }
        }
        if (z2 && z) {
            viewGroup.getOverlay().remove(view);
            viewGroup2.addView(view, iIndexOfChild);
        }
        return bitmapCreateBitmap;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static android.animation.Animator m6638(android.animation.Animator animator, android.animation.Animator animator2) {
        if (animator == null) {
            return animator2;
        }
        if (animator2 == null) {
            return animator;
        }
        android.animation.AnimatorSet animatorSet = new android.animation.AnimatorSet();
        animatorSet.playTogether(animator, animator2);
        return animatorSet;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.view.View m6639(android.view.ViewGroup viewGroup, android.view.View view, android.view.View view2) {
        android.graphics.Matrix matrix = new android.graphics.Matrix();
        matrix.setTranslate(-view2.getScrollX(), -view2.getScrollY());
        p070.C1562.m6694(view, matrix);
        p070.C1562.m6701(viewGroup, matrix);
        android.graphics.RectF rectF = new android.graphics.RectF(0.0f, 0.0f, view.getWidth(), view.getHeight());
        matrix.mapRect(rectF);
        int iRound = java.lang.Math.round(rectF.left);
        int iRound2 = java.lang.Math.round(rectF.top);
        int iRound3 = java.lang.Math.round(rectF.right);
        int iRound4 = java.lang.Math.round(rectF.bottom);
        android.widget.ImageView imageView = new android.widget.ImageView(view.getContext());
        imageView.setScaleType(android.widget.ImageView.ScaleType.CENTER_CROP);
        android.graphics.Bitmap bitmapM6637 = m6637(view, matrix, rectF, viewGroup);
        if (bitmapM6637 != null) {
            imageView.setImageBitmap(bitmapM6637);
        }
        imageView.measure(android.view.View.MeasureSpec.makeMeasureSpec(iRound3 - iRound, 1073741824), android.view.View.MeasureSpec.makeMeasureSpec(iRound4 - iRound2, 1073741824));
        imageView.layout(iRound, iRound2, iRound3, iRound4);
        return imageView;
    }
}
