package androidx.lifecycle;

/* JADX INFO: renamed from: androidx.lifecycle.㫗, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0372 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.util.concurrent.atomic.AtomicBoolean f1475 = new java.util.concurrent.atomic.AtomicBoolean(false);

    /* JADX INFO: renamed from: androidx.lifecycle.㫗$Ⲩ, reason: contains not printable characters */
    public static class C0373 extends androidx.lifecycle.C0359 {
        @Override // androidx.lifecycle.C0359, android.app.Application.ActivityLifecycleCallbacks
        public void onActivityCreated(android.app.Activity activity, android.os.Bundle bundle) {
            androidx.lifecycle.FragmentC0369.m1574(activity);
        }

        @Override // androidx.lifecycle.C0359, android.app.Application.ActivityLifecycleCallbacks
        public void onActivitySaveInstanceState(android.app.Activity activity, android.os.Bundle bundle) {
        }

        @Override // androidx.lifecycle.C0359, android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStopped(android.app.Activity activity) {
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m1580(android.content.Context context) {
        if (f1475.getAndSet(true)) {
            return;
        }
        ((android.app.Application) context.getApplicationContext()).registerActivityLifecycleCallbacks(new androidx.lifecycle.C0372.C0373());
    }
}
