package p141;

/* JADX INFO: renamed from: 䆛.䂼, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C2742 extends android.widget.ListView {

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public java.lang.reflect.Field f11771;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public p141.C2742.RunnableC2743 f11772;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public p141.C2742.C2744 f11773;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public p110.C2238 f11774;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final android.graphics.Rect f11775;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f11776;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public int f11777;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public int f11778;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public boolean f11779;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f11780;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public boolean f11781;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public boolean f11782;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public p116.C2473 f11783;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f11784;

    /* JADX INFO: renamed from: 䆛.䂼$ᡋ, reason: contains not printable characters */
    public class RunnableC2743 implements java.lang.Runnable {
        public RunnableC2743() {
        }

        @Override // java.lang.Runnable
        public void run() {
            p141.C2742 c2742 = p141.C2742.this;
            c2742.f11772 = null;
            c2742.drawableStateChanged();
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void m9787() {
            p141.C2742.this.post(this);
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m9788() {
            p141.C2742 c2742 = p141.C2742.this;
            c2742.f11772 = null;
            c2742.removeCallbacks(this);
        }
    }

    /* JADX INFO: renamed from: 䆛.䂼$Ⲩ, reason: contains not printable characters */
    public static class C2744 extends p047.C1300 {

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public boolean f11786;

        public C2744(android.graphics.drawable.Drawable drawable) {
            super(drawable);
            this.f11786 = true;
        }

        @Override // p047.C1300, android.graphics.drawable.Drawable
        public void draw(android.graphics.Canvas canvas) {
            if (this.f11786) {
                super.draw(canvas);
            }
        }

        @Override // p047.C1300, android.graphics.drawable.Drawable
        public void setHotspot(float f, float f2) {
            if (this.f11786) {
                super.setHotspot(f, f2);
            }
        }

        @Override // p047.C1300, android.graphics.drawable.Drawable
        public void setHotspotBounds(int i, int i2, int i3, int i4) {
            if (this.f11786) {
                super.setHotspotBounds(i, i2, i3, i4);
            }
        }

        @Override // p047.C1300, android.graphics.drawable.Drawable
        public boolean setState(int[] iArr) {
            if (this.f11786) {
                return super.setState(iArr);
            }
            return false;
        }

        @Override // p047.C1300, android.graphics.drawable.Drawable
        public boolean setVisible(boolean z, boolean z2) {
            if (this.f11786) {
                return super.setVisible(z, z2);
            }
            return false;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void m9789(boolean z) {
            this.f11786 = z;
        }
    }

    public C2742(android.content.Context context, boolean z) {
        super(context, null, p078.C1688.f8548);
        this.f11775 = new android.graphics.Rect();
        this.f11776 = 0;
        this.f11780 = 0;
        this.f11784 = 0;
        this.f11777 = 0;
        this.f11779 = z;
        setCacheColorHint(0);
        try {
            java.lang.reflect.Field declaredField = android.widget.AbsListView.class.getDeclaredField("mIsChildViewEnabled");
            this.f11771 = declaredField;
            declaredField.setAccessible(true);
        } catch (java.lang.NoSuchFieldException e) {
            e.printStackTrace();
        }
    }

    private void setSelectorEnabled(boolean z) {
        p141.C2742.C2744 c2744 = this.f11773;
        if (c2744 != null) {
            c2744.m9789(z);
        }
    }

    @Override // android.widget.ListView, android.widget.AbsListView, android.view.ViewGroup, android.view.View
    public void dispatchDraw(android.graphics.Canvas canvas) {
        m9781(canvas);
        super.dispatchDraw(canvas);
    }

    @Override // android.widget.AbsListView, android.view.ViewGroup, android.view.View
    public void drawableStateChanged() {
        if (this.f11772 != null) {
            return;
        }
        super.drawableStateChanged();
        setSelectorEnabled(true);
        m9785();
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean hasFocus() {
        return this.f11779 || super.hasFocus();
    }

    @Override // android.view.View
    public boolean hasWindowFocus() {
        return this.f11779 || super.hasWindowFocus();
    }

    @Override // android.view.View
    public boolean isFocused() {
        return this.f11779 || super.isFocused();
    }

    @Override // android.view.View
    public boolean isInTouchMode() {
        return (this.f11779 && this.f11782) || super.isInTouchMode();
    }

    @Override // android.widget.ListView, android.widget.AbsListView, android.widget.AdapterView, android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        this.f11772 = null;
        super.onDetachedFromWindow();
    }

    @Override // android.view.View
    public boolean onHoverEvent(android.view.MotionEvent motionEvent) {
        if (android.os.Build.VERSION.SDK_INT < 26) {
            return super.onHoverEvent(motionEvent);
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 10 && this.f11772 == null) {
            p141.C2742.RunnableC2743 runnableC2743 = new p141.C2742.RunnableC2743();
            this.f11772 = runnableC2743;
            runnableC2743.m9787();
        }
        boolean zOnHoverEvent = super.onHoverEvent(motionEvent);
        if (actionMasked != 9 && actionMasked != 7) {
            setSelection(-1);
            return zOnHoverEvent;
        }
        int iPointToPosition = pointToPosition((int) motionEvent.getX(), (int) motionEvent.getY());
        if (iPointToPosition != -1 && iPointToPosition != getSelectedItemPosition()) {
            android.view.View childAt = getChildAt(iPointToPosition - getFirstVisiblePosition());
            if (childAt.isEnabled()) {
                setSelectionFromTop(iPointToPosition, childAt.getTop() - getTop());
            }
            m9785();
        }
        return zOnHoverEvent;
    }

    @Override // android.widget.AbsListView, android.view.View
    public boolean onTouchEvent(android.view.MotionEvent motionEvent) {
        if (motionEvent.getAction() == 0) {
            this.f11778 = pointToPosition((int) motionEvent.getX(), (int) motionEvent.getY());
        }
        p141.C2742.RunnableC2743 runnableC2743 = this.f11772;
        if (runnableC2743 != null) {
            runnableC2743.m9788();
        }
        return super.onTouchEvent(motionEvent);
    }

    public void setListSelectionHidden(boolean z) {
        this.f11782 = z;
    }

    @Override // android.widget.AbsListView
    public void setSelector(android.graphics.drawable.Drawable drawable) {
        p141.C2742.C2744 c2744 = drawable != null ? new p141.C2742.C2744(drawable) : null;
        this.f11773 = c2744;
        super.setSelector(c2744);
        android.graphics.Rect rect = new android.graphics.Rect();
        if (drawable != null) {
            drawable.getPadding(rect);
        }
        this.f11776 = rect.left;
        this.f11780 = rect.top;
        this.f11784 = rect.right;
        this.f11777 = rect.bottom;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final void m9778(int i, android.view.View view, float f, float f2) {
        m9784(i, view);
        android.graphics.drawable.Drawable selector = getSelector();
        if (selector == null || i == -1) {
            return;
        }
        p003.C0826.m4353(selector, f, f2);
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final void m9779(android.view.View view, int i, float f, float f2) {
        android.view.View childAt;
        this.f11781 = true;
        drawableHotspotChanged(f, f2);
        if (!isPressed()) {
            setPressed(true);
        }
        layoutChildren();
        int i2 = this.f11778;
        if (i2 != -1 && (childAt = getChildAt(i2 - getFirstVisiblePosition())) != null && childAt != view && childAt.isPressed()) {
            childAt.setPressed(false);
        }
        this.f11778 = i;
        view.drawableHotspotChanged(f - view.getLeft(), f2 - view.getTop());
        if (!view.isPressed()) {
            view.setPressed(true);
        }
        m9778(i, view, f, f2);
        setSelectorEnabled(false);
        refreshDrawableState();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final void m9780(android.view.View view, int i) {
        performItemClick(view, i, getItemIdAtPosition(i));
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final void m9781(android.graphics.Canvas canvas) {
        android.graphics.drawable.Drawable selector;
        if (this.f11775.isEmpty() || (selector = getSelector()) == null) {
            return;
        }
        selector.setBounds(this.f11775);
        selector.draw(canvas);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final void m9782(int i, android.view.View view) {
        android.graphics.Rect rect = this.f11775;
        rect.set(view.getLeft(), view.getTop(), view.getRight(), view.getBottom());
        rect.left -= this.f11776;
        rect.top -= this.f11780;
        rect.right += this.f11784;
        rect.bottom += this.f11777;
        try {
            boolean z = this.f11771.getBoolean(this);
            if (view.isEnabled() != z) {
                this.f11771.set(this, java.lang.Boolean.valueOf(!z));
                if (i != -1) {
                    refreshDrawableState();
                }
            }
        } catch (java.lang.IllegalAccessException e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m9783() {
        this.f11781 = false;
        setPressed(false);
        drawableStateChanged();
        android.view.View childAt = getChildAt(this.f11778 - getFirstVisiblePosition());
        if (childAt != null) {
            childAt.setPressed(false);
        }
        p116.C2473 c2473 = this.f11783;
        if (c2473 != null) {
            c2473.m8939();
            this.f11783 = null;
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final void m9784(int i, android.view.View view) {
        android.graphics.drawable.Drawable selector = getSelector();
        boolean z = (selector == null || i == -1) ? false : true;
        if (z) {
            selector.setVisible(false, false);
        }
        m9782(i, view);
        if (z) {
            android.graphics.Rect rect = this.f11775;
            float fExactCenterX = rect.exactCenterX();
            float fExactCenterY = rect.exactCenterY();
            selector.setVisible(getVisibility() == 0, false);
            p003.C0826.m4353(selector, fExactCenterX, fExactCenterY);
        }
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public final void m9785() {
        android.graphics.drawable.Drawable selector = getSelector();
        if (selector != null && m9786() && isPressed()) {
            selector.setState(getDrawableState());
        }
    }

    /* JADX INFO: renamed from: 㷘 */
    public int mo9541(int i, int i2, int i3, int i4, int i5) {
        int listPaddingTop = getListPaddingTop();
        int listPaddingBottom = getListPaddingBottom();
        int dividerHeight = getDividerHeight();
        android.graphics.drawable.Drawable divider = getDivider();
        android.widget.ListAdapter adapter = getAdapter();
        if (adapter == null) {
            return listPaddingTop + listPaddingBottom;
        }
        int measuredHeight = listPaddingTop + listPaddingBottom;
        if (dividerHeight <= 0 || divider == null) {
            dividerHeight = 0;
        }
        int count = adapter.getCount();
        int i6 = 0;
        int i7 = 0;
        int i8 = 0;
        android.view.View view = null;
        while (i6 < count) {
            int itemViewType = adapter.getItemViewType(i6);
            if (itemViewType != i7) {
                view = null;
                i7 = itemViewType;
            }
            view = adapter.getView(i6, view, this);
            android.view.ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
            if (layoutParams == null) {
                layoutParams = generateDefaultLayoutParams();
                view.setLayoutParams(layoutParams);
            }
            int i9 = layoutParams.height;
            view.measure(i, i9 > 0 ? android.view.View.MeasureSpec.makeMeasureSpec(i9, 1073741824) : android.view.View.MeasureSpec.makeMeasureSpec(0, 0));
            view.forceLayout();
            if (i6 > 0) {
                measuredHeight += dividerHeight;
            }
            measuredHeight += view.getMeasuredHeight();
            if (measuredHeight >= i4) {
                return (i5 < 0 || i6 <= i5 || i8 <= 0 || measuredHeight == i4) ? i4 : i8;
            }
            if (i5 >= 0 && i6 >= i5) {
                i8 = measuredHeight;
            }
            i6++;
        }
        return measuredHeight;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final boolean m9786() {
        return this.f11781;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x004a  */
    /* JADX WARN: Code duplicated, block: B:25:0x004f  */
    /* JADX WARN: Code duplicated, block: B:27:0x0053  */
    /* JADX WARN: Code duplicated, block: B:30:0x0065  */
    /* JADX WARN: Code duplicated, block: B:32:0x0069  */
    /* JADX WARN: Code duplicated, block: B:9:0x0011  */
    /* JADX INFO: renamed from: 䊌 */
    public boolean mo9542(android.view.MotionEvent motionEvent, int i) {
        boolean z;
        boolean z2;
        p110.C2238 c2238;
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 1) {
            z = false;
        } else {
            if (actionMasked != 2) {
                if (actionMasked != 3) {
                    z = true;
                    z2 = false;
                } else {
                    z2 = false;
                    z = false;
                }
                if (z || z2) {
                    m9783();
                }
                if (z) {
                    c2238 = this.f11774;
                    if (c2238 != null) {
                        c2238.m8012(false);
                    }
                    return z;
                }
                if (this.f11774 == null) {
                    this.f11774 = new p110.C2238(this);
                }
                this.f11774.m8012(true);
                this.f11774.onTouch(this, motionEvent);
                return z;
            }
            z = true;
        }
        int iFindPointerIndex = motionEvent.findPointerIndex(i);
        if (iFindPointerIndex < 0) {
            z2 = false;
            z = false;
        } else {
            int x = (int) motionEvent.getX(iFindPointerIndex);
            int y = (int) motionEvent.getY(iFindPointerIndex);
            int iPointToPosition = pointToPosition(x, y);
            if (iPointToPosition == -1) {
                z2 = true;
            } else {
                android.view.View childAt = getChildAt(iPointToPosition - getFirstVisiblePosition());
                m9779(childAt, iPointToPosition, x, y);
                if (actionMasked == 1) {
                    m9780(childAt, iPointToPosition);
                }
                z = true;
                z2 = false;
            }
        }
        if (z) {
            m9783();
        } else {
            m9783();
        }
        if (z) {
            c2238 = this.f11774;
            if (c2238 != null) {
                c2238.m8012(false);
            }
            return z;
        }
        if (this.f11774 == null) {
            this.f11774 = new p110.C2238(this);
        }
        this.f11774.m8012(true);
        this.f11774.onTouch(this, motionEvent);
        return z;
    }
}
