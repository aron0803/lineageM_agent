package p141;

/* JADX INFO: renamed from: 䆛.ܟ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2663 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final int[] f11535 = {android.R.attr.state_checked};

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static final int[] f11533 = new int[0];

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static final android.graphics.Rect f11534 = new android.graphics.Rect();

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m9490(android.graphics.drawable.Drawable drawable) {
        java.lang.String name = drawable.getClass().getName();
        int i = android.os.Build.VERSION.SDK_INT;
        if (i < 29 || i >= 31 || !"android.graphics.drawable.ColorStateListDrawable".equals(name)) {
            return;
        }
        m9491(drawable);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static void m9491(android.graphics.drawable.Drawable drawable) {
        int[] state = drawable.getState();
        if (state == null || state.length == 0) {
            drawable.setState(f11535);
        } else {
            drawable.setState(f11533);
        }
        drawable.setState(state);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static boolean m9492(android.graphics.drawable.Drawable drawable) {
        if (!(drawable instanceof android.graphics.drawable.DrawableContainer)) {
            if (drawable instanceof p003.InterfaceC0825) {
                return m9492(((p003.InterfaceC0825) drawable).m4340());
            }
            if (drawable instanceof p047.C1300) {
                return m9492(((p047.C1300) drawable).m6004());
            }
            if (drawable instanceof android.graphics.drawable.ScaleDrawable) {
                return m9492(((android.graphics.drawable.ScaleDrawable) drawable).getDrawable());
            }
            return true;
        }
        android.graphics.drawable.Drawable.ConstantState constantState = drawable.getConstantState();
        if (!(constantState instanceof android.graphics.drawable.DrawableContainer.DrawableContainerState)) {
            return true;
        }
        for (android.graphics.drawable.Drawable drawable2 : ((android.graphics.drawable.DrawableContainer.DrawableContainerState) constantState).getChildren()) {
            if (!m9492(drawable2)) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static android.graphics.PorterDuff.Mode m9493(int i, android.graphics.PorterDuff.Mode mode) {
        if (i == 3) {
            return android.graphics.PorterDuff.Mode.SRC_OVER;
        }
        if (i == 5) {
            return android.graphics.PorterDuff.Mode.SRC_IN;
        }
        if (i == 9) {
            return android.graphics.PorterDuff.Mode.SRC_ATOP;
        }
        switch (i) {
            case 14:
                return android.graphics.PorterDuff.Mode.MULTIPLY;
            case 15:
                return android.graphics.PorterDuff.Mode.SCREEN;
            case 16:
                return android.graphics.PorterDuff.Mode.ADD;
            default:
                return mode;
        }
    }
}
