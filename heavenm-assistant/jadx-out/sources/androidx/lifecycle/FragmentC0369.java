package androidx.lifecycle;

/* JADX INFO: renamed from: androidx.lifecycle.㧷, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class FragmentC0369 extends android.app.Fragment {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public androidx.lifecycle.FragmentC0369.InterfaceC0371 f1474;

    /* JADX INFO: renamed from: androidx.lifecycle.㧷$ᡋ, reason: contains not printable characters */
    public static class C0370 implements android.app.Application.ActivityLifecycleCallbacks {
        public static void registerIn(android.app.Activity activity) {
            activity.registerActivityLifecycleCallbacks(new androidx.lifecycle.FragmentC0369.C0370());
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityCreated(android.app.Activity activity, android.os.Bundle bundle) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityDestroyed(android.app.Activity activity) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityPaused(android.app.Activity activity) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityPostCreated(android.app.Activity activity, android.os.Bundle bundle) {
            androidx.lifecycle.FragmentC0369.m1573(activity, androidx.lifecycle.AbstractC0360.EnumC0361.ON_CREATE);
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityPostResumed(android.app.Activity activity) {
            androidx.lifecycle.FragmentC0369.m1573(activity, androidx.lifecycle.AbstractC0360.EnumC0361.ON_RESUME);
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityPostStarted(android.app.Activity activity) {
            androidx.lifecycle.FragmentC0369.m1573(activity, androidx.lifecycle.AbstractC0360.EnumC0361.ON_START);
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityPreDestroyed(android.app.Activity activity) {
            androidx.lifecycle.FragmentC0369.m1573(activity, androidx.lifecycle.AbstractC0360.EnumC0361.ON_DESTROY);
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityPrePaused(android.app.Activity activity) {
            androidx.lifecycle.FragmentC0369.m1573(activity, androidx.lifecycle.AbstractC0360.EnumC0361.ON_PAUSE);
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityPreStopped(android.app.Activity activity) {
            androidx.lifecycle.FragmentC0369.m1573(activity, androidx.lifecycle.AbstractC0360.EnumC0361.ON_STOP);
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityResumed(android.app.Activity activity) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivitySaveInstanceState(android.app.Activity activity, android.os.Bundle bundle) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStarted(android.app.Activity activity) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStopped(android.app.Activity activity) {
        }
    }

    /* JADX INFO: renamed from: androidx.lifecycle.㧷$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC0371 {
        /* JADX INFO: renamed from: ᡋ */
        void mo1540();

        /* JADX INFO: renamed from: ⰼ */
        void mo1541();

        /* JADX INFO: renamed from: Ⲩ */
        void mo1542();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static androidx.lifecycle.FragmentC0369 m1572(android.app.Activity activity) {
        return (androidx.lifecycle.FragmentC0369) activity.getFragmentManager().findFragmentByTag("androidx.lifecycle.LifecycleDispatcher.report_fragment_tag");
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static void m1573(android.app.Activity activity, androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
        if (activity instanceof androidx.lifecycle.InterfaceC0378) {
            ((androidx.lifecycle.InterfaceC0378) activity).mo120().m1585(enumC0361);
        } else if (activity instanceof androidx.lifecycle.InterfaceC0380) {
            androidx.lifecycle.AbstractC0360 abstractC0360Mo120 = ((androidx.lifecycle.InterfaceC0380) activity).mo120();
            if (abstractC0360Mo120 instanceof androidx.lifecycle.C0375) {
                ((androidx.lifecycle.C0375) abstractC0360Mo120).m1585(enumC0361);
            }
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static void m1574(android.app.Activity activity) {
        if (android.os.Build.VERSION.SDK_INT >= 29) {
            androidx.lifecycle.FragmentC0369.C0370.registerIn(activity);
        }
        android.app.FragmentManager fragmentManager = activity.getFragmentManager();
        if (fragmentManager.findFragmentByTag("androidx.lifecycle.LifecycleDispatcher.report_fragment_tag") == null) {
            fragmentManager.beginTransaction().add(new androidx.lifecycle.FragmentC0369(), "androidx.lifecycle.LifecycleDispatcher.report_fragment_tag").commit();
            fragmentManager.executePendingTransactions();
        }
    }

    @Override // android.app.Fragment
    public void onActivityCreated(android.os.Bundle bundle) {
        super.onActivityCreated(bundle);
        m1577(this.f1474);
        m1576(androidx.lifecycle.AbstractC0360.EnumC0361.ON_CREATE);
    }

    @Override // android.app.Fragment
    public void onDestroy() {
        super.onDestroy();
        m1576(androidx.lifecycle.AbstractC0360.EnumC0361.ON_DESTROY);
        this.f1474 = null;
    }

    @Override // android.app.Fragment
    public void onPause() {
        super.onPause();
        m1576(androidx.lifecycle.AbstractC0360.EnumC0361.ON_PAUSE);
    }

    @Override // android.app.Fragment
    public void onResume() {
        super.onResume();
        m1578(this.f1474);
        m1576(androidx.lifecycle.AbstractC0360.EnumC0361.ON_RESUME);
    }

    @Override // android.app.Fragment
    public void onStart() {
        super.onStart();
        m1579(this.f1474);
        m1576(androidx.lifecycle.AbstractC0360.EnumC0361.ON_START);
    }

    @Override // android.app.Fragment
    public void onStop() {
        super.onStop();
        m1576(androidx.lifecycle.AbstractC0360.EnumC0361.ON_STOP);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m1575(androidx.lifecycle.FragmentC0369.InterfaceC0371 interfaceC0371) {
        this.f1474 = interfaceC0371;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final void m1576(androidx.lifecycle.AbstractC0360.EnumC0361 enumC0361) {
        if (android.os.Build.VERSION.SDK_INT < 29) {
            m1573(getActivity(), enumC0361);
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final void m1577(androidx.lifecycle.FragmentC0369.InterfaceC0371 interfaceC0371) {
        if (interfaceC0371 != null) {
            interfaceC0371.mo1542();
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final void m1578(androidx.lifecycle.FragmentC0369.InterfaceC0371 interfaceC0371) {
        if (interfaceC0371 != null) {
            interfaceC0371.mo1540();
        }
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final void m1579(androidx.lifecycle.FragmentC0369.InterfaceC0371 interfaceC0371) {
        if (interfaceC0371 != null) {
            interfaceC0371.mo1541();
        }
    }
}
