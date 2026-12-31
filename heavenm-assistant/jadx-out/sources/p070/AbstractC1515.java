package p070;

/* JADX INFO: renamed from: Ὗ.ࡗ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC1515 extends p070.AbstractC1565 {

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public static final java.lang.String[] f8092 = {"android:visibility:visibility", "android:visibility:parent"};

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public int f8093 = 3;

    /* JADX INFO: renamed from: Ὗ.ࡗ$ⰼ, reason: contains not printable characters */
    public static class C1517 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public boolean f8100;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public int f8101;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public android.view.ViewGroup f8102;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public boolean f8103;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int f8104;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public android.view.ViewGroup f8105;
    }

    /* JADX INFO: renamed from: Ὗ.ࡗ$Ⲩ, reason: contains not printable characters */
    public class C1518 extends p070.C1575 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f8106;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final /* synthetic */ android.view.View f8107;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ android.view.ViewGroup f8108;

        public C1518(android.view.ViewGroup viewGroup, android.view.View view, android.view.View view2) {
            this.f8108 = viewGroup;
            this.f8106 = view;
            this.f8107 = view2;
        }

        @Override // p070.C1575, p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: ᡋ */
        public void mo6632(p070.AbstractC1565 abstractC1565) {
            if (this.f8106.getParent() == null) {
                p070.C1522.m6644(this.f8108).mo6656(this.f8106);
            } else {
                p070.AbstractC1515.this.m6722();
            }
        }

        @Override // p070.C1575, p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: 㷘 */
        public void mo6636(p070.AbstractC1565 abstractC1565) {
            p070.C1522.m6644(this.f8108).mo6655(this.f8106);
        }

        @Override // p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: 䊌 */
        public void mo6621(p070.AbstractC1565 abstractC1565) {
            this.f8107.setTag(p070.C1526.f8118, null);
            p070.C1522.m6644(this.f8108).mo6655(this.f8106);
            abstractC1565.mo6591(this);
        }
    }

    /* JADX INFO: renamed from: མ, reason: contains not printable characters */
    private void m6622(p070.C1549 c1549) {
        c1549.f8168.put("android:visibility:visibility", java.lang.Integer.valueOf(c1549.f8166.getVisibility()));
        c1549.f8168.put("android:visibility:parent", c1549.f8166.getParent());
        int[] iArr = new int[2];
        c1549.f8166.getLocationOnScreen(iArr);
        c1549.f8168.put("android:visibility:screenLocation", iArr);
    }

    /* JADX INFO: renamed from: ڙ, reason: contains not printable characters */
    public void m6623(int i) {
        if ((i & (-4)) != 0) {
            throw new java.lang.IllegalArgumentException("Only MODE_IN and MODE_OUT flags are allowed");
        }
        this.f8093 = i;
    }

    /* JADX INFO: renamed from: ࠇ, reason: contains not printable characters */
    public final p070.AbstractC1515.C1517 m6624(p070.C1549 c1549, p070.C1549 c15410) {
        p070.AbstractC1515.C1517 c1517 = new p070.AbstractC1515.C1517();
        c1517.f8103 = false;
        c1517.f8100 = false;
        if (c1549 == null || !c1549.f8168.containsKey("android:visibility:visibility")) {
            c1517.f8101 = -1;
            c1517.f8105 = null;
        } else {
            c1517.f8101 = ((java.lang.Integer) c1549.f8168.get("android:visibility:visibility")).intValue();
            c1517.f8105 = (android.view.ViewGroup) c1549.f8168.get("android:visibility:parent");
        }
        if (c15410 == null || !c15410.f8168.containsKey("android:visibility:visibility")) {
            c1517.f8104 = -1;
            c1517.f8102 = null;
        } else {
            c1517.f8104 = ((java.lang.Integer) c15410.f8168.get("android:visibility:visibility")).intValue();
            c1517.f8102 = (android.view.ViewGroup) c15410.f8168.get("android:visibility:parent");
        }
        if (c1549 != null && c15410 != null) {
            int i = c1517.f8101;
            int i2 = c1517.f8104;
            if (i != i2 || c1517.f8105 != c1517.f8102) {
                if (i != i2) {
                    if (i == 0) {
                        c1517.f8100 = false;
                        c1517.f8103 = true;
                        return c1517;
                    }
                    if (i2 == 0) {
                        c1517.f8100 = true;
                        c1517.f8103 = true;
                        return c1517;
                    }
                } else {
                    if (c1517.f8102 == null) {
                        c1517.f8100 = false;
                        c1517.f8103 = true;
                        return c1517;
                    }
                    if (c1517.f8105 == null) {
                        c1517.f8100 = true;
                        c1517.f8103 = true;
                        return c1517;
                    }
                }
            }
        } else {
            if (c1549 == null && c1517.f8104 == 0) {
                c1517.f8100 = true;
                c1517.f8103 = true;
                return c1517;
            }
            if (c15410 == null && c1517.f8101 == 0) {
                c1517.f8100 = false;
                c1517.f8103 = true;
            }
        }
        return c1517;
    }

    /* JADX INFO: renamed from: ᑯ, reason: contains not printable characters */
    public abstract android.animation.Animator mo6625(android.view.ViewGroup viewGroup, android.view.View view, p070.C1549 c1549, p070.C1549 c15410);

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public android.animation.Animator mo6626(android.view.ViewGroup viewGroup, p070.C1549 c1549, p070.C1549 c15410) {
        p070.AbstractC1515.C1517 c1517M6624 = m6624(c1549, c15410);
        if (!c1517M6624.f8103) {
            return null;
        }
        if (c1517M6624.f8105 == null && c1517M6624.f8102 == null) {
            return null;
        }
        return c1517M6624.f8100 ? m6631(viewGroup, c1549, c1517M6624.f8101, c15410, c1517M6624.f8104) : m6628(viewGroup, c1549, c1517M6624.f8101, c15410, c1517M6624.f8104);
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public boolean mo6627(p070.C1549 c1549, p070.C1549 c15410) {
        if (c1549 == null && c15410 == null) {
            return false;
        }
        if (c1549 != null && c15410 != null && c15410.f8168.containsKey("android:visibility:visibility") != c1549.f8168.containsKey("android:visibility:visibility")) {
            return false;
        }
        p070.AbstractC1515.C1517 c1517M6624 = m6624(c1549, c15410);
        return c1517M6624.f8103 && (c1517M6624.f8101 == 0 || c1517M6624.f8104 == 0);
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0036  */
    /* JADX INFO: renamed from: 㡅, reason: contains not printable characters */
    public android.animation.Animator m6628(android.view.ViewGroup viewGroup, p070.C1549 c1549, int i, p070.C1549 c15410, int i2) {
        android.view.View view;
        boolean z;
        android.view.View view2;
        boolean z2;
        if ((this.f8093 & 2) != 2 || c1549 == null) {
            return null;
        }
        android.view.View view3 = c1549.f8166;
        android.view.View viewM6639 = c15410 != null ? c15410.f8166 : null;
        int i3 = p070.C1526.f8118;
        android.view.View view4 = (android.view.View) view3.getTag(i3);
        if (view4 != null) {
            view2 = null;
            z2 = true;
        } else {
            if (viewM6639 == null || viewM6639.getParent() == null) {
                if (viewM6639 != null) {
                    view = null;
                    z = false;
                } else {
                    viewM6639 = null;
                    view = null;
                    z = true;
                }
            } else if (i2 == 4 || view3 == viewM6639) {
                view = viewM6639;
                z = false;
                viewM6639 = null;
            } else {
                viewM6639 = null;
                view = null;
                z = true;
            }
            if (z) {
                if (view3.getParent() != null) {
                    if (view3.getParent() instanceof android.view.View) {
                        android.view.View view5 = (android.view.View) view3.getParent();
                        if (m6624(m6730(view5, true), m6729(view5, true)).f8103) {
                            int id = view5.getId();
                            if (view5.getParent() != null || id == -1 || viewGroup.findViewById(id) == null || !this.f8192) {
                            }
                        } else {
                            viewM6639 = p070.C1519.m6639(viewGroup, view3, view5);
                        }
                    }
                    android.view.View view6 = view;
                    view4 = viewM6639;
                    view2 = view6;
                    z2 = false;
                }
                view2 = view;
                z2 = false;
                view4 = view3;
            } else {
                android.view.View view7 = view;
                view4 = viewM6639;
                view2 = view7;
                z2 = false;
            }
        }
        if (view4 == null) {
            if (view2 == null) {
                return null;
            }
            int visibility = view2.getVisibility();
            p070.C1562.m6693(view2, 0);
            android.animation.Animator animatorMo6625 = mo6625(viewGroup, view2, c1549, c15410);
            if (animatorMo6625 == null) {
                p070.C1562.m6693(view2, visibility);
                return animatorMo6625;
            }
            p070.AbstractC1515.C1516 c1516 = new p070.AbstractC1515.C1516(view2, i2, true);
            animatorMo6625.addListener(c1516);
            p070.C1548.m6682(animatorMo6625, c1516);
            mo6605(c1516);
            return animatorMo6625;
        }
        if (!z2) {
            int[] iArr = (int[]) c1549.f8168.get("android:visibility:screenLocation");
            int i4 = iArr[0];
            int i5 = iArr[1];
            int[] iArr2 = new int[2];
            viewGroup.getLocationOnScreen(iArr2);
            view4.offsetLeftAndRight((i4 - iArr2[0]) - view4.getLeft());
            view4.offsetTopAndBottom((i5 - iArr2[1]) - view4.getTop());
            p070.C1522.m6644(viewGroup).mo6656(view4);
        }
        android.animation.Animator animatorMo6626 = mo6625(viewGroup, view4, c1549, c15410);
        if (!z2) {
            if (animatorMo6626 == null) {
                p070.C1522.m6644(viewGroup).mo6655(view4);
                return animatorMo6626;
            }
            view3.setTag(i3, view4);
            mo6605(new p070.AbstractC1515.C1518(viewGroup, view4, view3));
        }
        return animatorMo6626;
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: 㫗 */
    public void mo6611(p070.C1549 c1549) {
        m6622(c1549);
    }

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: 㭈 */
    public void mo6612(p070.C1549 c1549) {
        m6622(c1549);
    }

    /* JADX INFO: renamed from: 㾪, reason: contains not printable characters */
    public abstract android.animation.Animator mo6629(android.view.ViewGroup viewGroup, android.view.View view, p070.C1549 c1549, p070.C1549 c15410);

    @Override // p070.AbstractC1565
    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public java.lang.String[] mo6630() {
        return f8092;
    }

    /* JADX INFO: renamed from: 䆚, reason: contains not printable characters */
    public android.animation.Animator m6631(android.view.ViewGroup viewGroup, p070.C1549 c1549, int i, p070.C1549 c15410, int i2) {
        if ((this.f8093 & 1) != 1 || c15410 == null) {
            return null;
        }
        if (c1549 == null) {
            android.view.View view = (android.view.View) c15410.f8166.getParent();
            if (m6624(m6729(view, false), m6730(view, false)).f8103) {
                return null;
            }
        }
        return mo6629(viewGroup, c15410.f8166, c1549, c15410);
    }

    /* JADX INFO: renamed from: Ὗ.ࡗ$ᡋ, reason: contains not printable characters */
    public static class C1516 extends android.animation.AnimatorListenerAdapter implements p070.AbstractC1565.InterfaceC1568 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final int f8094;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final android.view.ViewGroup f8095;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public boolean f8096 = false;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.view.View f8097;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final boolean f8098;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public boolean f8099;

        public C1516(android.view.View view, int i, boolean z) {
            this.f8097 = view;
            this.f8094 = i;
            this.f8095 = (android.view.ViewGroup) view.getParent();
            this.f8098 = z;
            m6635(true);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationCancel(android.animation.Animator animator) {
            this.f8096 = true;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(android.animation.Animator animator) {
            m6633();
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorPauseListener
        public void onAnimationPause(android.animation.Animator animator) {
            if (this.f8096) {
                return;
            }
            p070.C1562.m6693(this.f8097, this.f8094);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorPauseListener
        public void onAnimationResume(android.animation.Animator animator) {
            if (this.f8096) {
                return;
            }
            p070.C1562.m6693(this.f8097, 0);
        }

        @Override // p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void mo6632(p070.AbstractC1565 abstractC1565) {
            m6635(true);
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final void m6633() {
            if (!this.f8096) {
                p070.C1562.m6693(this.f8097, this.f8094);
                android.view.ViewGroup viewGroup = this.f8095;
                if (viewGroup != null) {
                    viewGroup.invalidate();
                }
            }
            m6635(false);
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public final void m6635(boolean z) {
            android.view.ViewGroup viewGroup;
            if (!this.f8098 || this.f8099 == z || (viewGroup = this.f8095) == null) {
                return;
            }
            this.f8099 = z;
            p070.C1522.m6643(viewGroup, z);
        }

        @Override // p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public void mo6636(p070.AbstractC1565 abstractC1565) {
            m6635(false);
        }

        @Override // p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: 䊌 */
        public void mo6621(p070.AbstractC1565 abstractC1565) {
            m6633();
            abstractC1565.mo6591(this);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationRepeat(android.animation.Animator animator) {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(android.animation.Animator animator) {
        }

        @Override // p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: ⰼ */
        public void mo6620(p070.AbstractC1565 abstractC1565) {
        }

        @Override // p070.AbstractC1565.InterfaceC1568
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo6634(p070.AbstractC1565 abstractC1565) {
        }
    }
}
