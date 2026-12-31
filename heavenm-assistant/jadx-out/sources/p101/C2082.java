package p101;

/* JADX INFO: renamed from: 㛩.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2082 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.lang.ThreadLocal<android.graphics.Matrix> f9825 = new java.lang.ThreadLocal<>();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final java.lang.ThreadLocal<android.graphics.RectF> f9824 = new java.lang.ThreadLocal<>();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m7496(android.view.ViewParent viewParent, android.view.View view, android.graphics.Matrix matrix) {
        java.lang.Object parent = view.getParent();
        if ((parent instanceof android.view.View) && parent != viewParent) {
            android.view.View view2 = (android.view.View) parent;
            m7496(viewParent, view2, matrix);
            matrix.preTranslate(-view2.getScrollX(), -view2.getScrollY());
        }
        matrix.preTranslate(view.getLeft(), view.getTop());
        if (view.getMatrix().isIdentity()) {
            return;
        }
        matrix.preConcat(view.getMatrix());
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static void m7497(android.view.ViewGroup viewGroup, android.view.View view, android.graphics.Rect rect) {
        java.lang.ThreadLocal<android.graphics.Matrix> threadLocal = f9825;
        android.graphics.Matrix matrix = threadLocal.get();
        if (matrix == null) {
            matrix = new android.graphics.Matrix();
            threadLocal.set(matrix);
        } else {
            matrix.reset();
        }
        m7496(viewGroup, view, matrix);
        java.lang.ThreadLocal<android.graphics.RectF> threadLocal2 = f9824;
        android.graphics.RectF rectF = threadLocal2.get();
        if (rectF == null) {
            rectF = new android.graphics.RectF();
            threadLocal2.set(rectF);
        }
        rectF.set(rect);
        matrix.mapRect(rectF);
        rect.set((int) (rectF.left + 0.5f), (int) (rectF.top + 0.5f), (int) (rectF.right + 0.5f), (int) (rectF.bottom + 0.5f));
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m7498(android.view.ViewGroup viewGroup, android.view.View view, android.graphics.Rect rect) {
        rect.set(0, 0, view.getWidth(), view.getHeight());
        m7497(viewGroup, view, rect);
    }
}
