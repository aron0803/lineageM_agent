package p036;

/* JADX INFO: renamed from: ᓕ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1181 {

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public static final android.view.animation.Interpolator f5089 = new p036.C1181.InterpolatorC1184();

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public int[] f5090;

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public int f5091;

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public final p036.C1181.AbstractC1183 f5092;

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public int f5093;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public int[] f5094;

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public float f5095;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f5096;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public float[] f5099;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int f5100;

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public android.view.View f5101;

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public boolean f5102;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public float[] f5103;

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public final android.view.ViewGroup f5104;

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int f5105;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public float[] f5106;

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public android.view.VelocityTracker f5107;

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public android.widget.OverScroller f5108;

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public int[] f5109;

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public float f5110;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public float[] f5111;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f5098 = -1;

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public final java.lang.Runnable f5097 = new p036.C1181.RunnableC1182();

    /* JADX INFO: renamed from: ᓕ.ⰼ$ᡋ, reason: contains not printable characters */
    public class RunnableC1182 implements java.lang.Runnable {
        public RunnableC1182() {
        }

        @Override // java.lang.Runnable
        public void run() {
            p036.C1181.this.m5610(0);
        }
    }

    /* JADX INFO: renamed from: ᓕ.ⰼ$Ⲩ, reason: contains not printable characters */
    public static class InterpolatorC1184 implements android.view.animation.Interpolator {
        @Override // android.animation.TimeInterpolator
        public float getInterpolation(float f) {
            float f2 = f - 1.0f;
            return (f2 * f2 * f2 * f2 * f2) + 1.0f;
        }
    }

    public C1181(android.content.Context context, android.view.ViewGroup viewGroup, p036.C1181.AbstractC1183 abstractC1183) {
        if (viewGroup == null) {
            throw new java.lang.IllegalArgumentException("Parent view may not be null");
        }
        if (abstractC1183 == null) {
            throw new java.lang.IllegalArgumentException("Callback may not be null");
        }
        this.f5104 = viewGroup;
        this.f5092 = abstractC1183;
        android.view.ViewConfiguration viewConfiguration = android.view.ViewConfiguration.get(context);
        this.f5093 = (int) ((context.getResources().getDisplayMetrics().density * 20.0f) + 0.5f);
        this.f5096 = viewConfiguration.getScaledTouchSlop();
        this.f5110 = viewConfiguration.getScaledMaximumFlingVelocity();
        this.f5095 = viewConfiguration.getScaledMinimumFlingVelocity();
        this.f5108 = new android.widget.OverScroller(context, f5089);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static p036.C1181 m5580(android.view.ViewGroup viewGroup, float f, p036.C1181.AbstractC1183 abstractC1183) {
        p036.C1181 c1181M5581 = m5581(viewGroup, abstractC1183);
        c1181M5581.f5096 = (int) (c1181M5581.f5096 * (1.0f / f));
        return c1181M5581;
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static p036.C1181 m5581(android.view.ViewGroup viewGroup, p036.C1181.AbstractC1183 abstractC1183) {
        return new p036.C1181(viewGroup.getContext(), viewGroup, abstractC1183);
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public void m5582(android.view.MotionEvent motionEvent) {
        int i;
        int actionMasked = motionEvent.getActionMasked();
        int actionIndex = motionEvent.getActionIndex();
        if (actionMasked == 0) {
            m5598();
        }
        if (this.f5107 == null) {
            this.f5107 = android.view.VelocityTracker.obtain();
        }
        this.f5107.addMovement(motionEvent);
        int i2 = 0;
        if (actionMasked == 0) {
            float x = motionEvent.getX();
            float y = motionEvent.getY();
            int pointerId = motionEvent.getPointerId(0);
            android.view.View viewM5586 = m5586((int) x, (int) y);
            m5587(x, y, pointerId);
            m5603(viewM5586, pointerId);
            int i3 = this.f5090[pointerId];
            int i4 = this.f5091;
            if ((i3 & i4) != 0) {
                this.f5092.m5615(i3 & i4, pointerId);
                return;
            }
            return;
        }
        if (actionMasked == 1) {
            if (this.f5100 == 1) {
                m5613();
            }
            m5598();
            return;
        }
        if (actionMasked == 2) {
            if (this.f5100 == 1) {
                if (m5588(this.f5098)) {
                    int iFindPointerIndex = motionEvent.findPointerIndex(this.f5098);
                    float x2 = motionEvent.getX(iFindPointerIndex);
                    float y2 = motionEvent.getY(iFindPointerIndex);
                    float[] fArr = this.f5099;
                    int i5 = this.f5098;
                    int i6 = (int) (x2 - fArr[i5]);
                    int i7 = (int) (y2 - this.f5103[i5]);
                    m5585(this.f5101.getLeft() + i6, this.f5101.getTop() + i7, i6, i7);
                    m5600(motionEvent);
                    return;
                }
                return;
            }
            int pointerCount = motionEvent.getPointerCount();
            while (i2 < pointerCount) {
                int pointerId2 = motionEvent.getPointerId(i2);
                if (m5588(pointerId2)) {
                    float x3 = motionEvent.getX(i2);
                    float y3 = motionEvent.getY(i2);
                    float f = x3 - this.f5106[pointerId2];
                    float f2 = y3 - this.f5111[pointerId2];
                    m5609(f, f2, pointerId2);
                    if (this.f5100 != 1) {
                        android.view.View viewM5587 = m5586((int) x3, (int) y3);
                        if (m5608(viewM5587, f, f2) && m5603(viewM5587, pointerId2)) {
                            break;
                        }
                    } else {
                        break;
                    }
                }
                i2++;
            }
            m5600(motionEvent);
            return;
        }
        if (actionMasked == 3) {
            if (this.f5100 == 1) {
                m5592(0.0f, 0.0f);
            }
            m5598();
            return;
        }
        if (actionMasked == 5) {
            int pointerId3 = motionEvent.getPointerId(actionIndex);
            float x4 = motionEvent.getX(actionIndex);
            float y4 = motionEvent.getY(actionIndex);
            m5587(x4, y4, pointerId3);
            if (this.f5100 != 0) {
                if (m5594((int) x4, (int) y4)) {
                    m5603(this.f5101, pointerId3);
                    return;
                }
                return;
            } else {
                m5603(m5586((int) x4, (int) y4), pointerId3);
                int i8 = this.f5090[pointerId3];
                int i9 = this.f5091;
                if ((i8 & i9) != 0) {
                    this.f5092.m5615(i8 & i9, pointerId3);
                    return;
                }
                return;
            }
        }
        if (actionMasked != 6) {
            return;
        }
        int pointerId4 = motionEvent.getPointerId(actionIndex);
        if (this.f5100 == 1 && pointerId4 == this.f5098) {
            int pointerCount2 = motionEvent.getPointerCount();
            while (true) {
                if (i2 >= pointerCount2) {
                    i = -1;
                    break;
                }
                int pointerId5 = motionEvent.getPointerId(i2);
                if (pointerId5 != this.f5098) {
                    android.view.View viewM5588 = m5586((int) motionEvent.getX(i2), (int) motionEvent.getY(i2));
                    android.view.View view = this.f5101;
                    if (viewM5588 == view && m5603(view, pointerId5)) {
                        i = this.f5098;
                        break;
                    }
                }
                i2++;
            }
            if (i == -1) {
                m5613();
            }
        }
        m5583(pointerId4);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final void m5583(int i) {
        if (this.f5106 == null || !m5597(i)) {
            return;
        }
        this.f5106[i] = 0.0f;
        this.f5111[i] = 0.0f;
        this.f5099[i] = 0.0f;
        this.f5103[i] = 0.0f;
        this.f5090[i] = 0;
        this.f5094[i] = 0;
        this.f5109[i] = 0;
        this.f5105 = (~(1 << i)) & this.f5105;
    }

    /* JADX INFO: renamed from: խ, reason: contains not printable characters */
    public boolean m5584(android.view.View view, int i, int i2) {
        return view != null && i >= view.getLeft() && i < view.getRight() && i2 >= view.getTop() && i2 < view.getBottom();
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public final void m5585(int i, int i2, int i3, int i4) {
        int left = this.f5101.getLeft();
        int top = this.f5101.getTop();
        if (i3 != 0) {
            i = this.f5092.mo2848(this.f5101, i, i3);
            p116.C2415.m8711(this.f5101, i - left);
        }
        int i5 = i;
        if (i4 != 0) {
            i2 = this.f5092.mo2847(this.f5101, i2, i4);
            p116.C2415.m8649(this.f5101, i2 - top);
        }
        int i6 = i2;
        if (i3 == 0 && i4 == 0) {
            return;
        }
        this.f5092.mo2849(this.f5101, i5, i6, i5 - left, i6 - top);
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public android.view.View m5586(int i, int i2) {
        for (int childCount = this.f5104.getChildCount() - 1; childCount >= 0; childCount--) {
            android.view.View childAt = this.f5104.getChildAt(this.f5092.m5616(childCount));
            if (i >= childAt.getLeft() && i < childAt.getRight() && i2 >= childAt.getTop() && i2 < childAt.getBottom()) {
                return childAt;
            }
        }
        return null;
    }

    /* JADX INFO: renamed from: ཝ, reason: contains not printable characters */
    public final void m5587(float f, float f2, int i) {
        m5611(i);
        float[] fArr = this.f5106;
        this.f5099[i] = f;
        fArr[i] = f;
        float[] fArr2 = this.f5111;
        this.f5103[i] = f2;
        fArr2[i] = f2;
        this.f5090[i] = m5602((int) f, (int) f2);
        this.f5105 |= 1 << i;
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public final boolean m5588(int i) {
        return m5597(i);
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public final float m5589(float f) {
        return (float) java.lang.Math.sin((f - 0.5f) * 0.47123894f);
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public boolean m5590(android.view.View view, int i, int i2) {
        this.f5101 = view;
        this.f5098 = -1;
        boolean zM5599 = m5599(i, i2, 0, 0);
        if (!zM5599 && this.f5100 == 0 && this.f5101 != null) {
            this.f5101 = null;
        }
        return zM5599;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final int m5591(int i, int i2, int i3) {
        if (i == 0) {
            return 0;
        }
        int width = this.f5104.getWidth();
        float f = width / 2;
        float fM5589 = f + (m5589(java.lang.Math.min(1.0f, java.lang.Math.abs(i) / width)) * f);
        int iAbs = java.lang.Math.abs(i2);
        return java.lang.Math.min(iAbs > 0 ? java.lang.Math.round(java.lang.Math.abs(fM5589 / iAbs) * 1000.0f) * 4 : (int) (((java.lang.Math.abs(i) / i3) + 1.0f) * 256.0f), 600);
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public final void m5592(float f, float f2) {
        this.f5102 = true;
        this.f5092.mo2851(this.f5101, f, f2);
        this.f5102 = false;
        if (this.f5100 == 1) {
            m5610(0);
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public void m5593(android.view.View view, int i) {
        if (view.getParent() == this.f5104) {
            this.f5101 = view;
            this.f5098 = i;
            this.f5092.mo2845(view, i);
            m5610(1);
            return;
        }
        throw new java.lang.IllegalArgumentException("captureChildView: parameter must be a descendant of the ViewDragHelper's tracked parent view (" + this.f5104 + ")");
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public boolean m5594(int i, int i2) {
        return m5584(this.f5101, i, i2);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final boolean m5595(float f, float f2, int i, int i2) {
        float fAbs = java.lang.Math.abs(f);
        float fAbs2 = java.lang.Math.abs(f2);
        if ((this.f5090[i] & i2) == i2 && (this.f5091 & i2) != 0 && (this.f5109[i] & i2) != i2 && (this.f5094[i] & i2) != i2) {
            int i3 = this.f5096;
            if (fAbs > i3 || fAbs2 > i3) {
                if (fAbs < fAbs2 * 0.5f && this.f5092.m5618(i2)) {
                    int[] iArr = this.f5109;
                    iArr[i] = iArr[i] | i2;
                    return false;
                }
                if ((this.f5094[i] & i2) == 0 && fAbs > this.f5096) {
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final int m5596(int i, int i2, int i3) {
        int iAbs = java.lang.Math.abs(i);
        if (iAbs < i2) {
            return 0;
        }
        if (iAbs > i3) {
            return i > 0 ? i3 : -i3;
        }
        return i;
    }

    /* JADX INFO: renamed from: ⲏ, reason: contains not printable characters */
    public boolean m5597(int i) {
        return ((1 << i) & this.f5105) != 0;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m5598() {
        this.f5098 = -1;
        m5604();
        android.view.VelocityTracker velocityTracker = this.f5107;
        if (velocityTracker != null) {
            velocityTracker.recycle();
            this.f5107 = null;
        }
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public final boolean m5599(int i, int i2, int i3, int i4) {
        int left = this.f5101.getLeft();
        int top = this.f5101.getTop();
        int i5 = i - left;
        int i6 = i2 - top;
        if (i5 == 0 && i6 == 0) {
            this.f5108.abortAnimation();
            m5610(0);
            return false;
        }
        this.f5108.startScroll(left, top, i5, i6, m5612(this.f5101, i5, i6, i3, i4));
        m5610(2);
        return true;
    }

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public final void m5600(android.view.MotionEvent motionEvent) {
        int pointerCount = motionEvent.getPointerCount();
        for (int i = 0; i < pointerCount; i++) {
            int pointerId = motionEvent.getPointerId(i);
            if (m5588(pointerId)) {
                float x = motionEvent.getX(i);
                float y = motionEvent.getY(i);
                this.f5099[pointerId] = x;
                this.f5103[pointerId] = y;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:54:0x00e9  */
    /* JADX WARN: Code duplicated, block: B:63:0x0101  */
    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public boolean m5601(android.view.MotionEvent motionEvent) {
        android.view.View viewM5586;
        int actionMasked = motionEvent.getActionMasked();
        int actionIndex = motionEvent.getActionIndex();
        if (actionMasked == 0) {
            m5598();
        }
        if (this.f5107 == null) {
            this.f5107 = android.view.VelocityTracker.obtain();
        }
        this.f5107.addMovement(motionEvent);
        if (actionMasked == 0) {
            float x = motionEvent.getX();
            float y = motionEvent.getY();
            int pointerId = motionEvent.getPointerId(0);
            m5587(x, y, pointerId);
            android.view.View viewM5587 = m5586((int) x, (int) y);
            if (viewM5587 == this.f5101 && this.f5100 == 2) {
                m5603(viewM5587, pointerId);
            }
            int i = this.f5090[pointerId];
            int i2 = this.f5091;
            if ((i & i2) != 0) {
                this.f5092.m5615(i & i2, pointerId);
            }
        } else if (actionMasked == 1) {
            m5598();
        } else if (actionMasked != 2) {
            if (actionMasked == 3) {
                m5598();
            } else if (actionMasked == 5) {
                int pointerId2 = motionEvent.getPointerId(actionIndex);
                float x2 = motionEvent.getX(actionIndex);
                float y2 = motionEvent.getY(actionIndex);
                m5587(x2, y2, pointerId2);
                int i3 = this.f5100;
                if (i3 == 0) {
                    int i4 = this.f5090[pointerId2];
                    int i5 = this.f5091;
                    if ((i4 & i5) != 0) {
                        this.f5092.m5615(i4 & i5, pointerId2);
                    }
                } else if (i3 == 2 && (viewM5586 = m5586((int) x2, (int) y2)) == this.f5101) {
                    m5603(viewM5586, pointerId2);
                }
            } else if (actionMasked == 6) {
                m5583(motionEvent.getPointerId(actionIndex));
            }
        } else if (this.f5106 != null && this.f5111 != null) {
            int pointerCount = motionEvent.getPointerCount();
            for (int i6 = 0; i6 < pointerCount; i6++) {
                int pointerId3 = motionEvent.getPointerId(i6);
                if (m5588(pointerId3)) {
                    float x3 = motionEvent.getX(i6);
                    float y3 = motionEvent.getY(i6);
                    float f = x3 - this.f5106[pointerId3];
                    float f2 = y3 - this.f5111[pointerId3];
                    android.view.View viewM5588 = m5586((int) x3, (int) y3);
                    boolean z = viewM5588 != null && m5608(viewM5588, f, f2);
                    if (!z) {
                        m5609(f, f2, pointerId3);
                        if (this.f5100 != 1) {
                            break;
                        }
                    } else {
                        int left = viewM5588.getLeft();
                        int i7 = (int) f;
                        int iMo2848 = this.f5092.mo2848(viewM5588, left + i7, i7);
                        int top = viewM5588.getTop();
                        int i8 = (int) f2;
                        int iMo2847 = this.f5092.mo2847(viewM5588, top + i8, i8);
                        int iMo2850 = this.f5092.mo2850(viewM5588);
                        int iMo2949 = this.f5092.mo2949(viewM5588);
                        if ((iMo2850 == 0 || (iMo2850 > 0 && iMo2848 == left)) && (iMo2949 == 0 || (iMo2949 > 0 && iMo2847 == top))) {
                            break;
                        }
                        m5609(f, f2, pointerId3);
                        if (this.f5100 != 1 || (z && m5603(viewM5588, pointerId3))) {
                            break;
                        }
                    }
                }
            }
            m5600(motionEvent);
        }
        return this.f5100 == 1;
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public final int m5602(int i, int i2) {
        int i3 = i < this.f5104.getLeft() + this.f5093 ? 1 : 0;
        if (i2 < this.f5104.getTop() + this.f5093) {
            i3 |= 4;
        }
        if (i > this.f5104.getRight() - this.f5093) {
            i3 |= 2;
        }
        return i2 > this.f5104.getBottom() - this.f5093 ? i3 | 8 : i3;
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public boolean m5603(android.view.View view, int i) {
        if (view == this.f5101 && this.f5098 == i) {
            return true;
        }
        if (view == null || !this.f5092.mo2853(view, i)) {
            return false;
        }
        this.f5098 = i;
        m5593(view, i);
        return true;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final void m5604() {
        float[] fArr = this.f5106;
        if (fArr == null) {
            return;
        }
        java.util.Arrays.fill(fArr, 0.0f);
        java.util.Arrays.fill(this.f5111, 0.0f);
        java.util.Arrays.fill(this.f5099, 0.0f);
        java.util.Arrays.fill(this.f5103, 0.0f);
        java.util.Arrays.fill(this.f5090, 0);
        java.util.Arrays.fill(this.f5094, 0);
        java.util.Arrays.fill(this.f5109, 0);
        this.f5105 = 0;
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public int m5605() {
        return this.f5096;
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public boolean m5606(boolean z) {
        if (this.f5100 == 2) {
            boolean zComputeScrollOffset = this.f5108.computeScrollOffset();
            int currX = this.f5108.getCurrX();
            int currY = this.f5108.getCurrY();
            int left = currX - this.f5101.getLeft();
            int top = currY - this.f5101.getTop();
            if (left != 0) {
                p116.C2415.m8711(this.f5101, left);
            }
            if (top != 0) {
                p116.C2415.m8649(this.f5101, top);
            }
            if (left != 0 || top != 0) {
                this.f5092.mo2849(this.f5101, currX, currY, left, top);
            }
            if (zComputeScrollOffset && currX == this.f5108.getFinalX() && currY == this.f5108.getFinalY()) {
                this.f5108.abortAnimation();
                zComputeScrollOffset = false;
            }
            if (!zComputeScrollOffset) {
                if (z) {
                    this.f5104.post(this.f5097);
                } else {
                    m5610(0);
                }
            }
        }
        return this.f5100 == 2;
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public boolean m5607(int i, int i2) {
        if (this.f5102) {
            return m5599(i, i2, (int) this.f5107.getXVelocity(this.f5098), (int) this.f5107.getYVelocity(this.f5098));
        }
        throw new java.lang.IllegalStateException("Cannot settleCapturedViewAt outside of a call to Callback#onViewReleased");
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final boolean m5608(android.view.View view, float f, float f2) {
        if (view == null) {
            return false;
        }
        boolean z = this.f5092.mo2850(view) > 0;
        boolean z2 = this.f5092.mo2949(view) > 0;
        if (z && z2) {
            float f3 = (f * f) + (f2 * f2);
            int i = this.f5096;
            return f3 > ((float) (i * i));
        }
        if (z) {
            return java.lang.Math.abs(f) > ((float) this.f5096);
        }
        return z2 && java.lang.Math.abs(f2) > ((float) this.f5096);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v11 */
    /* JADX WARN: Type inference failed for: r0v12 */
    /* JADX WARN: Type inference failed for: r0v13 */
    /* JADX WARN: Type inference failed for: r0v14 */
    /* JADX WARN: Type inference failed for: r0v15 */
    /* JADX WARN: Type inference failed for: r0v16 */
    /* JADX WARN: Type inference failed for: r0v2 */
    /* JADX WARN: Type inference failed for: r0v3 */
    /* JADX WARN: Type inference failed for: r0v4, types: [int] */
    /* JADX WARN: Type inference failed for: r3v3, types: [ᓕ.ⰼ$ⰼ] */
    /* JADX WARN: Type inference failed for: r4v2 */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public final void m5609(float f, float f2, int i) {
        boolean zM5595 = m5595(f, f2, i, 1);
        ?? r0 = zM5595;
        if (m5595(f2, f, i, 4)) {
            r0 = (zM5595 ? 1 : 0) | 4;
        }
        ?? r1 = r0;
        if (m5595(f, f2, i, 2)) {
            r1 = (r0 == true ? 1 : 0) | 2;
        }
        ?? r2 = r1;
        if (m5595(f2, f, i, 8)) {
            r2 = (r1 == true ? 1 : 0) | 8;
        }
        if (r2 != 0) {
            int[] iArr = this.f5094;
            iArr[i] = (iArr[i] | r2) == true ? 1 : 0;
            this.f5092.m5617(r2, i);
        }
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public void m5610(int i) {
        this.f5104.removeCallbacks(this.f5097);
        if (this.f5100 != i) {
            this.f5100 = i;
            this.f5092.mo2852(i);
            if (this.f5100 == 0) {
                this.f5101 = null;
            }
        }
    }

    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public final void m5611(int i) {
        float[] fArr = this.f5106;
        if (fArr == null || fArr.length <= i) {
            int i2 = i + 1;
            float[] fArr2 = new float[i2];
            float[] fArr3 = new float[i2];
            float[] fArr4 = new float[i2];
            float[] fArr5 = new float[i2];
            int[] iArr = new int[i2];
            int[] iArr2 = new int[i2];
            int[] iArr3 = new int[i2];
            if (fArr != null) {
                java.lang.System.arraycopy(fArr, 0, fArr2, 0, fArr.length);
                float[] fArr6 = this.f5111;
                java.lang.System.arraycopy(fArr6, 0, fArr3, 0, fArr6.length);
                float[] fArr7 = this.f5099;
                java.lang.System.arraycopy(fArr7, 0, fArr4, 0, fArr7.length);
                float[] fArr8 = this.f5103;
                java.lang.System.arraycopy(fArr8, 0, fArr5, 0, fArr8.length);
                int[] iArr4 = this.f5090;
                java.lang.System.arraycopy(iArr4, 0, iArr, 0, iArr4.length);
                int[] iArr5 = this.f5094;
                java.lang.System.arraycopy(iArr5, 0, iArr2, 0, iArr5.length);
                int[] iArr6 = this.f5109;
                java.lang.System.arraycopy(iArr6, 0, iArr3, 0, iArr6.length);
            }
            this.f5106 = fArr2;
            this.f5111 = fArr3;
            this.f5099 = fArr4;
            this.f5103 = fArr5;
            this.f5090 = iArr;
            this.f5094 = iArr2;
            this.f5109 = iArr3;
        }
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public final int m5612(android.view.View view, int i, int i2, int i3, int i4) {
        float f;
        float f2;
        float f3;
        float f4;
        int iM5596 = m5596(i3, (int) this.f5095, (int) this.f5110);
        int iM5597 = m5596(i4, (int) this.f5095, (int) this.f5110);
        int iAbs = java.lang.Math.abs(i);
        int iAbs2 = java.lang.Math.abs(i2);
        int iAbs3 = java.lang.Math.abs(iM5596);
        int iAbs4 = java.lang.Math.abs(iM5597);
        int i5 = iAbs3 + iAbs4;
        int i6 = iAbs + iAbs2;
        if (iM5596 != 0) {
            f = iAbs3;
            f2 = i5;
        } else {
            f = iAbs;
            f2 = i6;
        }
        float f5 = f / f2;
        if (iM5597 != 0) {
            f3 = iAbs4;
            f4 = i5;
        } else {
            f3 = iAbs2;
            f4 = i6;
        }
        return (int) ((m5591(i, iM5596, this.f5092.mo2850(view)) * f5) + (m5591(i2, iM5597, this.f5092.mo2949(view)) * (f3 / f4)));
    }

    /* JADX INFO: renamed from: 䇄, reason: contains not printable characters */
    public final void m5613() {
        this.f5107.computeCurrentVelocity(1000, this.f5110);
        m5592(m5614(this.f5107.getXVelocity(this.f5098), this.f5095, this.f5110), m5614(this.f5107.getYVelocity(this.f5098), this.f5095, this.f5110));
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final float m5614(float f, float f2, float f3) {
        float fAbs = java.lang.Math.abs(f);
        if (fAbs < f2) {
            return 0.0f;
        }
        if (fAbs > f3) {
            return f > 0.0f ? f3 : -f3;
        }
        return f;
    }

    /* JADX INFO: renamed from: ᓕ.ⰼ$ⰼ, reason: contains not printable characters */
    public static abstract class AbstractC1183 {
        /* JADX INFO: renamed from: ᡋ */
        public abstract int mo2847(android.view.View view, int i, int i2);

        /* JADX INFO: renamed from: Ⲩ */
        public abstract int mo2848(android.view.View view, int i, int i2);

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public boolean m5618(int i) {
            return false;
        }

        /* JADX INFO: renamed from: 㭈 */
        public abstract void mo2849(android.view.View view, int i, int i2, int i3, int i4);

        /* JADX INFO: renamed from: 㷘 */
        public int mo2850(android.view.View view) {
            return 0;
        }

        /* JADX INFO: renamed from: 㿊 */
        public abstract void mo2851(android.view.View view, float f, float f2);

        /* JADX INFO: renamed from: 䅮 */
        public abstract void mo2852(int i);

        /* JADX INFO: renamed from: 䆛 */
        public abstract boolean mo2853(android.view.View view, int i);

        /* JADX INFO: renamed from: 䊌 */
        public int mo2949(android.view.View view) {
            return 0;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int m5616(int i) {
            return i;
        }

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public void m5615(int i, int i2) {
        }

        /* JADX INFO: renamed from: ᜩ */
        public void mo2845(android.view.View view, int i) {
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public void m5617(int i, int i2) {
        }
    }
}
