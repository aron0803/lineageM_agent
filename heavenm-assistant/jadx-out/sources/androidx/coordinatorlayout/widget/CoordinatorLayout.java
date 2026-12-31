package androidx.coordinatorlayout.widget;

/* JADX INFO: loaded from: classes.dex */
public class CoordinatorLayout extends android.view.ViewGroup implements p116.InterfaceC2398, p116.InterfaceC2402 {

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public static final p132.InterfaceC2595<android.graphics.Rect> f774;

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public static final java.util.Comparator<android.view.View> f775;

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public static final java.lang.ThreadLocal<java.util.Map<java.lang.String, java.lang.reflect.Constructor<androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165>>> f776;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public static final java.lang.String f777;

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public static final java.lang.Class<?>[] f778;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final int[] f779;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public p116.C2488 f780;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public android.graphics.drawable.Drawable f781;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public boolean f782;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public boolean f783;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public androidx.coordinatorlayout.widget.CoordinatorLayout.ViewTreeObserverOnPreDrawListenerC0168 f784;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.List<android.view.View> f785;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p088.C1770<android.view.View> f786;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public android.graphics.Paint f787;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public android.view.ViewGroup.OnHierarchyChangeListener f788;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public p116.InterfaceC2447 f789;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final int[] f790;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final p116.C2470 f791;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int[] f792;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.util.List<android.view.View> f793;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public android.view.View f794;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public boolean f795;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean f796;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public android.view.View f797;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final java.util.List<android.view.View> f798;

    /* JADX INFO: renamed from: androidx.coordinatorlayout.widget.CoordinatorLayout$ᜩ, reason: contains not printable characters */
    public static class C0163 implements java.util.Comparator<android.view.View> {
        @Override // java.util.Comparator
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public int compare(android.view.View view, android.view.View view2) {
            float fM8704 = p116.C2415.m8704(view);
            float fM8705 = p116.C2415.m8704(view2);
            if (fM8704 > fM8705) {
                return -1;
            }
            return fM8704 < fM8705 ? 1 : 0;
        }
    }

    /* JADX INFO: renamed from: androidx.coordinatorlayout.widget.CoordinatorLayout$ᡋ, reason: contains not printable characters */
    public interface InterfaceC0164 {
        androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 getBehavior();
    }

    /* JADX INFO: renamed from: androidx.coordinatorlayout.widget.CoordinatorLayout$ⰼ, reason: contains not printable characters */
    public static abstract class AbstractC0165<V extends android.view.View> {
        public AbstractC0165() {
        }

