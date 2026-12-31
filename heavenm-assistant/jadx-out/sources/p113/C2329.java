package p113;

/* JADX INFO: renamed from: 㬸.ᓕ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2329 implements java.lang.Iterable<android.content.Intent> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.ArrayList<android.content.Intent> f10803 = new java.util.ArrayList<>();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.content.Context f10804;

    /* JADX INFO: renamed from: 㬸.ᓕ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC2330 {
        /* JADX INFO: renamed from: ᜩ */
        android.content.Intent mo189();
    }

    public C2329(android.content.Context context) {
        this.f10804 = context;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static p113.C2329 m8482(android.content.Context context) {
        return new p113.C2329(context);
    }

    @Override // java.lang.Iterable
    @java.lang.Deprecated
    public java.util.Iterator<android.content.Intent> iterator() {
        return this.f10803.iterator();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public p113.C2329 m8483(android.app.Activity activity) {
        android.content.Intent intentMo189 = activity instanceof p113.C2329.InterfaceC2330 ? ((p113.C2329.InterfaceC2330) activity).mo189() : null;
        if (intentMo189 == null) {
            intentMo189 = p113.C2344.m8518(activity);
        }
        if (intentMo189 != null) {
            android.content.ComponentName component = intentMo189.getComponent();
            if (component == null) {
                component = intentMo189.resolveActivity(this.f10804.getPackageManager());
            }
            m8484(component);
            m8486(intentMo189);
        }
        return this;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p113.C2329 m8484(android.content.ComponentName componentName) {
        int size = this.f10803.size();
        try {
            android.content.Intent intentM8515 = p113.C2344.m8515(this.f10804, componentName);
            while (intentM8515 != null) {
                this.f10803.add(size, intentM8515);
                intentM8515 = p113.C2344.m8515(this.f10804, intentM8515.getComponent());
            }
            return this;
        } catch (android.content.pm.PackageManager.NameNotFoundException e) {
            throw new java.lang.IllegalArgumentException(e);
        }
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public void m8485(android.os.Bundle bundle) {
        if (this.f10803.isEmpty()) {
            throw new java.lang.IllegalStateException("No intents added to TaskStackBuilder; cannot startActivities");
        }
        java.util.ArrayList<android.content.Intent> arrayList = this.f10803;
        android.content.Intent[] intentArr = (android.content.Intent[]) arrayList.toArray(new android.content.Intent[arrayList.size()]);
        intentArr[0] = new android.content.Intent(intentArr[0]).addFlags(268484608);
        if (p066.C1488.m6512(this.f10804, intentArr, bundle)) {
            return;
        }
        android.content.Intent intent = new android.content.Intent(intentArr[intentArr.length - 1]);
        intent.addFlags(268435456);
        this.f10804.startActivity(intent);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public p113.C2329 m8486(android.content.Intent intent) {
        this.f10803.add(intent);
        return this;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public void m8487() {
        m8485(null);
    }
}
