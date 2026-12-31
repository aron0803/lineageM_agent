package androidx.core.app;

/* JADX INFO: loaded from: classes.dex */
public class CoreComponentFactory extends android.app.AppComponentFactory {

    /* JADX INFO: renamed from: androidx.core.app.CoreComponentFactory$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC0171 {
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        java.lang.Object m761();
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static <T> T m760(T t) {
        T t2;
        return (!(t instanceof androidx.core.app.CoreComponentFactory.InterfaceC0171) || (t2 = (T) ((androidx.core.app.CoreComponentFactory.InterfaceC0171) t).m761()) == null) ? t : t2;
    }

    public android.app.Activity instantiateActivity(java.lang.ClassLoader classLoader, java.lang.String str, android.content.Intent intent) {
        return (android.app.Activity) m760(super.instantiateActivity(classLoader, str, intent));
    }

    public android.app.Application instantiateApplication(java.lang.ClassLoader classLoader, java.lang.String str) {
        return (android.app.Application) m760(super.instantiateApplication(classLoader, str));
    }

    public android.content.ContentProvider instantiateProvider(java.lang.ClassLoader classLoader, java.lang.String str) {
        return (android.content.ContentProvider) m760(super.instantiateProvider(classLoader, str));
    }

    public android.content.BroadcastReceiver instantiateReceiver(java.lang.ClassLoader classLoader, java.lang.String str, android.content.Intent intent) {
        return (android.content.BroadcastReceiver) m760(super.instantiateReceiver(classLoader, str, intent));
    }

    public android.app.Service instantiateService(java.lang.ClassLoader classLoader, java.lang.String str, android.content.Intent intent) {
        return (android.app.Service) m760(super.instantiateService(classLoader, str, intent));
    }
}
