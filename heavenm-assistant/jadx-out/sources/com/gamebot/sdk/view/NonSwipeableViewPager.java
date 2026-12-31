package com.gamebot.sdk.view;

/* JADX INFO: loaded from: classes.dex */
public class NonSwipeableViewPager extends androidx.viewpager.widget.ViewPager {

    /* JADX INFO: renamed from: com.gamebot.sdk.view.NonSwipeableViewPager$Ⲩ, reason: contains not printable characters */
    public class C0535 extends android.widget.Scroller {
        public C0535(android.content.Context context) {
            super(context, new android.view.animation.DecelerateInterpolator());
        }

        @Override // android.widget.Scroller
        public void startScroll(int i, int i2, int i3, int i4, int i5) {
            super.startScroll(i, i2, i3, i4, 350);
        }
    }

    public NonSwipeableViewPager(android.content.Context context, android.util.AttributeSet attributeSet) {
        super(context, attributeSet);
        m2591();
    }

    @Override // androidx.viewpager.widget.ViewPager, android.view.ViewGroup
    public boolean onInterceptTouchEvent(android.view.MotionEvent motionEvent) {
        return false;
    }

    @Override // androidx.viewpager.widget.ViewPager, android.view.View
    public boolean onTouchEvent(android.view.MotionEvent motionEvent) {
        return false;
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public final void m2591() {
        try {
            java.lang.reflect.Field declaredField = androidx.viewpager.widget.ViewPager.class.getDeclaredField("㭈");
            declaredField.setAccessible(true);
            declaredField.set(this, new com.gamebot.sdk.view.NonSwipeableViewPager.C0535(getContext()));
        } catch (java.lang.Exception e) {
            e.printStackTrace();
        }
    }
}
