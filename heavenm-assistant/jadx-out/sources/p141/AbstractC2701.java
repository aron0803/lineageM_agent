package p141;

/* JADX INFO: renamed from: 䆛.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC2701 extends android.view.ViewGroup {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean f11615;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f11616;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p141.AbstractC2701.C2702 f11617;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.content.Context f11618;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f11619;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public p116.C2473 f11620;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public androidx.appcompat.widget.ActionMenuView f11621;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public androidx.appcompat.widget.C0150 f11622;

    /* JADX INFO: renamed from: 䆛.Ⲩ$Ⲩ, reason: contains not printable characters */
    public class C2702 implements p116.InterfaceC2462 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f11623;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean f11625 = false;

        public C2702() {
        }

        @Override // p116.InterfaceC2462
        /* JADX INFO: renamed from: ᡋ */
        public void mo658(android.view.View view) {
            if (this.f11625) {
                return;
            }
            p141.AbstractC2701 abstractC2701 = p141.AbstractC2701.this;
            abstractC2701.f11620 = null;
            p141.AbstractC2701.super.setVisibility(this.f11623);
        }

        @Override // p116.InterfaceC2462
        /* JADX INFO: renamed from: ⰼ */
        public void mo659(android.view.View view) {
            p141.AbstractC2701.super.setVisibility(0);
            this.f11625 = false;
        }

        @Override // p116.InterfaceC2462
        /* JADX INFO: renamed from: Ⲩ */
        public void mo660(android.view.View view) {
            this.f11625 = true;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public p141.AbstractC2701.C2702 m9632(p116.C2473 c2473, int i) {
            p141.AbstractC2701.this.f11620 = c2473;
            this.f11623 = i;
            return this;
        }
    }

    public AbstractC2701(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static int m9629(int i, int i2, boolean z) {
        return z ? i - i2 : i + i2;
    }

    public int getAnimatedVisibility() {
        return this.f11620 != null ? this.f11617.f11623 : getVisibility();
    }

    public int getContentHeight() {
        return this.f11619;
    }

    @Override // android.view.View
    public void onConfigurationChanged(android.content.res.Configuration configuration) {
        super.onConfigurationChanged(configuration);
        android.content.res.TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(null, p078.C1691.f8707, p078.C1688.f8527, 0);
        setContentHeight(typedArrayObtainStyledAttributes.getLayoutDimension(p078.C1691.f8811, 0));
        typedArrayObtainStyledAttributes.recycle();
        androidx.appcompat.widget.C0150 c0150 = this.f11622;
        if (c0150 != null) {
            c0150.m620(configuration);
        }
    }

    @Override // android.view.View
    public boolean onHoverEvent(android.view.MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 9) {
            this.f11616 = false;
        }
        if (!this.f11616) {
            boolean zOnHoverEvent = super.onHoverEvent(motionEvent);
            if (actionMasked == 9 && !zOnHoverEvent) {
                this.f11616 = true;
            }
        }
        if (actionMasked == 10 || actionMasked == 3) {
            this.f11616 = false;
        }
        return true;
    }

    @Override // android.view.View
    public boolean onTouchEvent(android.view.MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.f11615 = false;
        }
        if (!this.f11615) {
            boolean zOnTouchEvent = super.onTouchEvent(motionEvent);
            if (actionMasked == 0 && !zOnTouchEvent) {
                this.f11615 = true;
            }
        }
        if (actionMasked == 1 || actionMasked == 3) {
            this.f11615 = false;
        }
        return true;
    }

    public void setContentHeight(int i) {
        this.f11619 = i;
        requestLayout();
    }

    @Override // android.view.View
    public void setVisibility(int i) {
        if (i != getVisibility()) {
            p116.C2473 c2473 = this.f11620;
            if (c2473 != null) {
                c2473.m8939();
            }
            super.setVisibility(i);
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int m9630(android.view.View view, int i, int i2, int i3) {
        view.measure(android.view.View.MeasureSpec.makeMeasureSpec(i, Integer.MIN_VALUE), i2);
        return java.lang.Math.max(0, (i - view.getMeasuredWidth()) - i3);
    }

    /* JADX INFO: renamed from: ⱍ */
    public p116.C2473 mo397(int i, long j) {
        p116.C2473 c2473 = this.f11620;
        if (c2473 != null) {
            c2473.m8939();
        }
        if (i != 0) {
            p116.C2473 c2473M8942 = p116.C2415.m8710(this).m8942(0.0f);
            c2473M8942.m8945(j);
            c2473M8942.m8941(this.f11617.m9632(c2473M8942, i));
            return c2473M8942;
        }
        if (getVisibility() != 0) {
            setAlpha(0.0f);
        }
        p116.C2473 c2473M8943 = p116.C2415.m8710(this).m8942(1.0f);
        c2473M8943.m8945(j);
        c2473M8943.m8941(this.f11617.m9632(c2473M8943, i));
        return c2473M8943;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int m9631(android.view.View view, int i, int i2, int i3, boolean z) {
        int measuredWidth = view.getMeasuredWidth();
        int measuredHeight = view.getMeasuredHeight();
        int i4 = i2 + ((i3 - measuredHeight) / 2);
        if (z) {
            view.layout(i - measuredWidth, i4, i, measuredHeight + i4);
        } else {
            view.layout(i, i4, i + measuredWidth, measuredHeight + i4);
        }
        return z ? -measuredWidth : measuredWidth;
    }

    public AbstractC2701(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.f11617 = new p141.AbstractC2701.C2702();
        android.util.TypedValue typedValue = new android.util.TypedValue();
        if (!context.getTheme().resolveAttribute(p078.C1688.f8530, typedValue, true) || typedValue.resourceId == 0) {
            this.f11618 = context;
        } else {
            this.f11618 = new android.view.ContextThemeWrapper(context, typedValue.resourceId);
        }
    }
}
