package androidx.activity;

/* JADX INFO: loaded from: classes.dex */
public final class OnBackPressedDispatcher {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.ArrayDeque<androidx.activity.AbstractC0049> f94 = new java.util.ArrayDeque<>();

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.Runnable f95;

    public class LifecycleOnBackPressedCancellable implements androidx.lifecycle.InterfaceC0343, androidx.activity.InterfaceC0051 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final androidx.activity.AbstractC0049 f96;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public androidx.activity.InterfaceC0051 f97;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final androidx.lifecycle.AbstractC0360 f98;

        public LifecycleOnBackPressedCancellable(androidx.lifecycle.AbstractC0360 abstractC0360, androidx.activity.AbstractC0049 abstractC0049) {
            this.f98 = abstractC0360;
            this.f96 = abstractC0049;
            abstractC0360.mo1554(this);
        }

        @Override // androidx.activity.InterfaceC0051
        public void cancel() {
            this.f98.mo1553(this);
            this.f96.m155(this);
            androidx.activity.InterfaceC0051 interfaceC0051 = this.f97;
            if (interfaceC0051 != null) {
                interfaceC0051.cancel();
                this.f97 = null;
            }
        }

        @Override // androidx.lifecycle.InterfaceC0343
        /* JADX INFO: renamed from: 㫗 */
        public void mo126(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
            if (enumC0361 == androidx.lifecycle.AbstractC0360.EnumC0361.ON_START) {
                this.f97 = androidx.activity.OnBackPressedDispatcher.this.m130(this.f96);
                return;
            }
            if (enumC0361 != androidx.lifecycle.AbstractC0360.EnumC0361.ON_STOP) {
                if (enumC0361 == androidx.lifecycle.AbstractC0360.EnumC0361.ON_DESTROY) {
                    cancel();
                }
            } else {
                androidx.activity.InterfaceC0051 interfaceC0051 = this.f97;
                if (interfaceC0051 != null) {
                    interfaceC0051.cancel();
                }
            }
        }
    }

    /* JADX INFO: renamed from: androidx.activity.OnBackPressedDispatcher$Ⲩ, reason: contains not printable characters */
    public class C0039 implements androidx.activity.InterfaceC0051 {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final androidx.activity.AbstractC0049 f101;

        public C0039(androidx.activity.AbstractC0049 abstractC0049) {
            this.f101 = abstractC0049;
        }

        @Override // androidx.activity.InterfaceC0051
        public void cancel() {
            androidx.activity.OnBackPressedDispatcher.this.f94.remove(this.f101);
            this.f101.m155(this);
        }
    }

    public OnBackPressedDispatcher(java.lang.Runnable runnable) {
        this.f95 = runnable;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public androidx.activity.InterfaceC0051 m130(androidx.activity.AbstractC0049 abstractC0049) {
        this.f94.add(abstractC0049);
        androidx.activity.OnBackPressedDispatcher.C0039 c0039 = new androidx.activity.OnBackPressedDispatcher.C0039(abstractC0049);
        abstractC0049.m153(c0039);
        return c0039;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void m131() {
        java.util.Iterator<androidx.activity.AbstractC0049> itDescendingIterator = this.f94.descendingIterator();
        while (itDescendingIterator.hasNext()) {
            androidx.activity.AbstractC0049 next = itDescendingIterator.next();
            if (next.m151()) {
                next.mo150();
                return;
            }
        }
        java.lang.Runnable runnable = this.f95;
        if (runnable != null) {
            runnable.run();
        }
    }

    @android.annotation.SuppressLint({"LambdaLast"})
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m132(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.activity.AbstractC0049 abstractC0049) {
        androidx.lifecycle.AbstractC0360 abstractC0360Mo120 = interfaceC0380.mo120();
        if (abstractC0360Mo120.mo1552() == androidx.lifecycle.AbstractC0360.EnumC0362.DESTROYED) {
            return;
        }
        abstractC0049.m153(new androidx.activity.OnBackPressedDispatcher.LifecycleOnBackPressedCancellable(abstractC0360Mo120, abstractC0049));
    }
}
