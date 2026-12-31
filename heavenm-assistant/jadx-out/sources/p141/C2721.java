package p141;

/* JADX INFO: renamed from: 䆛.㝬, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2721 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.view.View f11693;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.widget.TextView f11694;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final int[] f11695;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final android.content.Context f11696;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final int[] f11697;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final android.view.WindowManager.LayoutParams f11698;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final android.graphics.Rect f11699;

    public C2721(android.content.Context context) {
        android.view.WindowManager.LayoutParams layoutParams = new android.view.WindowManager.LayoutParams();
        this.f11698 = layoutParams;
        this.f11699 = new android.graphics.Rect();
        this.f11695 = new int[2];
        this.f11697 = new int[2];
        this.f11696 = context;
        android.view.View viewInflate = android.view.LayoutInflater.from(context).inflate(p078.C1689.f8560, (android.view.ViewGroup) null);
        this.f11693 = viewInflate;
        this.f11694 = (android.widget.TextView) viewInflate.findViewById(p078.C1687.f8490);
        layoutParams.setTitle(getClass().getSimpleName());
        layoutParams.packageName = context.getPackageName();
        layoutParams.type = 1002;
        layoutParams.width = -2;
        layoutParams.height = -2;
        layoutParams.format = -3;
        layoutParams.windowAnimations = p078.C1684.f8457;
        layoutParams.flags = 24;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static android.view.View m9685(android.view.View view) {
        android.view.View rootView = view.getRootView();
        android.view.ViewGroup.LayoutParams layoutParams = rootView.getLayoutParams();
        if (!(layoutParams instanceof android.view.WindowManager.LayoutParams) || ((android.view.WindowManager.LayoutParams) layoutParams).type != 2) {
            for (android.content.Context context = view.getContext(); context instanceof android.content.ContextWrapper; context = ((android.content.ContextWrapper) context).getBaseContext()) {
                if (context instanceof android.app.Activity) {
                    return ((android.app.Activity) context).getWindow().getDecorView();
                }
            }
        }
        return rootView;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m9686() {
        if (m9688()) {
            ((android.view.WindowManager) this.f11696.getSystemService("window")).removeView(this.f11693);
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m9687(android.view.View view, int i, int i2, boolean z, android.view.WindowManager.LayoutParams layoutParams) {
        int height;
        int i3;
        layoutParams.token = view.getApplicationWindowToken();
        int dimensionPixelOffset = this.f11696.getResources().getDimensionPixelOffset(p078.C1690.f8583);
        if (view.getWidth() < dimensionPixelOffset) {
            i = view.getWidth() / 2;
        }
        if (view.getHeight() >= dimensionPixelOffset) {
            int dimensionPixelOffset2 = this.f11696.getResources().getDimensionPixelOffset(p078.C1690.f8581);
            height = i2 + dimensionPixelOffset2;
            i3 = i2 - dimensionPixelOffset2;
        } else {
            height = view.getHeight();
            i3 = 0;
        }
        layoutParams.gravity = 49;
        int dimensionPixelOffset3 = this.f11696.getResources().getDimensionPixelOffset(z ? p078.C1690.f8571 : p078.C1690.f8573);
        android.view.View viewM9685 = m9685(view);
        if (viewM9685 == null) {
            return;
        }
        viewM9685.getWindowVisibleDisplayFrame(this.f11699);
        android.graphics.Rect rect = this.f11699;
        if (rect.left < 0 && rect.top < 0) {
            android.content.res.Resources resources = this.f11696.getResources();
            int identifier = resources.getIdentifier("status_bar_height", "dimen", "android");
            int dimensionPixelSize = identifier != 0 ? resources.getDimensionPixelSize(identifier) : 0;
            android.util.DisplayMetrics displayMetrics = resources.getDisplayMetrics();
            this.f11699.set(0, dimensionPixelSize, displayMetrics.widthPixels, displayMetrics.heightPixels);
        }
        viewM9685.getLocationOnScreen(this.f11697);
        view.getLocationOnScreen(this.f11695);
        int[] iArr = this.f11695;
        int i4 = iArr[0];
        int[] iArr2 = this.f11697;
        int i5 = i4 - iArr2[0];
        iArr[0] = i5;
        iArr[1] = iArr[1] - iArr2[1];
        layoutParams.x = (i5 + i) - (viewM9685.getWidth() / 2);
        int iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(0, 0);
        this.f11693.measure(iMakeMeasureSpec, iMakeMeasureSpec);
        int measuredHeight = this.f11693.getMeasuredHeight();
        int i6 = this.f11695[1];
        int i7 = ((i3 + i6) - dimensionPixelOffset3) - measuredHeight;
        int i8 = i6 + height + dimensionPixelOffset3;
        if (z) {
            if (i7 >= 0) {
                layoutParams.y = i7;
                return;
            } else {
                layoutParams.y = i8;
                return;
            }
        }
        if (measuredHeight + i8 <= this.f11699.height()) {
            layoutParams.y = i8;
        } else {
            layoutParams.y = i7;
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean m9688() {
        return this.f11693.getParent() != null;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m9689(android.view.View view, int i, int i2, boolean z, java.lang.CharSequence charSequence) {
        if (m9688()) {
            m9686();
        }
        this.f11694.setText(charSequence);
        m9687(view, i, i2, z, this.f11698);
        ((android.view.WindowManager) this.f11696.getSystemService("window")).addView(this.f11693, this.f11698);
    }
}
