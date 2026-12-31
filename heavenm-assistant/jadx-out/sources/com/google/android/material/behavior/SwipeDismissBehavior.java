package com.google.android.material.behavior;

/* JADX INFO: loaded from: classes.dex */
public class SwipeDismissBehavior<V extends android.view.View> extends androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165<V> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public boolean f2513;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p036.C1181 f2516;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public boolean f2518;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public float f2514 = 0.0f;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int f2519 = 2;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public float f2515 = 0.5f;

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public float f2517 = 0.0f;

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public float f2511 = 0.5f;

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public final p036.C1181.AbstractC1183 f2512 = new com.google.android.material.behavior.SwipeDismissBehavior.C0573();

    /* JADX INFO: renamed from: com.google.android.material.behavior.SwipeDismissBehavior$ᡋ, reason: contains not printable characters */
    public class C0571 implements p098.InterfaceC2032 {
        public C0571() {
        }

        @Override // p098.InterfaceC2032
        /* JADX INFO: renamed from: Ⲩ */
        public boolean mo2813(android.view.View view, p098.InterfaceC2032.AbstractC2037 abstractC2037) {
            if (!com.google.android.material.behavior.SwipeDismissBehavior.this.mo2844(view)) {
                return false;
            }
            boolean z = p116.C2415.m8647(view) == 1;
            int i = com.google.android.material.behavior.SwipeDismissBehavior.this.f2519;
            p116.C2415.m8711(view, (!(i == 0 && z) && (i != 1 || z)) ? view.getWidth() : -view.getWidth());
            view.setAlpha(0.0f);
            com.google.android.material.behavior.SwipeDismissBehavior.this.getClass();
            return true;
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.behavior.SwipeDismissBehavior$ⰼ, reason: contains not printable characters */
    public class RunnableC0572 implements java.lang.Runnable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final android.view.View f2521;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final boolean f2522;

        public RunnableC0572(android.view.View view, boolean z) {
            this.f2521 = view;
            this.f2522 = z;
        }

        @Override // java.lang.Runnable
        public void run() {
            p036.C1181 c1181 = com.google.android.material.behavior.SwipeDismissBehavior.this.f2516;
            if (c1181 != null && c1181.m5606(true)) {
                p116.C2415.m8700(this.f2521, this);
            } else if (this.f2522) {
                com.google.android.material.behavior.SwipeDismissBehavior.this.getClass();
            }
        }
    }

    /* JADX INFO: renamed from: com.google.android.material.behavior.SwipeDismissBehavior$Ⲩ, reason: contains not printable characters */
    public class C0573 extends p036.C1181.AbstractC1183 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int f2524 = -1;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int f2526;

        public C0573() {
        }

        @Override // p036.C1181.AbstractC1183
        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public void mo2845(android.view.View view, int i) {
            this.f2524 = i;
            this.f2526 = view.getLeft();
            android.view.ViewParent parent = view.getParent();
            if (parent != null) {
                parent.requestDisallowInterceptTouchEvent(true);
            }
        }

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public final boolean m2846(android.view.View view, float f) {
            if (f == 0.0f) {
                return java.lang.Math.abs(view.getLeft() - this.f2526) >= java.lang.Math.round(((float) view.getWidth()) * com.google.android.material.behavior.SwipeDismissBehavior.this.f2515);
            }
            boolean z = p116.C2415.m8647(view) == 1;
            int i = com.google.android.material.behavior.SwipeDismissBehavior.this.f2519;
            if (i == 2) {
                return true;
            }
            if (i == 0) {
                if (z) {
                    return f < 0.0f;
                }
                return f > 0.0f;
            }
            if (i == 1) {
                if (z) {
                    return f > 0.0f;
                }
                if (f < 0.0f) {
                    return true;
                }
            }
            return false;
        }

        @Override // p036.C1181.AbstractC1183
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public int mo2847(android.view.View view, int i, int i2) {
            return view.getTop();
        }

        @Override // p036.C1181.AbstractC1183
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public int mo2848(android.view.View view, int i, int i2) {
            int width;
            int width2;
            int width3;
            boolean z = p116.C2415.m8647(view) == 1;
            int i3 = com.google.android.material.behavior.SwipeDismissBehavior.this.f2519;
            if (i3 == 0) {
                if (z) {
                    width = this.f2526 - view.getWidth();
                    width2 = this.f2526;
                } else {
                    width = this.f2526;
                    width3 = view.getWidth();
                    width2 = width3 + width;
                }
            } else if (i3 != 1) {
                width = this.f2526 - view.getWidth();
                width2 = view.getWidth() + this.f2526;
            } else if (z) {
                width = this.f2526;
                width3 = view.getWidth();
                width2 = width3 + width;
            } else {
                width = this.f2526 - view.getWidth();
                width2 = this.f2526;
            }
            return com.google.android.material.behavior.SwipeDismissBehavior.m2836(width, i, width2);
        }

        @Override // p036.C1181.AbstractC1183
        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public void mo2849(android.view.View view, int i, int i2, int i3, int i4) {
            float width = this.f2526 + (view.getWidth() * com.google.android.material.behavior.SwipeDismissBehavior.this.f2517);
            float width2 = this.f2526 + (view.getWidth() * com.google.android.material.behavior.SwipeDismissBehavior.this.f2511);
            float f = i;
            if (f <= width) {
                view.setAlpha(1.0f);
            } else if (f >= width2) {
                view.setAlpha(0.0f);
            } else {
                view.setAlpha(com.google.android.material.behavior.SwipeDismissBehavior.m2838(0.0f, 1.0f - com.google.android.material.behavior.SwipeDismissBehavior.m2837(width, width2, f), 1.0f));
            }
        }

        @Override // p036.C1181.AbstractC1183
        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public int mo2850(android.view.View view) {
            return view.getWidth();
        }

        @Override // p036.C1181.AbstractC1183
        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public void mo2851(android.view.View view, float f, float f2) {
            int i;
            boolean z;
            this.f2524 = -1;
            int width = view.getWidth();
            if (m2846(view, f)) {
                int left = view.getLeft();
                int i2 = this.f2526;
                i = left < i2 ? i2 - width : i2 + width;
                z = true;
            } else {
                i = this.f2526;
                z = false;
            }
            if (com.google.android.material.behavior.SwipeDismissBehavior.this.f2516.m5607(i, view.getTop())) {
                p116.C2415.m8700(view, new com.google.android.material.behavior.SwipeDismissBehavior.RunnableC0572(view, z));
            } else if (z) {
                com.google.android.material.behavior.SwipeDismissBehavior.this.getClass();
            }
        }

        @Override // p036.C1181.AbstractC1183
        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public void mo2852(int i) {
            com.google.android.material.behavior.SwipeDismissBehavior.this.getClass();
        }

        @Override // p036.C1181.AbstractC1183
        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public boolean mo2853(android.view.View view, int i) {
            int i2 = this.f2524;
            return (i2 == -1 || i2 == i) && com.google.android.material.behavior.SwipeDismissBehavior.this.mo2844(view);
        }
    }

    /* JADX INFO: renamed from: 㙼, reason: contains not printable characters */
    public static int m2836(int i, int i2, int i3) {
        return java.lang.Math.min(java.lang.Math.max(i, i2), i3);
    }

    /* JADX INFO: renamed from: 㨒, reason: contains not printable characters */
    public static float m2837(float f, float f2, float f3) {
        return (f3 - f) / (f2 - f);
    }

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public static float m2838(float f, float f2, float f3) {
        return java.lang.Math.min(java.lang.Math.max(f, f2), f3);
    }

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public void m2839(float f) {
        this.f2517 = m2838(0.0f, f, 1.0f);
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public void m2840(int i) {
        this.f2519 = i;
    }

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public final void m2841(android.view.ViewGroup viewGroup) {
        if (this.f2516 == null) {
            this.f2516 = this.f2518 ? p036.C1181.m5580(viewGroup, this.f2514, this.f2512) : p036.C1181.m5581(viewGroup, this.f2512);
        }
    }

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public void m2842(float f) {
        this.f2511 = m2838(0.0f, f, 1.0f);
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 㔋 */
    public boolean mo726(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.MotionEvent motionEvent) {
        p036.C1181 c1181 = this.f2516;
        if (c1181 == null) {
            return false;
        }
        c1181.m5582(motionEvent);
        return true;
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public final void m2843(android.view.View view) {
        p116.C2415.m8659(view, 1048576);
        if (mo2844(view)) {
            p116.C2415.m8712(view, p098.C2044.C2047.f9759, null, new com.google.android.material.behavior.SwipeDismissBehavior.C0571());
        }
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 㭈 */
    public boolean mo730(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, android.view.MotionEvent motionEvent) {
        boolean zM698 = this.f2513;
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            zM698 = coordinatorLayout.m698(v, (int) motionEvent.getX(), (int) motionEvent.getY());
            this.f2513 = zM698;
        } else if (actionMasked == 1 || actionMasked == 3) {
            this.f2513 = false;
        }
        if (!zM698) {
            return false;
        }
        m2841(coordinatorLayout);
        return this.f2516.m5601(motionEvent);
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.AbstractC0165
    /* JADX INFO: renamed from: 㿊 */
    public boolean mo733(androidx.coordinatorlayout.widget.CoordinatorLayout coordinatorLayout, V v, int i) {
        boolean zMo733 = super.mo733(coordinatorLayout, v, i);
        if (p116.C2415.m8689(v) == 0) {
            p116.C2415.m8654(v, 1);
            m2843(v);
        }
        return zMo733;
    }

    /* JADX INFO: renamed from: 䀻, reason: contains not printable characters */
    public boolean mo2844(android.view.View view) {
        return true;
    }
}
