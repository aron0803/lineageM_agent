package p116;

/* JADX INFO: renamed from: 㳪.Ḙ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2443 {
    @java.lang.Deprecated
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static boolean m8886(android.view.ViewParent viewParent, android.view.View view, android.view.accessibility.AccessibilityEvent accessibilityEvent) {
        return viewParent.requestSendAccessibilityEvent(view, accessibilityEvent);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static boolean m8887(android.view.ViewParent viewParent, android.view.View view, float f, float f2) {
        try {
            return viewParent.onNestedPreFling(view, f, f2);
        } catch (java.lang.AbstractMethodError unused) {
            java.util.Objects.toString(viewParent);
            return false;
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static void m8888(android.view.ViewParent viewParent, android.view.View view, int i, int i2, int[] iArr, int i3) {
        if (viewParent instanceof p116.InterfaceC2398) {
            ((p116.InterfaceC2398) viewParent).mo426(view, i, i2, iArr, i3);
        } else if (i3 == 0) {
            try {
                viewParent.onNestedPreScroll(view, i, i2, iArr);
            } catch (java.lang.AbstractMethodError unused) {
                java.util.Objects.toString(viewParent);
            }
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static boolean m8889(android.view.ViewParent viewParent, android.view.View view, android.view.View view2, int i, int i2) {
        if (viewParent instanceof p116.InterfaceC2398) {
            return ((p116.InterfaceC2398) viewParent).mo408(view, view2, i, i2);
        }
        if (i2 != 0) {
            return false;
        }
        try {
            return viewParent.onStartNestedScroll(view, view2, i);
        } catch (java.lang.AbstractMethodError unused) {
            java.util.Objects.toString(viewParent);
            return false;
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static boolean m8890(android.view.ViewParent viewParent, android.view.View view, float f, float f2, boolean z) {
        try {
            return viewParent.onNestedFling(view, f, f2, z);
        } catch (java.lang.AbstractMethodError unused) {
            java.util.Objects.toString(viewParent);
            return false;
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static void m8891(android.view.ViewParent viewParent, android.view.View view, int i) {
        if (viewParent instanceof p116.InterfaceC2398) {
            ((p116.InterfaceC2398) viewParent).mo409(view, i);
        } else if (i == 0) {
            try {
                viewParent.onStopNestedScroll(view);
            } catch (java.lang.AbstractMethodError unused) {
                java.util.Objects.toString(viewParent);
            }
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static void m8892(android.view.ViewParent viewParent, android.view.View view, int i, int i2, int i3, int i4, int i5, int[] iArr) {
        if (viewParent instanceof p116.InterfaceC2402) {
            ((p116.InterfaceC2402) viewParent).mo427(view, i, i2, i3, i4, i5, iArr);
            return;
        }
        iArr[0] = iArr[0] + i3;
        iArr[1] = iArr[1] + i4;
        if (viewParent instanceof p116.InterfaceC2398) {
            ((p116.InterfaceC2398) viewParent).mo410(view, i, i2, i3, i4, i5);
        } else if (i5 == 0) {
            try {
                viewParent.onNestedScroll(view, i, i2, i3, i4);
            } catch (java.lang.AbstractMethodError unused) {
                java.util.Objects.toString(viewParent);
            }
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static void m8893(android.view.ViewParent viewParent, android.view.View view, android.view.View view2, int i, int i2) {
        if (viewParent instanceof p116.InterfaceC2398) {
            ((p116.InterfaceC2398) viewParent).mo403(view, view2, i, i2);
        } else if (i2 == 0) {
            try {
                viewParent.onNestedScrollAccepted(view, view2, i);
            } catch (java.lang.AbstractMethodError unused) {
                java.util.Objects.toString(viewParent);
            }
        }
    }
}