        @java.lang.Deprecated
        /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
        public boolean m709(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view, android.view.View view2, int i) {
            return false;
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public boolean mo710(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view) {
            return false;
        }

        /* JADX INFO: renamed from: խ, reason: contains not printable characters */
        public android.os.Parcelable mo711(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v) {
            return android.view.View.BaseSavedState.EMPTY_STATE;
        }

        @java.lang.Deprecated
        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public void m712(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view, int i, int i2, int[] iArr) {
        }

        @java.lang.Deprecated
        /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
        public void m713(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view, int i, int i2, int i3, int i4) {
        }

        /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
        public void mo714(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view, int i) {
            if (i == 0) {
                m732(coordinatorLayout, v, view);
            }
        }

        /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
        public void mo715(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.os.Parcelable parcelable) {
        }

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public boolean mo716(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view, float f, float f2) {
            return false;
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public void mo717(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view) {
        }

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public boolean m718(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view, float f, float f2, boolean z) {
            return false;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public boolean mo719(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.graphics.Rect rect) {
            return false;
        }

        /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
        public void m720(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view, android.view.View view2, int i, int i2) {
            if (i2 == 0) {
                m729(coordinatorLayout, v, view, view2, i);
            }
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int m721(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v) {
            return -16777216;
        }

        /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
        public boolean mo723(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.graphics.Rect rect, boolean z) {
            return false;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean m724(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v) {
            return m731(coordinatorLayout, v) > 0.0f;
        }

        @java.lang.Deprecated
        /* JADX INFO: renamed from: わ, reason: contains not printable characters */
        public void m725(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view, int i, int i2, int i3, int i4, int i5) {
            if (i5 == 0) {
                m713(coordinatorLayout, v, view, i, i2, i3, i4);
            }
        }

        /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
        public boolean mo726(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.MotionEvent motionEvent) {
            return false;
        }

        /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
        public void mo727(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view, int i, int i2, int i3, int i4, int i5, int[] iArr) {
            iArr[0] = iArr[0] + i3;
            iArr[1] = iArr[1] + i4;
            m725(coordinatorLayout, v, view, i, i2, i3, i4, i5);
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public void mo728(androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166) {
        }

        @java.lang.Deprecated
        /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
        public void m729(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view, android.view.View view2, int i) {
        }

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public boolean mo730(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.MotionEvent motionEvent) {
            return false;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public float m731(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v) {
            return 0.0f;
        }

        @java.lang.Deprecated
        /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
        public void m732(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view) {
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public boolean mo733(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, int i) {
            return false;
        }

        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public void mo734(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view, int i, int i2, int[] iArr, int i3) {
            if (i3 == 0) {
                m712(coordinatorLayout, v, view, i, i2, iArr);
            }
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public void mo735() {
        }

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public boolean mo736(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, int i, int i2, int i3, int i4) {
            return false;
        }

        /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
        public boolean mo737(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view, android.view.View view2, int i, int i2) {
            if (i2 == 0) {
                return m709(coordinatorLayout, v, view, view2, i);
            }
            return false;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public boolean mo738(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.View view) {
            return false;
        }

        public AbstractC0165(android.content.Context context, android.util.AttributeSet attributeSet) {
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public p116.C2488 m722(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, p116.C2488 c2488) {
            return c2488;
        }
    }

    /* JADX INFO: renamed from: androidx.coordinatorlayout.widget.CoordinatorLayout$Ⲩ, reason: contains not printable characters */
    public class C0167 implements p116.InterfaceC2447 {
        public C0167() {
        }

        @Override // p116.InterfaceC2447
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public p116.C2488 mo759(android.view.View view, p116.C2488 c2488) {
            return androidx.coordinatorlayout.widget.CoordinatorLayout.this.m688(c2488);
        }
    }

    /* JADX INFO: renamed from: androidx.coordinatorlayout.widget.CoordinatorLayout$㫗, reason: contains not printable characters */
    public class ViewTreeObserverOnPreDrawListenerC0168 implements android.view.ViewTreeObserver.OnPreDrawListener {
        public ViewTreeObserverOnPreDrawListenerC0168() {
        }

        @Override // android.view.ViewTreeObserver.OnPreDrawListener
        public boolean onPreDraw() {
            androidx.coordinatorlayout.widget.CoordinatorLayout.this.m677(0);
            return true;
        }
    }

    /* JADX INFO: renamed from: androidx.coordinatorlayout.widget.CoordinatorLayout$㷘, reason: contains not printable characters */
    @java.lang.annotation.Retention(java.lang.annotation.RetentionPolicy.RUNTIME)
    @java.lang.Deprecated
    public @interface InterfaceC0169 {
        java.lang.Class<? extends androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165> value();
    }

    /* JADX INFO: renamed from: androidx.coordinatorlayout.widget.CoordinatorLayout$䊌, reason: contains not printable characters */
    public class ViewGroupOnHierarchyChangeListenerC0170 implements android.view.ViewGroup.OnHierarchyChangeListener {
        public ViewGroupOnHierarchyChangeListenerC0170() {
        }

        @Override // android.view.ViewGroup.OnHierarchyChangeListener
        public void onChildViewAdded(android.view.View view, android.view.View view2) {
            android.view.ViewGroup.OnHierarchyChangeListener onHierarchyChangeListener = androidx.coordinatorlayout.widget.CoordinatorLayout.this.f788;
            if (onHierarchyChangeListener != null) {
                onHierarchyChangeListener.onChildViewAdded(view, view2);
            }
        }

        @Override // android.view.ViewGroup.OnHierarchyChangeListener
        public void onChildViewRemoved(android.view.View view, android.view.View view2) {
            androidx.coordinatorlayout.widget.CoordinatorLayout.this.m677(2);
            android.view.ViewGroup.OnHierarchyChangeListener onHierarchyChangeListener = androidx.coordinatorlayout.widget.CoordinatorLayout.this.f788;
            if (onHierarchyChangeListener != null) {
                onHierarchyChangeListener.onChildViewRemoved(view, view2);
            }
        }
    }

    static {
        java.lang.Package r0 = androidx.coordinatorlayout.widget.CoordinatorLayout.class.getPackage();
        f777 = r0 != null ? r0.getName() : null;
        f775 = new androidx.coordinatorlayout.widget.CoordinatorLayout.C0163();
        f778 = new java.lang.Class[]{android.content.Context.class, android.util.AttributeSet.class};
        f776 = new java.lang.ThreadLocal<>();
        f774 = new p132.C2593(12);
    }

    public CoordinatorLayout(android.content.Context context, android.util.AttributeSet attributeSet) {
        this(context, attributeSet, p019.C0999.f4578);
    }

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public static void m661(android.graphics.Rect rect) {
        rect.setEmpty();
        f774.mo9317(rect);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public static androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 m662(android.content.Context context, android.util.AttributeSet attributeSet, java.lang.String str) {
        if (android.text.TextUtils.isEmpty(str)) {
            return null;
        }
        if (str.startsWith(".")) {
            str = context.getPackageName() + str;
        } else if (str.indexOf(46) < 0) {
            java.lang.String str2 = f777;
            if (!android.text.TextUtils.isEmpty(str2)) {
                str = str2 + '.' + str;
            }
        }
        try {
            java.lang.ThreadLocal<java.util.Map<java.lang.String, java.lang.reflect.Constructor<androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165>>> threadLocal = f776;
            java.util.Map<java.lang.String, java.lang.reflect.Constructor<androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165>> map = threadLocal.get();
            if (map == null) {
                map = new java.util.HashMap<>();
                threadLocal.set(map);
            }
            java.lang.reflect.Constructor<androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165> constructor = map.get(str);
            if (constructor == null) {
                constructor = java.lang.Class.forName(str, false, context.getClassLoader()).getConstructor(f778);
                constructor.setAccessible(true);
                map.put(str, constructor);
            }
            return constructor.newInstance(context, attributeSet);
        } catch (java.lang.Exception e) {
            throw new java.lang.RuntimeException("Could not inflate Behavior subclass " + str, e);
        }
    }

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public static int m663(int i) {
        if ((i & 7) == 0) {
            i |= 8388611;
        }
        return (i & 112) == 0 ? i | 48 : i;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    private static int m664(int i, int i2, int i3) {
        if (i < i2) {
            return i2;
        }
        return i > i3 ? i3 : i;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static android.graphics.Rect m665() {
        android.graphics.Rect rectMo9315 = f774.mo9315();
        return rectMo9315 == null ? new android.graphics.Rect() : rectMo9315;
    }

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public static int m666(int i) {
        if (i == 0) {
            return 8388661;
        }
        return i;
    }

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public static int m667(int i) {
        if (i == 0) {
            return 17;
        }
        return i;
    }

    @Override // android.view.ViewGroup
    public boolean checkLayoutParams(android.view.ViewGroup.LayoutParams layoutParams) {
        return (layoutParams instanceof androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) && super.checkLayoutParams(layoutParams);
    }

    /* JADX WARN: Code duplicated, block: B:13:0x008f  */
    @Override // android.view.ViewGroup
    public boolean drawChild(android.graphics.Canvas canvas, android.view.View view, long j) {
        androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view.getLayoutParams();
        androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165 = c0166.f809;
        if (abstractC0165 != null) {
            float fM731 = abstractC0165.m731(this, view);
            if (fM731 > 0.0f) {
                if (this.f787 == null) {
                    this.f787 = new android.graphics.Paint();
                }
                this.f787.setColor(c0166.f809.m721(this, view));
                this.f787.setAlpha(m664(java.lang.Math.round(fM731 * 255.0f), 0, 255));
                int iSave = canvas.save();
                if (view.isOpaque()) {
                    canvas.clipRect(view.getLeft(), view.getTop(), view.getRight(), view.getBottom(), android.graphics.Region.Op.DIFFERENCE);
                }
                canvas.drawRect(getPaddingLeft(), getPaddingTop(), getWidth() - getPaddingRight(), getHeight() - getPaddingBottom(), this.f787);
                canvas.restoreToCount(iSave);
            }
        }
        return super.drawChild(canvas, view, j);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void drawableStateChanged() {
        super.drawableStateChanged();
        int[] drawableState = getDrawableState();
        android.graphics.drawable.Drawable drawable = this.f781;
        if ((drawable == null || !drawable.isStateful()) ? false : drawable.setState(drawableState)) {
            invalidate();
        }
    }

    public final java.util.List<android.view.View> getDependencySortedChildren() {
        m689();
        return java.util.Collections.unmodifiableList(this.f785);
    }

    public final p116.C2488 getLastWindowInsets() {
        return this.f780;
    }

    @Override // android.view.ViewGroup
    public int getNestedScrollAxes() {
        return this.f791.m8932();
    }

    public android.graphics.drawable.Drawable getStatusBarBackground() {
        return this.f781;
    }

    @Override // android.view.View
    public int getSuggestedMinimumHeight() {
        return java.lang.Math.max(super.getSuggestedMinimumHeight(), getPaddingTop() + getPaddingBottom());
    }

    @Override // android.view.View
    public int getSuggestedMinimumWidth() {
        return java.lang.Math.max(super.getSuggestedMinimumWidth(), getPaddingLeft() + getPaddingRight());
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        m672(false);
        if (this.f782) {
            if (this.f784 == null) {
                this.f784 = new androidx.coordinatorlayout.widget.CoordinatorLayout.ViewTreeObserverOnPreDrawListenerC0168();
            }
            getViewTreeObserver().addOnPreDrawListener(this.f784);
        }
        if (this.f780 == null && p116.C2415.m8682(this)) {
            p116.C2415.m8720(this);
        }
        this.f796 = true;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        m672(false);
        if (this.f782 && this.f784 != null) {
            getViewTreeObserver().removeOnPreDrawListener(this.f784);
        }
        android.view.View view = this.f797;
        if (view != null) {
            onStopNestedScroll(view);
        }
        this.f796 = false;
    }

    @Override // android.view.View
    public void onDraw(android.graphics.Canvas canvas) {
        super.onDraw(canvas);
        if (!this.f795 || this.f781 == null) {
            return;
        }
        p116.C2488 c2488 = this.f780;
        int iM8987 = c2488 != null ? c2488.m8987() : 0;
        if (iM8987 > 0) {
            this.f781.setBounds(0, 0, getWidth(), iM8987);
            this.f781.draw(canvas);
        }
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(android.view.MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            m672(true);
        }
        boolean zM676 = m676(motionEvent, 0);
        if (actionMasked != 1 && actionMasked != 3) {
            return zM676;
        }
        m672(true);
        return zM676;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747;
        int iM8647 = p116.C2415.m8647(this);
        int size = this.f785.size();
        for (int i5 = 0; i5 < size; i5++) {
            android.view.View view = this.f785.get(i5);
            if (view.getVisibility() != 8 && ((abstractC0165M747 = ((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view.getLayoutParams()).m747()) == null || !abstractC0165M747.mo733(this, view, iM8647))) {
                m692(view, iM8647);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:38:0x00cd  */
    /* JADX WARN: Code duplicated, block: B:41:0x00ff  */
    /* JADX WARN: Code duplicated, block: B:44:0x010b  */
    /* JADX WARN: Code duplicated, block: B:47:0x012c  */
    /* JADX WARN: Code duplicated, block: B:48:0x012f  */
    @Override // android.view.View
    public void onMeasure(int i, int i2) {
        int i3;
        int i4;
        int i5;
        int iMakeMeasureSpec;
        int iMakeMeasureSpec2;
        androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747;
        int i6;
        int i7;
        int i8;
        int i9;
        int i10;
        int i11;
        int i12;
        android.view.View view;
        int i13;
        int i14;
        boolean zMo736;
        int iMax;
        androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout = this;
        coordinatorLayout.m689();
        coordinatorLayout.m693();
        int paddingLeft = coordinatorLayout.getPaddingLeft();
        int paddingTop = coordinatorLayout.getPaddingTop();
        int paddingRight = coordinatorLayout.getPaddingRight();
        int paddingBottom = coordinatorLayout.getPaddingBottom();
        int iM8647 = p116.C2415.m8647(coordinatorLayout);
        boolean z = iM8647 == 1;
        int mode = android.view.View.MeasureSpec.getMode(i);
        int size = android.view.View.MeasureSpec.getSize(i);
        int mode2 = android.view.View.MeasureSpec.getMode(i2);
        int size2 = android.view.View.MeasureSpec.getSize(i2);
        int i15 = paddingLeft + paddingRight;
        int i16 = paddingTop + paddingBottom;
        int suggestedMinimumWidth = coordinatorLayout.getSuggestedMinimumWidth();
        int suggestedMinimumHeight = coordinatorLayout.getSuggestedMinimumHeight();
        boolean z2 = coordinatorLayout.f780 != null && p116.C2415.m8682(coordinatorLayout);
        int size3 = coordinatorLayout.f785.size();
        int i17 = 0;
        int iCombineMeasuredStates = 0;
        while (i17 < size3) {
            android.view.View view2 = coordinatorLayout.f785.get(i17);
            int i18 = suggestedMinimumWidth;
            if (view2.getVisibility() == 8) {
                i8 = size3;
                i4 = i17;
                i9 = paddingLeft;
                i6 = iM8647;
                suggestedMinimumWidth = i18;
                i13 = paddingRight;
            } else {
                androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view2.getLayoutParams();
                int i19 = c0166.f817;
                if (i19 < 0 || mode == 0) {
                    i3 = suggestedMinimumHeight;
                } else {
                    int iM685 = coordinatorLayout.m685(i19);
                    int iM8950 = p116.C2478.m8950(m666(c0166.f807), iM8647) & 7;
                    i3 = suggestedMinimumHeight;
                    if ((iM8950 != 3 || z) && !(iM8950 == 5 && z)) {
                        if ((iM8950 == 5 && !z) || (iM8950 == 3 && z)) {
                            iMax = java.lang.Math.max(0, iM685 - paddingLeft);
                        }
                        if (z2 || p116.C2415.m8682(view2)) {
                            iMakeMeasureSpec = i;
                            iMakeMeasureSpec2 = i2;
                        } else {
                            int iM8989 = coordinatorLayout.f780.m8989() + coordinatorLayout.f780.m8985();
                            int iM8987 = coordinatorLayout.f780.m8987() + coordinatorLayout.f780.m8976();
                            iMakeMeasureSpec = android.view.View.MeasureSpec.makeMeasureSpec(size - iM8989, mode);
                            iMakeMeasureSpec2 = android.view.View.MeasureSpec.makeMeasureSpec(size2 - iM8987, mode2);
                        }
                        abstractC0165M747 = c0166.m747();
                        if (abstractC0165M747 != null) {
                            i8 = size3;
                            int i20 = iMakeMeasureSpec;
                            view = view2;
                            int i21 = i3;
                            i6 = iM8647;
                            i7 = i21;
                            i9 = paddingLeft;
                            i10 = i18;
                            i13 = paddingRight;
                            i14 = iCombineMeasuredStates;
                            int i22 = iMakeMeasureSpec2;
                            zMo736 = abstractC0165M747.mo736(this, view, i20, i5, i22, 0);
                            i12 = i20;
                            i11 = i22;
                            if (zMo736) {
                                coordinatorLayout = this;
                            }
                            suggestedMinimumWidth = java.lang.Math.max(i10, i15 + view.getMeasuredWidth() + ((android.view.ViewGroup.MarginLayoutParams) c0166).leftMargin + ((android.view.ViewGroup.MarginLayoutParams) c0166).rightMargin);
                            int iMax2 = java.lang.Math.max(i7, i16 + view.getMeasuredHeight() + ((android.view.ViewGroup.MarginLayoutParams) c0166).topMargin + ((android.view.ViewGroup.MarginLayoutParams) c0166).bottomMargin);
                            iCombineMeasuredStates = android.view.View.combineMeasuredStates(i14, view.getMeasuredState());
                            suggestedMinimumHeight = iMax2;
                        } else {
                            int i23 = i3;
                            i6 = iM8647;
                            i7 = i23;
                            i8 = size3;
                            i9 = paddingLeft;
                            i10 = i18;
                            i11 = iMakeMeasureSpec2;
                            i12 = iMakeMeasureSpec;
                            view = view2;
                            i13 = paddingRight;
                            i14 = iCombineMeasuredStates;
                        }
                        android.view.View view3 = view;
                        coordinatorLayout = this;
                        coordinatorLayout.m680(view3, i12, i5, i11, 0);
                        view = view3;
                        suggestedMinimumWidth = java.lang.Math.max(i10, i15 + view.getMeasuredWidth() + ((android.view.ViewGroup.MarginLayoutParams) c0166).leftMargin + ((android.view.ViewGroup.MarginLayoutParams) c0166).rightMargin);
                        int iMax3 = java.lang.Math.max(i7, i16 + view.getMeasuredHeight() + ((android.view.ViewGroup.MarginLayoutParams) c0166).topMargin + ((android.view.ViewGroup.MarginLayoutParams) c0166).bottomMargin);
                        iCombineMeasuredStates = android.view.View.combineMeasuredStates(i14, view.getMeasuredState());
                        suggestedMinimumHeight = iMax3;
                    } else {
                        iMax = java.lang.Math.max(0, (size - paddingRight) - iM685);
                    }
                    int i24 = i17;
                    i5 = iMax;
                    i4 = i24;
                    if (z2) {
                        iMakeMeasureSpec = i;
                        iMakeMeasureSpec2 = i2;
                    } else {
                        iMakeMeasureSpec = i;
                        iMakeMeasureSpec2 = i2;
                    }
                    abstractC0165M747 = c0166.m747();
                    if (abstractC0165M747 != null) {
                        i8 = size3;
                        int i25 = iMakeMeasureSpec;
                        view = view2;
                        int i26 = i3;
                        i6 = iM8647;
                        i7 = i26;
                        i9 = paddingLeft;
                        i10 = i18;
                        i13 = paddingRight;
                        i14 = iCombineMeasuredStates;
                        int i27 = iMakeMeasureSpec2;
                        zMo736 = abstractC0165M747.mo736(this, view, i25, i5, i27, 0);
                        i12 = i25;
                        i11 = i27;
                        if (zMo736) {
                            coordinatorLayout = this;
                        }
                        suggestedMinimumWidth = java.lang.Math.max(i10, i15 + view.getMeasuredWidth() + ((android.view.ViewGroup.MarginLayoutParams) c0166).leftMargin + ((android.view.ViewGroup.MarginLayoutParams) c0166).rightMargin);
                        int iMax4 = java.lang.Math.max(i7, i16 + view.getMeasuredHeight() + ((android.view.ViewGroup.MarginLayoutParams) c0166).topMargin + ((android.view.ViewGroup.MarginLayoutParams) c0166).bottomMargin);
                        iCombineMeasuredStates = android.view.View.combineMeasuredStates(i14, view.getMeasuredState());
                        suggestedMinimumHeight = iMax4;
                    } else {
                        int i28 = i3;
                        i6 = iM8647;
                        i7 = i28;
                        i8 = size3;
                        i9 = paddingLeft;
                        i10 = i18;
                        i11 = iMakeMeasureSpec2;
                        i12 = iMakeMeasureSpec;
                        view = view2;
                        i13 = paddingRight;
                        i14 = iCombineMeasuredStates;
                    }
                    android.view.View view4 = view;
                    coordinatorLayout = this;
                    coordinatorLayout.m680(view4, i12, i5, i11, 0);
                    view = view4;
                    suggestedMinimumWidth = java.lang.Math.max(i10, i15 + view.getMeasuredWidth() + ((android.view.ViewGroup.MarginLayoutParams) c0166).leftMargin + ((android.view.ViewGroup.MarginLayoutParams) c0166).rightMargin);
                    int iMax5 = java.lang.Math.max(i7, i16 + view.getMeasuredHeight() + ((android.view.ViewGroup.MarginLayoutParams) c0166).topMargin + ((android.view.ViewGroup.MarginLayoutParams) c0166).bottomMargin);
                    iCombineMeasuredStates = android.view.View.combineMeasuredStates(i14, view.getMeasuredState());
                    suggestedMinimumHeight = iMax5;
                }
                i4 = i17;
                i5 = 0;
                if (z2) {
                    iMakeMeasureSpec = i;
                    iMakeMeasureSpec2 = i2;
                } else {
                    iMakeMeasureSpec = i;
                    iMakeMeasureSpec2 = i2;
                }
                abstractC0165M747 = c0166.m747();
                if (abstractC0165M747 != null) {
                    i8 = size3;
                    int i29 = iMakeMeasureSpec;
                    view = view2;
                    int i210 = i3;
                    i6 = iM8647;
                    i7 = i210;
                    i9 = paddingLeft;
                    i10 = i18;
                    i13 = paddingRight;
                    i14 = iCombineMeasuredStates;
                    int i211 = iMakeMeasureSpec2;
                    zMo736 = abstractC0165M747.mo736(this, view, i29, i5, i211, 0);
                    i12 = i29;
                    i11 = i211;
                    if (zMo736) {
                        coordinatorLayout = this;
                    }
                    suggestedMinimumWidth = java.lang.Math.max(i10, i15 + view.getMeasuredWidth() + ((android.view.ViewGroup.MarginLayoutParams) c0166).leftMargin + ((android.view.ViewGroup.MarginLayoutParams) c0166).rightMargin);
                    int iMax6 = java.lang.Math.max(i7, i16 + view.getMeasuredHeight() + ((android.view.ViewGroup.MarginLayoutParams) c0166).topMargin + ((android.view.ViewGroup.MarginLayoutParams) c0166).bottomMargin);
                    iCombineMeasuredStates = android.view.View.combineMeasuredStates(i14, view.getMeasuredState());
                    suggestedMinimumHeight = iMax6;
                } else {
                    int i212 = i3;
                    i6 = iM8647;
                    i7 = i212;
                    i8 = size3;
                    i9 = paddingLeft;
                    i10 = i18;
                    i11 = iMakeMeasureSpec2;
                    i12 = iMakeMeasureSpec;
                    view = view2;
                    i13 = paddingRight;
                    i14 = iCombineMeasuredStates;
                }
                android.view.View view5 = view;
                coordinatorLayout = this;
                coordinatorLayout.m680(view5, i12, i5, i11, 0);
                view = view5;
                suggestedMinimumWidth = java.lang.Math.max(i10, i15 + view.getMeasuredWidth() + ((android.view.ViewGroup.MarginLayoutParams) c0166).leftMargin + ((android.view.ViewGroup.MarginLayoutParams) c0166).rightMargin);
                int iMax7 = java.lang.Math.max(i7, i16 + view.getMeasuredHeight() + ((android.view.ViewGroup.MarginLayoutParams) c0166).topMargin + ((android.view.ViewGroup.MarginLayoutParams) c0166).bottomMargin);
                iCombineMeasuredStates = android.view.View.combineMeasuredStates(i14, view.getMeasuredState());
                suggestedMinimumHeight = iMax7;
            }
            i17 = i4 + 1;
            paddingLeft = i9;
            paddingRight = i13;
            iM8647 = i6;
            size3 = i8;
        }
        int i30 = iCombineMeasuredStates;
        coordinatorLayout.setMeasuredDimension(android.view.View.resolveSizeAndState(suggestedMinimumWidth, i, (-16777216) & i30), android.view.View.resolveSizeAndState(suggestedMinimumHeight, i2, i30 << 16));
    }

    /* JADX WARN: Code duplicated, block: B:6:0x0015  */
    @Override // android.view.ViewGroup, android.view.ViewParent
    public boolean onNestedFling(android.view.View view, float f, float f2, boolean z) {
        androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747;
        android.view.View view2;
        float f3;
        float f4;
        boolean z2;
        int childCount = getChildCount();
        int i = 0;
        boolean zM718 = false;
        while (i < childCount) {
            android.view.View childAt = getChildAt(i);
            if (childAt.getVisibility() == 8) {
                view2 = view;
                f3 = f;
                f4 = f2;
                z2 = z;
            } else {
                androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) childAt.getLayoutParams();
                if (c0166.m756(0) && (abstractC0165M747 = c0166.m747()) != null) {
                    view2 = view;
                    f3 = f;
                    f4 = f2;
                    z2 = z;
                    zM718 |= abstractC0165M747.m718(this, childAt, view2, f3, f4, z2);
                } else {
                    view2 = view;
                    f3 = f;
                    f4 = f2;
                    z2 = z;
                }
            }
            i++;
            view = view2;
            f = f3;
            f2 = f4;
            z = z2;
        }
        if (zM718) {
            m677(1);
        }
        return zM718;
    }

    /* JADX WARN: Code duplicated, block: B:6:0x0015  */
    @Override // android.view.ViewGroup, android.view.ViewParent
    public boolean onNestedPreFling(android.view.View view, float f, float f2) {
        androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747;
        android.view.View view2;
        float f3;
        float f4;
        int childCount = getChildCount();
        int i = 0;
        boolean zMo716 = false;
        while (i < childCount) {
            android.view.View childAt = getChildAt(i);
            if (childAt.getVisibility() == 8) {
                view2 = view;
                f3 = f;
                f4 = f2;
            } else {
                androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) childAt.getLayoutParams();
                if (c0166.m756(0) && (abstractC0165M747 = c0166.m747()) != null) {
                    view2 = view;
                    f3 = f;
                    f4 = f2;
                    zMo716 |= abstractC0165M747.mo716(this, childAt, view2, f3, f4);
                } else {
                    view2 = view;
                    f3 = f;
                    f4 = f2;
                }
            }
            i++;
            view = view2;
            f = f3;
            f2 = f4;
        }
        return zMo716;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void onNestedPreScroll(android.view.View view, int i, int i2, int[] iArr) {
        mo426(view, i, i2, iArr, 0);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void onNestedScroll(android.view.View view, int i, int i2, int i3, int i4) {
        mo410(view, i, i2, i3, i4, 0);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void onNestedScrollAccepted(android.view.View view, android.view.View view2, int i) {
        mo403(view, view2, i, 0);
    }

    @Override // android.view.View
    public void onRestoreInstanceState(android.os.Parcelable parcelable) {
        android.os.Parcelable parcelable2;
        if (!(parcelable instanceof androidx.coordinatorlayout.widget.CoordinatorLayout.C0161)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        androidx.coordinatorlayout.widget.CoordinatorLayout.C0161 c0161 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0161) parcelable;
        super.onRestoreInstanceState(c0161.m5067());
        android.util.SparseArray<android.os.Parcelable> sparseArray = c0161.f799;
        int childCount = getChildCount();
        for (int i = 0; i < childCount; i++) {
            android.view.View childAt = getChildAt(i);
            int id = childAt.getId();
            androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747 = m669(childAt).m747();
            if (id != -1 && abstractC0165M747 != null && (parcelable2 = sparseArray.get(id)) != null) {
                abstractC0165M747.mo715(this, childAt, parcelable2);
            }
        }
    }

    @Override // android.view.View
    public android.os.Parcelable onSaveInstanceState() {
        android.os.Parcelable parcelableMo711;
        androidx.coordinatorlayout.widget.CoordinatorLayout.C0161 c0161 = new androidx.coordinatorlayout.widget.CoordinatorLayout.C0161(super.onSaveInstanceState());
        android.util.SparseArray<android.os.Parcelable> sparseArray = new android.util.SparseArray<>();
        int childCount = getChildCount();
        for (int i = 0; i < childCount; i++) {
            android.view.View childAt = getChildAt(i);
            int id = childAt.getId();
            androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747 = ((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) childAt.getLayoutParams()).m747();
            if (id != -1 && abstractC0165M747 != null && (parcelableMo711 = abstractC0165M747.mo711(this, childAt)) != null) {
                sparseArray.append(id, parcelableMo711);
            }
        }
        c0161.f799 = sparseArray;
        return c0161;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public boolean onStartNestedScroll(android.view.View view, android.view.View view2, int i) {
        return mo408(view, view2, i, 0);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void onStopNestedScroll(android.view.View view) {
        mo409(view, 0);
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0031  */
    /* JADX WARN: Code duplicated, block: B:15:0x0037 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:16:0x0039  */
    /* JADX WARN: Code duplicated, block: B:18:0x004c  */
    /* JADX WARN: Code duplicated, block: B:7:0x0015 A[PHI: r3
  0x0015: PHI (r3v4 boolean) = (r3v2 boolean), (r3v5 boolean) binds: [B:10:0x0024, B:5:0x0012] A[DONT_GENERATE, DONT_INLINE]] */
    @Override // android.view.View
    public boolean onTouchEvent(android.view.MotionEvent motionEvent) {
        boolean zM676;
        boolean zMo726;
        android.view.MotionEvent motionEventObtain;
        int actionMasked = motionEvent.getActionMasked();
        if (this.f794 == null) {
            zM676 = m676(motionEvent, 1);
            if (!zM676) {
                zMo726 = false;
            }
            motionEventObtain = null;
            if (this.f794 == null) {
                zMo726 |= super.onTouchEvent(motionEvent);
            } else if (zM676) {
                long jUptimeMillis = android.os.SystemClock.uptimeMillis();
                motionEventObtain = android.view.MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 3, 0.0f, 0.0f, 0);
                super.onTouchEvent(motionEventObtain);
            }
            if (motionEventObtain != null) {
                motionEventObtain.recycle();
            }
            if (actionMasked == 1 && actionMasked != 3) {
                return zMo726;
            }
            m672(false);
            return zMo726;
        }
        zM676 = false;
        androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747 = ((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) this.f794.getLayoutParams()).m747();
        if (abstractC0165M747 != null) {
            zMo726 = abstractC0165M747.mo726(this, this.f794, motionEvent);
        } else {
            zMo726 = false;
        }
        motionEventObtain = null;
        if (this.f794 == null) {
            zMo726 |= super.onTouchEvent(motionEvent);
        } else if (zM676) {
            long jUptimeMillis2 = android.os.SystemClock.uptimeMillis();
            motionEventObtain = android.view.MotionEvent.obtain(jUptimeMillis2, jUptimeMillis2, 3, 0.0f, 0.0f, 0);
            super.onTouchEvent(motionEventObtain);
        }
        if (motionEventObtain != null) {
            motionEventObtain.recycle();
        }
        if (actionMasked == 1) {
        }
        m672(false);
        return zMo726;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public boolean requestChildRectangleOnScreen(android.view.View view, android.graphics.Rect rect, boolean z) {
        androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747 = ((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view.getLayoutParams()).m747();
        if (abstractC0165M747 == null || !abstractC0165M747.mo723(this, view, rect, z)) {
            return super.requestChildRectangleOnScreen(view, rect, z);
        }
        return true;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void requestDisallowInterceptTouchEvent(boolean z) {
        super.requestDisallowInterceptTouchEvent(z);
        if (!z || this.f783) {
            return;
        }
        m672(false);
        this.f783 = true;
    }

    @Override // android.view.View
    public void setFitsSystemWindows(boolean z) {
        super.setFitsSystemWindows(z);
        m682();
    }

    @Override // android.view.ViewGroup
    public void setOnHierarchyChangeListener(android.view.ViewGroup.OnHierarchyChangeListener onHierarchyChangeListener) {
        this.f788 = onHierarchyChangeListener;
    }

    public void setStatusBarBackground(android.graphics.drawable.Drawable drawable) {
        android.graphics.drawable.Drawable drawable2 = this.f781;
        if (drawable2 != drawable) {
            if (drawable2 != null) {
                drawable2.setCallback(null);
            }
            android.graphics.drawable.Drawable drawableMutate = drawable != null ? drawable.mutate() : null;
            this.f781 = drawableMutate;
            if (drawableMutate != null) {
                if (drawableMutate.isStateful()) {
                    this.f781.setState(getDrawableState());
                }
                p003.C0826.m4348(this.f781, p116.C2415.m8647(this));
                this.f781.setVisible(getVisibility() == 0, false);
                this.f781.setCallback(this);
            }
            p116.C2415.m8681(this);
        }
    }

    public void setStatusBarBackgroundColor(int i) {
        setStatusBarBackground(new android.graphics.drawable.ColorDrawable(i));
    }

    public void setStatusBarBackgroundResource(int i) {
        setStatusBarBackground(i != 0 ? p066.C1488.m6511(getContext(), i) : null);
    }

    @Override // android.view.View
    public void setVisibility(int i) {
        super.setVisibility(i);
        boolean z = i == 0;
        android.graphics.drawable.Drawable drawable = this.f781;
        if (drawable == null || drawable.isVisible() == z) {
            return;
        }
        this.f781.setVisible(z, false);
    }

    @Override // android.view.View
    public boolean verifyDrawable(android.graphics.drawable.Drawable drawable) {
        return super.verifyDrawable(drawable) || drawable == this.f781;
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public final void m668(java.util.List<android.view.View> list) {
        list.clear();
        boolean zIsChildrenDrawingOrderEnabled = isChildrenDrawingOrderEnabled();
        int childCount = getChildCount();
        for (int i = childCount - 1; i >= 0; i--) {
            list.add(getChildAt(zIsChildrenDrawingOrderEnabled ? getChildDrawingOrder(childCount, i) : i));
        }
        java.util.Comparator<android.view.View> comparator = f775;
        if (comparator != null) {
            java.util.Collections.sort(list, comparator);
        }
    }

    @Override // p116.InterfaceC2398
    /* JADX INFO: renamed from: Խ */
    public void mo403(android.view.View view, android.view.View view2, int i, int i2) {
        androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747;
        android.view.View view3;
        android.view.View view4;
        int i3;
        int i4;
        this.f791.m8931(view, view2, i, i2);
        this.f797 = view2;
        int childCount = getChildCount();
        int i5 = 0;
        while (i5 < childCount) {
            android.view.View childAt = getChildAt(i5);
            androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) childAt.getLayoutParams();
            if (c0166.m756(i2) && (abstractC0165M747 = c0166.m747()) != null) {
                view3 = view;
                view4 = view2;
                i3 = i;
                i4 = i2;
                abstractC0165M747.m720(this, childAt, view3, view4, i3, i4);
            } else {
                view3 = view;
                view4 = view2;
                i3 = i;
                i4 = i2;
            }
            i5++;
            view = view3;
            view2 = view4;
            i = i3;
            i2 = i4;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 m669(android.view.View view) {
        androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view.getLayoutParams();
        if (!c0166.f806) {
            if (view instanceof androidx.coordinatorlayout.widget.CoordinatorLayout.InterfaceC0164) {
                c0166.m742(((androidx.coordinatorlayout.widget.CoordinatorLayout.InterfaceC0164) view).getBehavior());
                c0166.f806 = true;
                return c0166;
            }
            androidx.coordinatorlayout.widget.CoordinatorLayout.InterfaceC0169 interfaceC0169 = null;
            for (java.lang.Class<?> superclass = view.getClass(); superclass != null; superclass = superclass.getSuperclass()) {
                interfaceC0169 = (androidx.coordinatorlayout.widget.CoordinatorLayout.InterfaceC0169) superclass.getAnnotation(androidx.coordinatorlayout.widget.CoordinatorLayout.InterfaceC0169.class);
                if (interfaceC0169 != null) {
                    break;
                }
            }
            if (interfaceC0169 != null) {
                try {
                    c0166.m742(interfaceC0169.value().getDeclaredConstructor(null).newInstance(null));
                } catch (java.lang.Exception unused) {
                    interfaceC0169.value().getName();
                }
            }
            c0166.f806 = true;
        }
        return c0166;
    }

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public final void m670(android.view.View view, int i) {
        androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view.getLayoutParams();
        int i2 = c0166.f804;
        if (i2 != i) {
            p116.C2415.m8711(view, i - i2);
            c0166.f804 = i;
        }
    }

    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 generateLayoutParams(android.view.ViewGroup.LayoutParams layoutParams) {
        if (layoutParams instanceof androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) {
            return new androidx.coordinatorlayout.widget.CoordinatorLayout.C0166((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) layoutParams);
        }
        return layoutParams instanceof android.view.ViewGroup.MarginLayoutParams ? new androidx.coordinatorlayout.widget.CoordinatorLayout.C0166((android.view.ViewGroup.MarginLayoutParams) layoutParams) : new androidx.coordinatorlayout.widget.CoordinatorLayout.C0166(layoutParams);
    }

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public final void m672(boolean z) {
        int childCount = getChildCount();
        for (int i = 0; i < childCount; i++) {
            android.view.View childAt = getChildAt(i);
            androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747 = ((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) childAt.getLayoutParams()).m747();
            if (abstractC0165M747 != null) {
                long jUptimeMillis = android.os.SystemClock.uptimeMillis();
                android.view.MotionEvent motionEventObtain = android.view.MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 3, 0.0f, 0.0f, 0);
                if (z) {
                    abstractC0165M747.mo730(this, childAt, motionEventObtain);
                } else {
                    abstractC0165M747.mo726(this, childAt, motionEventObtain);
                }
                motionEventObtain.recycle();
            }
        }
        for (int i2 = 0; i2 < childCount; i2++) {
            ((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) getChildAt(i2).getLayoutParams()).m757();
        }
        this.f794 = null;
        this.f783 = false;
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public java.util.List<android.view.View> m673(android.view.View view) {
        java.util.List<android.view.View> listM7147 = this.f786.m7147(view);
        this.f798.clear();
        if (listM7147 != null) {
            this.f798.addAll(listM7147);
        }
        return this.f798;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final void m674(android.view.View view, int i) {
        androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view.getLayoutParams();
        android.graphics.Rect rectM665 = m665();
        rectM665.set(getPaddingLeft() + ((android.view.ViewGroup.MarginLayoutParams) c0166).leftMargin, getPaddingTop() + ((android.view.ViewGroup.MarginLayoutParams) c0166).topMargin, (getWidth() - getPaddingRight()) - ((android.view.ViewGroup.MarginLayoutParams) c0166).rightMargin, (getHeight() - getPaddingBottom()) - ((android.view.ViewGroup.MarginLayoutParams) c0166).bottomMargin);
        if (this.f780 != null && p116.C2415.m8682(this) && !p116.C2415.m8682(view)) {
            rectM665.left += this.f780.m8989();
            rectM665.top += this.f780.m8987();
            rectM665.right -= this.f780.m8985();
            rectM665.bottom -= this.f780.m8976();
        }
        android.graphics.Rect rectM666 = m665();
        p116.C2478.m8951(m663(c0166.f807), view.getMeasuredWidth(), view.getMeasuredHeight(), rectM665, rectM666, i);
        view.layout(rectM666.left, rectM666.top, rectM666.right, rectM666.bottom);
        m661(rectM665);
        m661(rectM666);
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public void m675(android.view.View view, android.graphics.Rect rect) {
        rect.set(((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view.getLayoutParams()).m739());
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public final boolean m676(android.view.MotionEvent motionEvent, int i) {
        int actionMasked = motionEvent.getActionMasked();
        java.util.List<android.view.View> list = this.f793;
        m668(list);
        int size = list.size();
        android.view.MotionEvent motionEventObtain = null;
        boolean zMo730 = false;
        boolean z = false;
        for (int i2 = 0; i2 < size; i2++) {
            android.view.View view = list.get(i2);
            androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view.getLayoutParams();
            androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747 = c0166.m747();
            if (!(zMo730 || z) || actionMasked == 0) {
                if (!zMo730 && abstractC0165M747 != null) {
                    if (i == 0) {
                        zMo730 = abstractC0165M747.mo730(this, view, motionEvent);
                    } else if (i == 1) {
                        zMo730 = abstractC0165M747.mo726(this, view, motionEvent);
                    }
                    if (zMo730) {
                        this.f794 = view;
                    }
                }
                boolean zM746 = c0166.m746();
                boolean zM743 = c0166.m743(this, view);
                z = zM743 && !zM746;
                if (zM743 && !z) {
                    break;
                }
            } else if (abstractC0165M747 != null) {
                if (motionEventObtain == null) {
                    long jUptimeMillis = android.os.SystemClock.uptimeMillis();
                    motionEventObtain = android.view.MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 3, 0.0f, 0.0f, 0);
                }
                if (i == 0) {
                    abstractC0165M747.mo730(this, view, motionEventObtain);
                } else if (i == 1) {
                    abstractC0165M747.mo726(this, view, motionEventObtain);
                }
            }
        }
        list.clear();
        return zMo730;
    }

    @Override // p116.InterfaceC2398
    /* JADX INFO: renamed from: ᔫ */
    public boolean mo408(android.view.View view, android.view.View view2, int i, int i2) {
        int childCount = getChildCount();
        boolean z = false;
        for (int i3 = 0; i3 < childCount; i3++) {
            android.view.View childAt = getChildAt(i3);
            if (childAt.getVisibility() != 8) {
                androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) childAt.getLayoutParams();
                androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747 = c0166.m747();
                if (abstractC0165M747 != null) {
                    boolean zMo737 = abstractC0165M747.mo737(this, childAt, view, view2, i, i2);
                    z |= zMo737;
                    c0166.m741(i2, zMo737);
                } else {
                    c0166.m741(i2, false);
                }
            }
        }
        return z;
    }

    /* JADX WARN: Code duplicated, block: B:46:0x00ca  */
    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public final void m677(int i) {
        int i2;
        androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747;
        boolean zMo710;
        int iM8647 = p116.C2415.m8647(this);
        int size = this.f785.size();
        android.graphics.Rect rectM665 = m665();
        android.graphics.Rect rectM666 = m665();
        android.graphics.Rect rectM667 = m665();
        for (int i3 = 0; i3 < size; i3++) {
            android.view.View view = this.f785.get(i3);
            androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view.getLayoutParams();
            if (i != 0 || view.getVisibility() != 8) {
                for (int i4 = 0; i4 < i3; i4++) {
                    if (c0166.f813 == this.f785.get(i4)) {
                        m690(view, iM8647);
                    }
                }
                m701(view, true, rectM666);
                if (c0166.f810 != 0 && !rectM666.isEmpty()) {
                    int iM8950 = p116.C2478.m8950(c0166.f810, iM8647);
                    int i5 = iM8950 & 112;
                    if (i5 == 48) {
                        rectM665.top = java.lang.Math.max(rectM665.top, rectM666.bottom);
                    } else if (i5 == 80) {
                        rectM665.bottom = java.lang.Math.max(rectM665.bottom, getHeight() - rectM666.top);
                    }
                    int i6 = iM8950 & 7;
                    if (i6 == 3) {
                        rectM665.left = java.lang.Math.max(rectM665.left, rectM666.right);
                    } else if (i6 == 5) {
                        rectM665.right = java.lang.Math.max(rectM665.right, getWidth() - rectM666.left);
                    }
                }
                if (c0166.f800 != 0 && view.getVisibility() == 0) {
                    m696(view, rectM665, iM8647);
                }
                if (i != 2) {
                    m675(view, rectM667);
                    if (!rectM667.equals(rectM666)) {
                        m683(view, rectM666);
                        for (i2 = i3 + 1; i2 < size; i2++) {
                            android.view.View view2 = this.f785.get(i2);
                            androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0167 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view2.getLayoutParams();
                            abstractC0165M747 = c0167.m747();
                            if (abstractC0165M747 == null && abstractC0165M747.mo738(this, view2, view)) {
                                if (i == 0 && c0167.m751()) {
                                    c0167.m752();
                                } else {
                                    if (i != 2) {
                                        zMo710 = abstractC0165M747.mo710(this, view2, view);
                                    } else {
                                        abstractC0165M747.mo717(this, view2, view);
                                        zMo710 = true;
                                    }
                                    if (i == 1) {
                                        c0167.m740(zMo710);
                                    }
                                }
                            }
                        }
                    }
                } else {
                    while (i2 < size) {
                        android.view.View view3 = this.f785.get(i2);
                        androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0168 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view3.getLayoutParams();
                        abstractC0165M747 = c0168.m747();
                        if (abstractC0165M747 == null) {
                        }
                    }
                }
            }
        }
        m661(rectM665);
        m661(rectM666);
        m661(rectM667);
    }

    @Override // p116.InterfaceC2398
    /* JADX INFO: renamed from: ᜩ */
    public void mo409(android.view.View view, int i) {
        this.f791.m8933(view, i);
        int childCount = getChildCount();
        for (int i2 = 0; i2 < childCount; i2++) {
            android.view.View childAt = getChildAt(i2);
            androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) childAt.getLayoutParams();
            if (c0166.m756(i)) {
                androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747 = c0166.m747();
                if (abstractC0165M747 != null) {
                    abstractC0165M747.mo714(this, childAt, view, i);
                }
                c0166.m754(i);
                c0166.m752();
            }
        }
        this.f797 = null;
    }

    @Override // p116.InterfaceC2398
    /* JADX INFO: renamed from: ᠰ */
    public void mo410(android.view.View view, int i, int i2, int i3, int i4, int i5) {
        mo427(view, i, i2, i3, i4, 0, this.f779);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m678() {
        if (this.f796) {
            if (this.f784 == null) {
                this.f784 = new androidx.coordinatorlayout.widget.CoordinatorLayout.ViewTreeObserverOnPreDrawListenerC0168();
            }
            getViewTreeObserver().addOnPreDrawListener(this.f784);
        }
        this.f782 = true;
    }

    /* JADX INFO: renamed from: ᤖ, reason: contains not printable characters */
    public final void m679(android.view.View view, int i) {
        androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view.getLayoutParams();
        int i2 = c0166.f815;
        if (i2 != i) {
            p116.C2415.m8649(view, i - i2);
            c0166.f815 = i;
        }
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public void m680(android.view.View view, int i, int i2, int i3, int i4) {
        measureChildWithMargins(view, i, i2, i3, i4);
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public final void m681(android.view.View view, int i, android.graphics.Rect rect, android.graphics.Rect rect2, androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166, int i2, int i3) {
        int iWidth;
        int iHeight;
        int iM8950 = p116.C2478.m8950(m667(c0166.f807), i);
        int iM8951 = p116.C2478.m8950(m663(c0166.f812), i);
        int i4 = iM8950 & 7;
        int i5 = iM8950 & 112;
        int i6 = iM8951 & 7;
        int i7 = iM8951 & 112;
        if (i6 != 1) {
            iWidth = i6 != 5 ? rect.left : rect.right;
        } else {
            iWidth = rect.left + (rect.width() / 2);
        }
        if (i7 != 16) {
            iHeight = i7 != 80 ? rect.top : rect.bottom;
        } else {
            iHeight = rect.top + (rect.height() / 2);
        }
        if (i4 == 1) {
            iWidth -= i2 / 2;
        } else if (i4 != 5) {
            iWidth -= i2;
        }
        if (i5 == 16) {
            iHeight -= i3 / 2;
        } else if (i5 != 80) {
            iHeight -= i3;
        }
        rect2.set(iWidth, iHeight, i2 + iWidth, i3 + iHeight);
    }

    /* JADX INFO: renamed from: Ὗ, reason: contains not printable characters */
    public final void m682() {
        if (!p116.C2415.m8682(this)) {
            p116.C2415.m8677(this, null);
            return;
        }
        if (this.f789 == null) {
            this.f789 = new androidx.coordinatorlayout.widget.CoordinatorLayout.C0167();
        }
        p116.C2415.m8677(this, this.f789);
        setSystemUiVisibility(1280);
    }

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public void m683(android.view.View view, android.graphics.Rect rect) {
        ((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view.getLayoutParams()).m755(rect);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m684(android.view.View view) {
        java.util.List listM7153 = this.f786.m7153(view);
        if (listM7153 == null || listM7153.isEmpty()) {
            return;
        }
        for (int i = 0; i < listM7153.size(); i++) {
            android.view.View view2 = (android.view.View) listM7153.get(i);
            androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747 = ((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view2.getLayoutParams()).m747();
            if (abstractC0165M747 != null) {
                abstractC0165M747.mo710(this, view2, view);
            }
        }
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public final int m685(int i) {
        int[] iArr = this.f792;
        if (iArr == null) {
            toString();
            return 0;
        }
        if (i >= 0 && i < iArr.length) {
            return iArr[i];
        }
        toString();
        return 0;
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public java.util.List<android.view.View> m686(android.view.View view) {
        java.util.List listM7153 = this.f786.m7153(view);
        this.f798.clear();
        if (listM7153 != null) {
            this.f798.addAll(listM7153);
        }
        return this.f798;
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final void m687(android.view.View view, android.view.View view2, int i) {
        android.graphics.Rect rectM665 = m665();
        android.graphics.Rect rectM666 = m665();
        try {
            m691(view2, rectM665);
            m694(view, i, rectM665, rectM666);
            view.layout(rectM666.left, rectM666.top, rectM666.right, rectM666.bottom);
        } finally {
            m661(rectM665);
            m661(rectM666);
        }
    }

    /* JADX INFO: renamed from: 㖝, reason: contains not printable characters */
    public final p116.C2488 m688(p116.C2488 c2488) {
        if (p132.C2590.m9314(this.f780, c2488)) {
            return c2488;
        }
        this.f780 = c2488;
        boolean z = false;
        boolean z2 = c2488 != null && c2488.m8987() > 0;
        this.f795 = z2;
        if (!z2 && getBackground() == null) {
            z = true;
        }
        setWillNotDraw(z);
        p116.C2488 c2488M704 = m704(c2488);
        requestLayout();
        return c2488M704;
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public final void m689() {
        this.f785.clear();
        this.f786.m7150();
        int childCount = getChildCount();
        for (int i = 0; i < childCount; i++) {
            android.view.View childAt = getChildAt(i);
            androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166M669 = m669(childAt);
            c0166M669.m753(this, childAt);
            this.f786.m7149(childAt);
            for (int i2 = 0; i2 < childCount; i2++) {
                if (i2 != i) {
                    android.view.View childAt2 = getChildAt(i2);
                    if (c0166M669.m745(this, childAt, childAt2)) {
                        if (!this.f786.m7155(childAt2)) {
                            this.f786.m7149(childAt2);
                        }
                        this.f786.m7152(childAt2, childAt);
                    }
                }
            }
        }
        this.f785.addAll(this.f786.m7148());
        java.util.Collections.reverse(this.f785);
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public void m690(android.view.View view, int i) {
        androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747;
        androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view.getLayoutParams();
        if (c0166.f811 != null) {
            android.graphics.Rect rectM665 = m665();
            android.graphics.Rect rectM666 = m665();
            android.graphics.Rect rectM667 = m665();
            m691(c0166.f811, rectM665);
            m701(view, false, rectM666);
            int measuredWidth = view.getMeasuredWidth();
            int measuredHeight = view.getMeasuredHeight();
            m681(view, i, rectM665, rectM667, c0166, measuredWidth, measuredHeight);
            boolean z = (rectM667.left == rectM666.left && rectM667.top == rectM666.top) ? false : true;
            m697(c0166, rectM667, measuredWidth, measuredHeight);
            int i2 = rectM667.left - rectM666.left;
            int i3 = rectM667.top - rectM666.top;
            if (i2 != 0) {
                p116.C2415.m8711(view, i2);
            }
            if (i3 != 0) {
                p116.C2415.m8649(view, i3);
            }
            if (z && (abstractC0165M747 = c0166.m747()) != null) {
                abstractC0165M747.mo710(this, view, c0166.f811);
            }
            m661(rectM665);
            m661(rectM666);
            m661(rectM667);
        }
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public void m691(android.view.View view, android.graphics.Rect rect) {
        p088.C1771.m7160(this, view, rect);
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public void m692(android.view.View view, int i) {
        androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view.getLayoutParams();
        if (c0166.m748()) {
            throw new java.lang.IllegalStateException("An anchor may not be changed after CoordinatorLayout measurement begins before layout is complete.");
        }
        android.view.View view2 = c0166.f811;
        if (view2 != null) {
            m687(view, view2, i);
            return;
        }
        int i2 = c0166.f817;
        if (i2 >= 0) {
            m700(view, i2, i);
        } else {
            m674(view, i);
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m693() {
        int childCount = getChildCount();
        boolean z = false;
        for (int i = 0; i < childCount; i++) {
            if (m703(getChildAt(i))) {
                z = true;
                break;
            }
        }
        if (z != this.f782) {
            if (z) {
                m678();
            } else {
                m702();
            }
        }
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public void m694(android.view.View view, int i, android.graphics.Rect rect, android.graphics.Rect rect2) {
        androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view.getLayoutParams();
        int measuredWidth = view.getMeasuredWidth();
        int measuredHeight = view.getMeasuredHeight();
        m681(view, i, rect, rect2, c0166, measuredWidth, measuredHeight);
        m697(c0166, rect2, measuredWidth, measuredHeight);
    }

    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 generateDefaultLayoutParams() {
        return new androidx.coordinatorlayout.widget.CoordinatorLayout.C0166(-2, -2);
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public final void m696(android.view.View view, android.graphics.Rect rect, int i) {
        boolean z;
        boolean z2;
        int width;
        int i2;
        int i3;
        int i4;
        int height;
        int i5;
        int i6;
        int i7;
        if (p116.C2415.m8656(view) && view.getWidth() > 0 && view.getHeight() > 0) {
            androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view.getLayoutParams();
            androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747 = c0166.m747();
            android.graphics.Rect rectM665 = m665();
            android.graphics.Rect rectM666 = m665();
            rectM666.set(view.getLeft(), view.getTop(), view.getRight(), view.getBottom());
            if (abstractC0165M747 == null || !abstractC0165M747.mo719(this, view, rectM665)) {
                rectM665.set(rectM666);
            } else if (!rectM666.contains(rectM665)) {
                throw new java.lang.IllegalArgumentException("Rect should be within the child's bounds. Rect:" + rectM665.toShortString() + " | Bounds:" + rectM666.toShortString());
            }
            m661(rectM666);
            if (rectM665.isEmpty()) {
                m661(rectM665);
                return;
            }
            int iM8950 = p116.C2478.m8950(c0166.f800, i);
            boolean z3 = true;
            if ((iM8950 & 48) != 48 || (i6 = (rectM665.top - ((android.view.ViewGroup.MarginLayoutParams) c0166).topMargin) - c0166.f815) >= (i7 = rect.top)) {
                z = false;
            } else {
                m679(view, i7 - i6);
                z = true;
            }
            if ((iM8950 & 80) == 80 && (height = ((getHeight() - rectM665.bottom) - ((android.view.ViewGroup.MarginLayoutParams) c0166).bottomMargin) + c0166.f815) < (i5 = rect.bottom)) {
                m679(view, height - i5);
                z = true;
            }
            if (!z) {
                m679(view, 0);
            }
            if ((iM8950 & 3) != 3 || (i3 = (rectM665.left - ((android.view.ViewGroup.MarginLayoutParams) c0166).leftMargin) - c0166.f804) >= (i4 = rect.left)) {
                z2 = false;
            } else {
                m670(view, i4 - i3);
                z2 = true;
            }
            if ((iM8950 & 5) != 5 || (width = ((getWidth() - rectM665.right) - ((android.view.ViewGroup.MarginLayoutParams) c0166).rightMargin) + c0166.f804) >= (i2 = rect.right)) {
                z3 = z2;
            } else {
                m670(view, width - i2);
            }
            if (!z3) {
                m670(view, 0);
            }
            m661(rectM665);
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final void m697(androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166, android.graphics.Rect rect, int i, int i2) {
        int width = getWidth();
        int height = getHeight();
        int iMax = java.lang.Math.max(getPaddingLeft() + ((android.view.ViewGroup.MarginLayoutParams) c0166).leftMargin, java.lang.Math.min(rect.left, ((width - getPaddingRight()) - i) - ((android.view.ViewGroup.MarginLayoutParams) c0166).rightMargin));
        int iMax2 = java.lang.Math.max(getPaddingTop() + ((android.view.ViewGroup.MarginLayoutParams) c0166).topMargin, java.lang.Math.min(rect.top, ((height - getPaddingBottom()) - i2) - ((android.view.ViewGroup.MarginLayoutParams) c0166).bottomMargin));
        rect.set(iMax, iMax2, i + iMax, i2 + iMax2);
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public boolean m698(android.view.View view, int i, int i2) {
        android.graphics.Rect rectM665 = m665();
        m691(view, rectM665);
        try {
            return rectM665.contains(i, i2);
        } finally {
            m661(rectM665);
        }
    }

    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters and merged with bridge method [inline-methods] */
    public androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 generateLayoutParams(android.util.AttributeSet attributeSet) {
        return new androidx.coordinatorlayout.widget.CoordinatorLayout.C0166(getContext(), attributeSet);
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public final void m700(android.view.View view, int i, int i2) {
        int i3;
        androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view.getLayoutParams();
        int iM8950 = p116.C2478.m8950(m666(c0166.f807), i2);
        int i4 = iM8950 & 7;
        int i5 = iM8950 & 112;
        int width = getWidth();
        int height = getHeight();
        int measuredWidth = view.getMeasuredWidth();
        int measuredHeight = view.getMeasuredHeight();
        if (i2 == 1) {
            i = width - i;
        }
        int iM685 = m685(i) - measuredWidth;
        if (i4 == 1) {
            iM685 += measuredWidth / 2;
        } else if (i4 == 5) {
            iM685 += measuredWidth;
        }
        if (i5 != 16) {
            i3 = i5 != 80 ? 0 : measuredHeight;
        } else {
            i3 = measuredHeight / 2;
        }
        int iMax = java.lang.Math.max(getPaddingLeft() + ((android.view.ViewGroup.MarginLayoutParams) c0166).leftMargin, java.lang.Math.min(iM685, ((width - getPaddingRight()) - measuredWidth) - ((android.view.ViewGroup.MarginLayoutParams) c0166).rightMargin));
        int iMax2 = java.lang.Math.max(getPaddingTop() + ((android.view.ViewGroup.MarginLayoutParams) c0166).topMargin, java.lang.Math.min(i3, ((height - getPaddingBottom()) - measuredHeight) - ((android.view.ViewGroup.MarginLayoutParams) c0166).bottomMargin));
        view.layout(iMax, iMax2, measuredWidth + iMax, measuredHeight + iMax2);
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public void m701(android.view.View view, boolean z, android.graphics.Rect rect) {
        if (view.isLayoutRequested() || view.getVisibility() == 8) {
            rect.setEmpty();
        } else if (z) {
            m691(view, rect);
        } else {
            rect.set(view.getLeft(), view.getTop(), view.getRight(), view.getBottom());
        }
    }

    @Override // p116.InterfaceC2398
    /* JADX INFO: renamed from: 䅮 */
    public void mo426(android.view.View view, int i, int i2, int[] iArr, int i3) {
        androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747;
        int childCount = getChildCount();
        boolean z = false;
        int iMax = 0;
        int iMax2 = 0;
        for (int i4 = 0; i4 < childCount; i4++) {
            android.view.View childAt = getChildAt(i4);
            if (childAt.getVisibility() != 8) {
                androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) childAt.getLayoutParams();
                if (c0166.m756(i3) && (abstractC0165M747 = c0166.m747()) != null) {
                    int[] iArr2 = this.f790;
                    iArr2[0] = 0;
                    iArr2[1] = 0;
                    abstractC0165M747.mo734(this, childAt, view, i, i2, iArr2, i3);
                    int[] iArr3 = this.f790;
                    iMax = i > 0 ? java.lang.Math.max(iMax, iArr3[0]) : java.lang.Math.min(iMax, iArr3[0]);
                    int[] iArr4 = this.f790;
                    iMax2 = i2 > 0 ? java.lang.Math.max(iMax2, iArr4[1]) : java.lang.Math.min(iMax2, iArr4[1]);
                    z = true;
                }
            }
        }
        iArr[0] = iMax;
        iArr[1] = iMax2;
        if (z) {
            m677(1);
        }
    }

    @Override // p116.InterfaceC2402
    /* JADX INFO: renamed from: 䆛 */
    public void mo427(android.view.View view, int i, int i2, int i3, int i4, int i5, int[] iArr) {
        androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747;
        int childCount = getChildCount();
        boolean z = false;
        int iMax = 0;
        int iMax2 = 0;
        for (int i6 = 0; i6 < childCount; i6++) {
            android.view.View childAt = getChildAt(i6);
            if (childAt.getVisibility() != 8) {
                androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166 = (androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) childAt.getLayoutParams();
                if (c0166.m756(i5) && (abstractC0165M747 = c0166.m747()) != null) {
                    int[] iArr2 = this.f790;
                    iArr2[0] = 0;
                    iArr2[1] = 0;
                    abstractC0165M747.mo727(this, childAt, view, i, i2, i3, i4, i5, iArr2);
                    int[] iArr3 = this.f790;
                    iMax = i3 > 0 ? java.lang.Math.max(iMax, iArr3[0]) : java.lang.Math.min(iMax, iArr3[0]);
                    int[] iArr4 = this.f790;
                    iMax2 = i4 > 0 ? java.lang.Math.max(iMax2, iArr4[1]) : java.lang.Math.min(iMax2, iArr4[1]);
                    z = true;
                }
            }
        }
        iArr[0] = iArr[0] + iMax;
        iArr[1] = iArr[1] + iMax2;
        if (z) {
            m677(1);
        }
    }

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public void m702() {
        if (this.f796 && this.f784 != null) {
            getViewTreeObserver().removeOnPreDrawListener(this.f784);
        }
        this.f782 = false;
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public final boolean m703(android.view.View view) {
        return this.f786.m7156(view);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p116.C2488 m704(p116.C2488 c2488) {
        androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165M747;
        if (c2488.m8975()) {
            return c2488;
        }
        int childCount = getChildCount();
        for (int i = 0; i < childCount; i++) {
            android.view.View childAt = getChildAt(i);
            if (p116.C2415.m8682(childAt) && (abstractC0165M747 = ((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) childAt.getLayoutParams()).m747()) != null) {
                c2488 = abstractC0165M747.m722(this, childAt, c2488);
                if (c2488.m8975()) {
                    return c2488;
                }
            }
        }
        return c2488;
    }

    public CoordinatorLayout(android.content.Context context, android.util.AttributeSet attributeSet, int i) {
        androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout;
        android.content.Context context2;
        super(context, attributeSet, i);
        this.f785 = new java.util.ArrayList();
        this.f786 = new p088.C1770<>();
        this.f793 = new java.util.ArrayList();
        this.f798 = new java.util.ArrayList();
        this.f790 = new int[2];
        this.f779 = new int[2];
        this.f791 = new p116.C2470(this);
        android.content.res.TypedArray typedArrayObtainStyledAttributes = i == 0 ? context.obtainStyledAttributes(attributeSet, p019.C0998.f4567, 0, p019.C0997.f4561) : context.obtainStyledAttributes(attributeSet, p019.C0998.f4567, i, 0);
        if (android.os.Build.VERSION.SDK_INT < 29) {
            coordinatorLayout = this;
            context2 = context;
        } else if (i == 0) {
            coordinatorLayout = this;
            context2 = context;
            coordinatorLayout.saveAttributeDataForStyleable(context2, p019.C0998.f4567, attributeSet, typedArrayObtainStyledAttributes, 0, p019.C0997.f4561);
        } else {
            context2 = context;
            coordinatorLayout = this;
            coordinatorLayout.saveAttributeDataForStyleable(context2, p019.C0998.f4567, attributeSet, typedArrayObtainStyledAttributes, i, 0);
        }
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(p019.C0998.f4568, 0);
        if (resourceId != 0) {
            android.content.res.Resources resources = context2.getResources();
            coordinatorLayout.f792 = resources.getIntArray(resourceId);
            float f = resources.getDisplayMetrics().density;
            int length = coordinatorLayout.f792.length;
            for (int i2 = 0; i2 < length; i2++) {
                int[] iArr = coordinatorLayout.f792;
                iArr[i2] = (int) (iArr[i2] * f);
            }
        }
        coordinatorLayout.f781 = typedArrayObtainStyledAttributes.getDrawable(p019.C0998.f4573);
        typedArrayObtainStyledAttributes.recycle();
        m682();
        super.setOnHierarchyChangeListener(new androidx.coordinatorlayout.widget.CoordinatorLayout.ViewGroupOnHierarchyChangeListenerC0170());
        if (p116.C2415.m8689(this) == 0) {
            p116.C2415.m8654(this, 1);
        }
    }

    /* JADX INFO: renamed from: androidx.coordinatorlayout.widget.CoordinatorLayout$Խ, reason: contains not printable characters */
    public static class C0161 extends p025.AbstractC1050 {
        public static final android.os.Parcelable.Creator<androidx.coordinatorlayout.widget.CoordinatorLayout.C0161> CREATOR = new androidx.coordinatorlayout.widget.CoordinatorLayout.C0161.C0162();

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public android.util.SparseArray<android.os.Parcelable> f799;

        /* JADX INFO: renamed from: androidx.coordinatorlayout.widget.CoordinatorLayout$Խ$Ⲩ, reason: contains not printable characters */
        public static class C0162 implements android.os.Parcelable.ClassLoaderCreator<androidx.coordinatorlayout.widget.CoordinatorLayout.C0161> {
            @Override // android.os.Parcelable.ClassLoaderCreator
            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public androidx.coordinatorlayout.widget.CoordinatorLayout.C0161 createFromParcel(android.os.Parcel parcel, java.lang.ClassLoader classLoader) {
                return new androidx.coordinatorlayout.widget.CoordinatorLayout.C0161(parcel, classLoader);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public androidx.coordinatorlayout.widget.CoordinatorLayout.C0161[] newArray(int i) {
                return new androidx.coordinatorlayout.widget.CoordinatorLayout.C0161[i];
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
            public androidx.coordinatorlayout.widget.CoordinatorLayout.C0161 createFromParcel(android.os.Parcel parcel) {
                return new androidx.coordinatorlayout.widget.CoordinatorLayout.C0161(parcel, null);
            }
        }

        public C0161(android.os.Parcel parcel, java.lang.ClassLoader classLoader) {
            super(parcel, classLoader);
            int i = parcel.readInt();
            int[] iArr = new int[i];
            parcel.readIntArray(iArr);
            android.os.Parcelable[] parcelableArray = parcel.readParcelableArray(classLoader);
            this.f799 = new android.util.SparseArray<>(i);
            for (int i2 = 0; i2 < i; i2++) {
                this.f799.append(iArr[i2], parcelableArray[i2]);
            }
        }

        @Override // p025.AbstractC1050, android.os.Parcelable
        public void writeToParcel(android.os.Parcel parcel, int i) {
            super.writeToParcel(parcel, i);
            android.util.SparseArray<android.os.Parcelable> sparseArray = this.f799;
            int size = sparseArray != null ? sparseArray.size() : 0;
            parcel.writeInt(size);
            int[] iArr = new int[size];
            android.os.Parcelable[] parcelableArr = new android.os.Parcelable[size];
            for (int i2 = 0; i2 < size; i2++) {
                iArr[i2] = this.f799.keyAt(i2);
                parcelableArr[i2] = this.f799.valueAt(i2);
            }
            parcel.writeIntArray(iArr);
            parcel.writeParcelableArray(parcelableArr, i);
        }

        public C0161(android.os.Parcelable parcelable) {
            super(parcelable);
        }
    }

    /* JADX INFO: renamed from: androidx.coordinatorlayout.widget.CoordinatorLayout$ⱍ, reason: contains not printable characters */
    public static class C0166 extends android.view.ViewGroup.MarginLayoutParams {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public int f800;

        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public boolean f801;

        /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
        public java.lang.Object f802;

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public boolean f803;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public int f804;

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public boolean f805;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public boolean f806;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f807;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public int f808;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 f809;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public int f810;

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public android.view.View f811;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f812;

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public android.view.View f813;

        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public final android.graphics.Rect f814;

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public int f815;

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public boolean f816;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int f817;

        public C0166(int i, int i2) {
            super(i, i2);
            this.f806 = false;
            this.f807 = 0;
            this.f812 = 0;
            this.f817 = -1;
            this.f808 = -1;
            this.f810 = 0;
            this.f800 = 0;
            this.f814 = new android.graphics.Rect();
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public android.graphics.Rect m739() {
            return this.f814;
        }

        /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
        public void m740(boolean z) {
            this.f801 = z;
        }

        /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
        public void m741(int i, boolean z) {
            if (i == 0) {
                this.f805 = z;
            } else {
                if (i != 1) {
                    return;
                }
                this.f803 = z;
            }
        }

        /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
        public void m742(androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165) {
            androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0166 = this.f809;
            if (abstractC0166 != abstractC0165) {
                if (abstractC0166 != null) {
                    abstractC0166.mo735();
                }
                this.f809 = abstractC0165;
                this.f802 = null;
                this.f806 = true;
                if (abstractC0165 != null) {
                    abstractC0165.mo728(this);
                }
            }
        }

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public boolean m743(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, android.view.View view) {
            boolean z = this.f816;
            if (z) {
                return true;
            }
            androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165 = this.f809;
            boolean zM724 = (abstractC0165 != null ? abstractC0165.m724(coordinatorLayout, view) : false) | z;
            this.f816 = zM724;
            return zM724;
        }

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public final void m744(android.view.View view, androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout) {
            android.view.View viewFindViewById = coordinatorLayout.findViewById(this.f808);
            this.f811 = viewFindViewById;
            if (viewFindViewById == null) {
                if (coordinatorLayout.isInEditMode()) {
                    this.f813 = null;
                    this.f811 = null;
                    return;
                }
                throw new java.lang.IllegalStateException("Could not find CoordinatorLayout descendant view with id " + coordinatorLayout.getResources().getResourceName(this.f808) + " to anchor view " + view);
            }
            if (viewFindViewById == coordinatorLayout) {
                if (!coordinatorLayout.isInEditMode()) {
                    throw new java.lang.IllegalStateException("View can not be anchored to the the parent CoordinatorLayout");
                }
                this.f813 = null;
                this.f811 = null;
                return;
            }
            for (android.view.ViewParent parent = viewFindViewById.getParent(); parent != coordinatorLayout && parent != null; parent = parent.getParent()) {
                if (parent == view) {
                    if (!coordinatorLayout.isInEditMode()) {
                        throw new java.lang.IllegalStateException("Anchor must not be a descendant of the anchored view");
                    }
                    this.f813 = null;
                    this.f811 = null;
                    return;
                }
                if (parent instanceof android.view.View) {
                    viewFindViewById = parent;
                }
            }
            this.f813 = viewFindViewById;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public boolean m745(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, android.view.View view, android.view.View view2) {
            if (view2 == this.f813 || m749(view2, p116.C2415.m8647(coordinatorLayout))) {
                return true;
            }
            androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165 = this.f809;
            return abstractC0165 != null && abstractC0165.mo738(coordinatorLayout, view, view2);
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean m746() {
            if (this.f809 == null) {
                this.f816 = false;
            }
            return this.f816;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 m747() {
            return this.f809;
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean m748() {
            return this.f811 == null && this.f808 != -1;
        }

        /* JADX INFO: renamed from: わ, reason: contains not printable characters */
        public final boolean m749(android.view.View view, int i) {
            int iM8950 = p116.C2478.m8950(((androidx.coordinatorlayout.widget.CoordinatorLayout.C0166) view.getLayoutParams()).f810, i);
            return iM8950 != 0 && (p116.C2478.m8950(this.f800, i) & iM8950) == iM8950;
        }

        /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
        public final boolean m750(android.view.View view, androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout) {
            if (this.f811.getId() != this.f808) {
                return false;
            }
            android.view.View view2 = this.f811;
            for (android.view.ViewParent parent = view2.getParent(); parent != coordinatorLayout; parent = parent.getParent()) {
                if (parent == null || parent == view) {
                    this.f813 = null;
                    this.f811 = null;
                    return false;
                }
                if (parent instanceof android.view.View) {
                    view2 = parent;
                }
            }
            this.f813 = view2;
            return true;
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public boolean m751() {
            return this.f801;
        }

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public void m752() {
            this.f801 = false;
        }

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public android.view.View m753(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, android.view.View view) {
            if (this.f808 == -1) {
                this.f813 = null;
                this.f811 = null;
                return null;
            }
            if (this.f811 == null || !m750(view, coordinatorLayout)) {
                m744(view, coordinatorLayout);
            }
            return this.f811;
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public void m754(int i) {
            m741(i, false);
        }

        /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
        public void m755(android.graphics.Rect rect) {
            this.f814.set(rect);
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public boolean m756(int i) {
            if (i == 0) {
                return this.f805;
            }
            if (i != 1) {
                return false;
            }
            return this.f803;
        }

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public void m757() {
            this.f816 = false;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public int m758() {
            return this.f808;
        }

        public C0166(android.content.Context context, android.util.AttributeSet attributeSet) {
            super(context, attributeSet);
            this.f806 = false;
            this.f807 = 0;
            this.f812 = 0;
            this.f817 = -1;
            this.f808 = -1;
            this.f810 = 0;
            this.f800 = 0;
            this.f814 = new android.graphics.Rect();
            android.content.res.TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, p019.C0998.f4577);
            this.f807 = typedArrayObtainStyledAttributes.getInteger(p019.C0998.f4569, 0);
            this.f808 = typedArrayObtainStyledAttributes.getResourceId(p019.C0998.f4571, -1);
            this.f812 = typedArrayObtainStyledAttributes.getInteger(p019.C0998.f4562, 0);
            this.f817 = typedArrayObtainStyledAttributes.getInteger(p019.C0998.f4574, -1);
            this.f810 = typedArrayObtainStyledAttributes.getInt(p019.C0998.f4572, 0);
            this.f800 = typedArrayObtainStyledAttributes.getInt(p019.C0998.f4575, 0);
            int i = p019.C0998.f4565;
            boolean zHasValue = typedArrayObtainStyledAttributes.hasValue(i);
            this.f806 = zHasValue;
            if (zHasValue) {
                this.f809 = androidx.coordinatorlayout.widget.CoordinatorLayout.m662(context, attributeSet, typedArrayObtainStyledAttributes.getString(i));
            }
            typedArrayObtainStyledAttributes.recycle();
            androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165 abstractC0165 = this.f809;
            if (abstractC0165 != null) {
                abstractC0165.mo728(this);
            }
        }

        public C0166(androidx.coordinatorlayout.widget.CoordinatorLayout.C0166 c0166) {
            super((android.view.ViewGroup.MarginLayoutParams) c0166);
            this.f806 = false;
            this.f807 = 0;
            this.f812 = 0;
            this.f817 = -1;
            this.f808 = -1;
            this.f810 = 0;
            this.f800 = 0;
            this.f814 = new android.graphics.Rect();
        }

        public C0166(android.view.ViewGroup.MarginLayoutParams marginLayoutParams) {
            super(marginLayoutParams);
            this.f806 = false;
            this.f807 = 0;
            this.f812 = 0;
            this.f817 = -1;
            this.f808 = -1;
            this.f810 = 0;
            this.f800 = 0;
            this.f814 = new android.graphics.Rect();
        }

        public C0166(android.view.ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
            this.f806 = false;
            this.f807 = 0;
            this.f812 = 0;
            this.f817 = -1;
            this.f808 = -1;
            this.f810 = 0;
            this.f800 = 0;
            this.f814 = new android.graphics.Rect();
        }
    }
}
