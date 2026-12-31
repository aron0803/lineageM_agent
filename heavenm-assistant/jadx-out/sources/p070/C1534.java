package p070;

/* JADX INFO: renamed from: Ὗ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1534 extends p070.AbstractC1565 {

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public int[] f8137 = new int[2];

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public boolean f8138 = false;

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public boolean f8139 = false;

    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public static final java.lang.String[] f8133 = {"android:changeBounds:bounds", "android:changeBounds:clip", "android:changeBounds:parent", "android:changeBounds:windowX", "android:changeBounds:windowY"};

    /* JADX INFO: renamed from: ࡗ, reason: contains not printable characters */
    public static final android.util.Property<android.graphics.drawable.Drawable, android.graphics.PointF> f8131 = new p070.C1534.C1537(android.graphics.PointF.class, "boundsOrigin");

    /* JADX INFO: renamed from: 䆺, reason: contains not printable characters */
    public static final android.util.Property<p070.C1534.C1542, android.graphics.PointF> f8136 = new p070.C1534.C1538(android.graphics.PointF.class, "topLeft");

    /* JADX INFO: renamed from: ܟ, reason: contains not printable characters */
    public static final android.util.Property<p070.C1534.C1542, android.graphics.PointF> f8130 = new p070.C1534.C1543(android.graphics.PointF.class, "bottomRight");

    /* JADX INFO: renamed from: 䂼, reason: contains not printable characters */
    public static final android.util.Property<android.view.View, android.graphics.PointF> f8135 = new p070.C1534.C1545(android.graphics.PointF.class, "bottomRight");

    /* JADX INFO: renamed from: ᨅ, reason: contains not printable characters */
    public static final android.util.Property<android.view.View, android.graphics.PointF> f8132 = new p070.C1534.C1539(android.graphics.PointF.class, "topLeft");

    /* JADX INFO: renamed from: 㻷, reason: contains not printable characters */
    public static final android.util.Property<android.view.View, android.graphics.PointF> f8134 = new p070.C1534.C1541(android.graphics.PointF.class, "position");

    /* JADX INFO: renamed from: ٵ, reason: contains not printable characters */
    public static p070.C1574 f8129 = new p070.C1574();

    /* JADX INFO: renamed from: Ὗ.ⰼ$Խ, reason: contains not printable characters */
    public class C1535 extends android.animation.AnimatorListenerAdapter {
        private p070.C1534.C1542 mViewBounds;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ p070.C1534.C1542 f8141;

        public C1535(p070.C1534.C1542 c1542) {
            this.f8141 = c1542;
            this.mViewBounds = c1542;
        }
    }

    /* JADX INFO: renamed from: Ὗ.ⰼ$ᜩ, reason: contains not printable characters */
    public class C1536 extends android.animation.AnimatorListenerAdapter {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f8143;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ android.graphics.Rect f8144;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final /* synthetic */ int f8145;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean f8146;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public final /* synthetic */ int f8147;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ int f8148;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final /* synthetic */ int f8149;

        public C1536(android.view.View view, android.graphics.Rect rect, int i, int i2, int i3, int i4) {
            this.f8143 = view;
            this.f8144 = rect;
            this.f8148 = i;
            this.f8149 = i2;
            this.f8145 = i3;
            this.f8147 = i4;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationCancel(android.animation.Animator animator) {
            this.f8146 = true;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            if (this.f8146) {
                return;
            }
            p116.C2415.m8701(this.f8143, this.f8144);
            p070.C1562.m6697(this.f8143, this.f8148, this.f8149, this.f8145, this.f8147);
        }
    }

    /* JADX INFO: renamed from: Ὗ.ⰼ$ᡋ, reason: contains not printable characters */
    public static class C1537 extends android.util.Property<android.graphics.drawable.Drawable, android.graphics.PointF> {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public android.graphics.Rect f8150;

        public C1537(java.lang.Class cls, java.lang.String str) {
            super(cls, str);
            this.f8150 = new android.graphics.Rect();
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void set(android.graphics.drawable.Drawable drawable, android.graphics.PointF pointF) {
            drawable.copyBounds(this.f8150);
            this.f8150.offsetTo(java.lang.Math.round(pointF.x), java.lang.Math.round(pointF.y));
            drawable.setBounds(this.f8150);
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public android.graphics.PointF get(android.graphics.drawable.Drawable drawable) {
            drawable.copyBounds(this.f8150);
            android.graphics.Rect rect = this.f8150;
            return new android.graphics.PointF(rect.left, rect.top);
        }
    }

    /* JADX INFO: renamed from: Ὗ.ⰼ$ⰼ, reason: contains not printable characters */
    public static class C1538 extends android.util.Property<p070.C1534.C1542, android.graphics.PointF> {
        public C1538(java.lang.Class cls, java.lang.String str) {
            super(cls, str);
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void set(p070.C1534.C1542 c1542, android.graphics.PointF pointF) {
            c1542.m6672(pointF);
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public android.graphics.PointF get(p070.C1534.C1542 c1542) {
            return null;
        }
    }

    /* JADX INFO: renamed from: Ὗ.ⰼ$ⱍ, reason: contains not printable characters */
    public static class C1539 extends android.util.Property<android.view.View, android.graphics.PointF> {
        public C1539(java.lang.Class cls, java.lang.String str) {
            super(cls, str);
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void set(android.view.View view, android.graphics.PointF pointF) {
            p070.C1562.m6697(view, java.lang.Math.round(pointF.x), java.lang.Math.round(pointF.y), view.getRight(), view.getBottom());
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public android.graphics.PointF get(android.view.View view) {
            return null;
        }
    }

    /* JADX INFO: renamed from: Ὗ.ⰼ$Ⲩ, reason: contains not printable characters */
    public class C1540 extends android.animation.AnimatorListenerAdapter {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.graphics.drawable.BitmapDrawable f8151;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f8152;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ android.view.ViewGroup f8153;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ float f8154;

        public C1540(android.view.ViewGroup viewGroup, android.graphics.drawable.BitmapDrawable bitmapDrawable, android.view.View view, float f) {
            this.f8153 = viewGroup;
            this.f8151 = bitmapDrawable;
            this.f8152 = view;
            this.f8154 = f;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            p070.C1562.m6695(this.f8153).mo6586(this.f8151);
            p070.C1562.m6699(this.f8152, this.f8154);
        }
    }

    /* JADX INFO: renamed from: Ὗ.ⰼ$㫗, reason: contains not printable characters */
    public static class C1541 extends android.util.Property<android.view.View, android.graphics.PointF> {
        public C1541(java.lang.Class cls, java.lang.String str) {
            super(cls, str);
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void set(android.view.View view, android.graphics.PointF pointF) {
            int iRound = java.lang.Math.round(pointF.x);
            int iRound2 = java.lang.Math.round(pointF.y);
            p070.C1562.m6697(view, iRound, iRound2, view.getWidth() + iRound, view.getHeight() + iRound2);
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public android.graphics.PointF get(android.view.View view) {
            return null;
        }
    }

    /* JADX INFO: renamed from: Ὗ.ⰼ$㭈, reason: contains not printable characters */
    public static class C1542 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f8156;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f8157;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public int f8158;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int f8159;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public int f8160;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f8161;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public android.view.View f8162;

        public C1542(android.view.View view) {
            this.f8162 = view;
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final void m6671() {
            p070.C1562.m6697(this.f8162, this.f8159, this.f8156, this.f8157, this.f8161);
            this.f8158 = 0;
            this.f8160 = 0;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void m6672(android.graphics.PointF pointF) {
            this.f8159 = java.lang.Math.round(pointF.x);
            this.f8156 = java.lang.Math.round(pointF.y);
            int i = this.f8158 + 1;
            this.f8158 = i;
            if (i == this.f8160) {
                m6671();
            }
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void m6673(android.graphics.PointF pointF) {
            this.f8157 = java.lang.Math.round(pointF.x);
            this.f8161 = java.lang.Math.round(pointF.y);
            int i = this.f8160 + 1;
            this.f8160 = i;
            if (this.f8158 == i) {
                m6671();
            }
        }
    }

    /* JADX INFO: renamed from: Ὗ.ⰼ$㷘, reason: contains not printable characters */
    public static class C1543 extends android.util.Property<p070.C1534.C1542, android.graphics.PointF> {
        public C1543(java.lang.Class cls, java.lang.String str) {
            super(cls, str);
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void set(p070.C1534.C1542 c1542, android.graphics.PointF pointF) {
            c1542.m6673(pointF);
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public android.graphics.PointF get(p070.C1534.C1542 c1542) {
            return null;
        }
    }

    /* JADX INFO: renamed from: Ὗ.ⰼ$䅮, reason: contains not printable characters */
    public class C1544 extends p070.C1575 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.ViewGroup f8163;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean f8165 = false;

        public C1544(android.view.ViewGroup viewGroup) {
            this.f8163 = viewGroup;
        }

        @Override // p070.C1575, p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: ᡋ */
        public void mo6632(p070.AbstractC1565 abstractC1565) {
            p070.C1522.m6643(this.f8163, true);
        }

        @Override // p070.C1575, p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: Ⲩ */
        public void mo6634(p070.AbstractC1565 abstractC1565) {
            p070.C1522.m6643(this.f8163, false);
            this.f8165 = true;
        }

        @Override // p070.C1575, p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: 㷘 */
        public void mo6636(p070.AbstractC1565 abstractC1565) {
            p070.C1522.m6643(this.f8163, false);
        }

        @Override // p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: 䊌 */
        public void mo6621(p070.AbstractC1565 abstractC1565) {
            if (!this.f8165) {
                p070.C1522.m6643(this.f8163, false);
            }
            abstractC1565.mo6591(this);
        }
    }

    /* JADX INFO: renamed from: Ὗ.ⰼ$䊌, reason: contains not printable characters */
    public static class C1545 extends android.util.Property<android.view.View, android.graphics.PointF> {
        public C1545(java.lang.Class cls, java.lang.String str) {
            super(cls, str);
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void set(android.view.View view, android.graphics.PointF pointF) {
            p070.C1562.m6697(view, view.getLeft(), view.getTop(), java.lang.Math.round(pointF.x), java.lang.Math.round(pointF.y));
        }

        @Override // android.util.Property
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public android.graphics.PointF get(android.view.View view) {
            return null;
        }
    }

    /* JADX INFO: renamed from: ࠇ, reason: contains not printable characters */
    public final boolean m6661(android.view.View view, android.view.View view2) {
        if (!this.f8139) {
            return true;
        }
        p070.C1549 c1549M6729 = m6729(view, true);
        if (c1549M6729 == null) {
            return view == view2;
        }
        return view2 == c1549M6729.f8166;
    }

    /* JADX INFO: renamed from: མ, reason: contains not printable characters */
    public final void m6662(p070.C1549 c1549) {
        android.view.View view = c1549.f8166;
        if (!p116.C2415.m8656(view) && view.getWidth() == 0 && view.getHeight() == 0) {
            return;
        }
        c1549.f8168.put("android:changeBounds:bounds", new android.graphics.Rect(view.getLeft(), view.getTop(), view.getRight(), view.getBottom()));
        c1549.f8168.put("android:changeBounds:parent", c1549.f8166.getParent());
        if (this.f8139) {
            c1549.f8166.getLocationInWindow(this.f8137);
            c1549.f8168.put("android:changeBounds:windowX", java.lang.Integer.valueOf(this.f8137[0]));
            c1549.f8168.put("android:changeBounds:windowY", java.lang.Integer.valueOf(this.f8137[1]));
        }
        if (this.f8138) {
            c1549.f8168.put("android:changeBounds:clip", p116.C2415.m8658(view));
        }
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: ᔫ */
    public android.animation.Animator mo6626(android.view.ViewGroup viewGroup, p070.C1549 c1549, p070.C1549 c15410) {
        android.animation.Animator animator;
        int i;
        int i2;
        android.graphics.Rect rect;
        android.view.View view;
        android.animation.ObjectAnimator objectAnimator;
        android.animation.Animator animatorM6638;
        if (c1549 == null || c15410 == null) {
            return null;
        }
        java.util.Map<java.lang.String, java.lang.Object> map = c1549.f8168;
        java.util.Map<java.lang.String, java.lang.Object> map2 = c15410.f8168;
        android.view.ViewGroup viewGroup2 = (android.view.ViewGroup) map.get("android:changeBounds:parent");
        android.view.ViewGroup viewGroup3 = (android.view.ViewGroup) map2.get("android:changeBounds:parent");
        if (viewGroup2 == null || viewGroup3 == null) {
            return null;
        }
        android.view.View view2 = c15410.f8166;
        if (m6661(viewGroup2, viewGroup3)) {
            android.graphics.Rect rect2 = (android.graphics.Rect) c1549.f8168.get("android:changeBounds:bounds");
            android.graphics.Rect rect3 = (android.graphics.Rect) c15410.f8168.get("android:changeBounds:bounds");
            int i3 = rect2.left;
            int i4 = rect3.left;
            int i5 = rect2.top;
            int i6 = rect3.top;
            int i7 = rect2.right;
            int i8 = rect3.right;
            int i9 = rect2.bottom;
            int i10 = rect3.bottom;
            int i11 = i7 - i3;
            animator = null;
            int i12 = i9 - i5;
            int i13 = i8 - i4;
            int i14 = i10 - i6;
            android.graphics.Rect rect4 = (android.graphics.Rect) c1549.f8168.get("android:changeBounds:clip");
            android.graphics.Rect rect5 = (android.graphics.Rect) c15410.f8168.get("android:changeBounds:clip");
            if ((i11 == 0 || i12 == 0) && (i13 == 0 || i14 == 0)) {
                i = 0;
            } else {
                i = (i3 == i4 && i5 == i6) ? 0 : 1;
                if (i7 != i8 || i9 != i10) {
                    i++;
                }
            }
            if ((rect4 != null && !rect4.equals(rect5)) || (rect4 == null && rect5 != null)) {
                i++;
            }
            if (i > 0) {
                if (this.f8138) {
                    p070.C1562.m6697(view2, i3, i5, java.lang.Math.max(i11, i13) + i3, java.lang.Math.max(i12, i14) + i5);
                    android.animation.ObjectAnimator objectAnimatorM6678 = (i3 == i4 && i5 == i6) ? null : p070.C1546.m6678(view2, f8134, m6723().mo6686(i3, i5, i4, i6));
                    if (rect4 == null) {
                        i2 = 0;
                        rect = new android.graphics.Rect(0, 0, i11, i12);
                    } else {
                        i2 = 0;
                        rect = rect4;
                    }
                    android.graphics.Rect rect6 = rect5 == null ? new android.graphics.Rect(i2, i2, i13, i14) : rect5;
                    if (rect.equals(rect6)) {
                        view = view2;
                        objectAnimator = null;
                    } else {
                        p116.C2415.m8701(view2, rect);
                        android.animation.ObjectAnimator objectAnimatorOfObject = android.animation.ObjectAnimator.ofObject(view2, "clipBounds", f8129, rect, rect6);
                        view = view2;
                        objectAnimatorOfObject.addListener(new p070.C1534.C1536(view2, rect5, i4, i6, i8, i10));
                        objectAnimator = objectAnimatorOfObject;
                    }
                    animatorM6638 = p070.C1519.m6638(objectAnimatorM6678, objectAnimator);
                } else {
                    p070.C1562.m6697(view2, i3, i5, i7, i9);
                    if (i != 2) {
                        animatorM6638 = (i3 == i4 && i5 == i6) ? p070.C1546.m6678(view2, f8135, m6723().mo6686(i7, i9, i8, i10)) : p070.C1546.m6678(view2, f8132, m6723().mo6686(i3, i5, i4, i6));
                    } else if (i11 == i13 && i12 == i14) {
                        animatorM6638 = p070.C1546.m6678(view2, f8134, m6723().mo6686(i3, i5, i4, i6));
                    } else {
                        p070.C1534.C1542 c1542 = new p070.C1534.C1542(view2);
                        android.animation.ObjectAnimator objectAnimatorM6679 = p070.C1546.m6678(c1542, f8136, m6723().mo6686(i3, i5, i4, i6));
                        android.animation.ObjectAnimator objectAnimatorM66710 = p070.C1546.m6678(c1542, f8130, m6723().mo6686(i7, i9, i8, i10));
                        android.animation.AnimatorSet animatorSet = new android.animation.AnimatorSet();
                        animatorSet.playTogether(objectAnimatorM6679, objectAnimatorM66710);
                        animatorSet.addListener(new p070.C1534.C1535(c1542));
                        animatorM6638 = animatorSet;
                    }
                    view = view2;
                }
                if (view.getParent() instanceof android.view.ViewGroup) {
                    android.view.ViewGroup viewGroup4 = (android.view.ViewGroup) view.getParent();
                    p070.C1522.m6643(viewGroup4, true);
                    mo6605(new p070.C1534.C1544(viewGroup4));
                }
                return animatorM6638;
            }
        } else {
            animator = null;
            int iIntValue = ((java.lang.Integer) c1549.f8168.get("android:changeBounds:windowX")).intValue();
            int iIntValue2 = ((java.lang.Integer) c1549.f8168.get("android:changeBounds:windowY")).intValue();
            int iIntValue3 = ((java.lang.Integer) c15410.f8168.get("android:changeBounds:windowX")).intValue();
            int iIntValue4 = ((java.lang.Integer) c15410.f8168.get("android:changeBounds:windowY")).intValue();
            if (iIntValue != iIntValue3 || iIntValue2 != iIntValue4) {
                viewGroup.getLocationInWindow(this.f8137);
                android.graphics.Bitmap bitmapCreateBitmap = android.graphics.Bitmap.createBitmap(view2.getWidth(), view2.getHeight(), android.graphics.Bitmap.Config.ARGB_8888);
                view2.draw(new android.graphics.Canvas(bitmapCreateBitmap));
                android.graphics.drawable.BitmapDrawable bitmapDrawable = new android.graphics.drawable.BitmapDrawable(bitmapCreateBitmap);
                float fM6696 = p070.C1562.m6696(view2);
                p070.C1562.m6699(view2, 0.0f);
                p070.C1562.m6695(viewGroup).mo6585(bitmapDrawable);
                p070.AbstractC1555 abstractC1555M6723 = m6723();
                int[] iArr = this.f8137;
                int i15 = iArr[0];
                int i16 = iArr[1];
                android.animation.ObjectAnimator objectAnimatorOfPropertyValuesHolder = android.animation.ObjectAnimator.ofPropertyValuesHolder(bitmapDrawable, p070.C1510.m6587(f8131, abstractC1555M6723.mo6686(iIntValue - i15, iIntValue2 - i16, iIntValue3 - i15, iIntValue4 - i16)));
                objectAnimatorOfPropertyValuesHolder.addListener(new p070.C1534.C1540(viewGroup, bitmapDrawable, view2, fM6696));
                return objectAnimatorOfPropertyValuesHolder;
            }
        }
        return animator;
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: 㫗 */
    public void mo6611(p070.C1549 c1549) {
        m6662(c1549);
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: 㭈 */
    public void mo6612(p070.C1549 c1549) {
        m6662(c1549);
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: 䀻 */
    public java.lang.String[] mo6630() {
        return f8133;
    }
}
