package p053;

/* JADX INFO: renamed from: ᤖ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1321 {

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static volatile p053.C1321 f6273;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static final java.lang.Object f6274 = new java.lang.Object();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final android.content.Context f6276;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.util.Set<java.lang.Class<? extends p053.InterfaceC1319<?>>> f6275 = new java.util.HashSet();

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.util.Map<java.lang.Class<?>, java.lang.Object> f6277 = new java.util.HashMap();

    public C1321(android.content.Context context) {
        this.f6276 = context.getApplicationContext();
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static p053.C1321 m6048(android.content.Context context) {
        if (f6273 == null) {
            synchronized (f6274) {
                try {
                    if (f6273 == null) {
                        f6273 = new p053.C1321(context);
                    }
                } catch (java.lang.Throwable th) {
                    throw th;
                }
            }
        }
        return f6273;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x001a A[Catch: all -> 0x0011, TryCatch #0 {all -> 0x0011, blocks: (B:6:0x0009, B:9:0x0014, B:11:0x001a, B:13:0x0022, B:27:0x0067, B:28:0x006c, B:29:0x006d, B:35:0x007a, B:36:0x008d, B:15:0x0026, B:17:0x003a, B:18:0x003e, B:20:0x0044, B:22:0x0052, B:25:0x0058), top: B:41:0x0009, outer: #2, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:13:0x0022 A[Catch: all -> 0x0011, TRY_LEAVE, TryCatch #0 {all -> 0x0011, blocks: (B:6:0x0009, B:9:0x0014, B:11:0x001a, B:13:0x0022, B:27:0x0067, B:28:0x006c, B:29:0x006d, B:35:0x007a, B:36:0x008d, B:15:0x0026, B:17:0x003a, B:18:0x003e, B:20:0x0044, B:22:0x0052, B:25:0x0058), top: B:41:0x0009, outer: #2, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:17:0x003a A[Catch: all -> 0x0056, TryCatch #1 {all -> 0x0056, blocks: (B:15:0x0026, B:17:0x003a, B:18:0x003e, B:20:0x0044, B:22:0x0052, B:25:0x0058), top: B:42:0x0026, outer: #0 }] */
    /* JADX WARN: Code duplicated, block: B:20:0x0044 A[Catch: all -> 0x0056, TryCatch #1 {all -> 0x0056, blocks: (B:15:0x0026, B:17:0x003a, B:18:0x003e, B:20:0x0044, B:22:0x0052, B:25:0x0058), top: B:42:0x0026, outer: #0 }] */
    /* JADX WARN: Code duplicated, block: B:29:0x006d A[Catch: all -> 0x0011, TRY_LEAVE, TryCatch #0 {all -> 0x0011, blocks: (B:6:0x0009, B:9:0x0014, B:11:0x001a, B:13:0x0022, B:27:0x0067, B:28:0x006c, B:29:0x006d, B:35:0x007a, B:36:0x008d, B:15:0x0026, B:17:0x003a, B:18:0x003e, B:20:0x0044, B:22:0x0052, B:25:0x0058), top: B:41:0x0009, outer: #2, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:35:0x007a A[Catch: all -> 0x0011, TRY_ENTER, TryCatch #0 {all -> 0x0011, blocks: (B:6:0x0009, B:9:0x0014, B:11:0x001a, B:13:0x0022, B:27:0x0067, B:28:0x006c, B:29:0x006d, B:35:0x007a, B:36:0x008d, B:15:0x0026, B:17:0x003a, B:18:0x003e, B:20:0x0044, B:22:0x0052, B:25:0x0058), top: B:41:0x0009, outer: #2, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:46:0x0052 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:48:0x003e A[SYNTHETIC] */
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public <T> T m6049(java.lang.Class<? extends p053.InterfaceC1319<?>> cls, java.util.Set<java.lang.Class<?>> set) {
        T t;
        java.util.List<java.lang.Class<? extends p053.InterfaceC1319<?>>> listMo833;
        synchronized (f6274) {
            if (p094.C2003.m7238()) {
                try {
                    p094.C2003.m7237(cls.getSimpleName());
                    if (!set.contains(cls)) {
                        throw new java.lang.IllegalStateException(java.lang.String.format("Cannot initialize %s. Cycle detected.", cls.getName()));
                    }
                    if (this.f6277.containsKey(cls)) {
                        t = (T) this.f6277.get(cls);
                    } else {
                        set.add(cls);
                        try {
                            p053.InterfaceC1319<?> interfaceC1319NewInstance = cls.getDeclaredConstructor(null).newInstance(null);
                            listMo833 = interfaceC1319NewInstance.mo833();
                            if (!listMo833.isEmpty()) {
                                for (java.lang.Class<? extends p053.InterfaceC1319<?>> cls2 : listMo833) {
                                    if (!this.f6277.containsKey(cls2)) {
                                        m6049(cls2, set);
                                    }
                                }
                            }
                            t = (T) interfaceC1319NewInstance.mo831(this.f6276);
                            set.remove(cls);
                            this.f6277.put(cls, t);
                        } catch (java.lang.Throwable th) {
                            throw new p053.C1322(th);
                        }
                    }
                    p094.C2003.m7235();
                } catch (java.lang.Throwable th2) {
                    p094.C2003.m7235();
                    throw th2;
                }
            } else {
                if (!set.contains(cls)) {
                    throw new java.lang.IllegalStateException(java.lang.String.format("Cannot initialize %s. Cycle detected.", cls.getName()));
                }
                if (this.f6277.containsKey(cls)) {
                    set.add(cls);
                    p053.InterfaceC1319<?> interfaceC1319NewInstance2 = cls.getDeclaredConstructor(null).newInstance(null);
                    listMo833 = interfaceC1319NewInstance2.mo833();
                    if (!listMo833.isEmpty()) {
                        while (r2.hasNext()) {
                            if (!this.f6277.containsKey(cls2)) {
                                m6049(cls2, set);
                            }
                        }
                    }
                    t = (T) interfaceC1319NewInstance2.mo831(this.f6276);
                    set.remove(cls);
                    this.f6277.put(cls, t);
                } else {
                    t = (T) this.f6277.get(cls);
                }
                p094.C2003.m7235();
            }
            throw th;
        }
        return t;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void m6050() {
        try {
            try {
                p094.C2003.m7237("Startup");
                android.os.Bundle bundle = this.f6276.getPackageManager().getProviderInfo(new android.content.ComponentName(this.f6276.getPackageName(), androidx.startup.InitializationProvider.class.getName()), 128).metaData;
                java.lang.String string = this.f6276.getString(p053.C1320.f6272);
                if (bundle != null) {
                    java.util.HashSet hashSet = new java.util.HashSet();
                    for (java.lang.String str : bundle.keySet()) {
                        if (string.equals(bundle.getString(str, null))) {
                            java.lang.Class<?> cls = java.lang.Class.forName(str);
                            if (p053.InterfaceC1319.class.isAssignableFrom(cls)) {
                                this.f6275.add((java.lang.Class<? extends p053.InterfaceC1319<?>>) cls);
                                m6049(cls, hashSet);
                            } else {
                                continue;
                            }
                        }
                    }
                }
                p094.C2003.m7235();
            } catch (java.lang.Throwable th) {
                p094.C2003.m7235();
                throw th;
            }
        } catch (android.content.pm.PackageManager.NameNotFoundException | java.lang.ClassNotFoundException e) {
            throw new p053.C1322(e);
        }
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public <T> T m6051(java.lang.Class<? extends p053.InterfaceC1319<T>> cls) {
        return (T) m6049(cls, new java.util.HashSet());
    }
}
