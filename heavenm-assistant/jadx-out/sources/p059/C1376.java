package p059;

/* JADX INFO: renamed from: ᮋ.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1376 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final boolean f6424;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.util.List<p105.InterfaceC2199> f6425;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.util.Map<java.lang.reflect.Type, p105.InterfaceC2198<?>> f6426;

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ᮋ.ⰼ$Խ, reason: contains not printable characters */
    public class C1377<T> implements p059.InterfaceC1404<T> {
        @Override // p059.InterfaceC1404
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public T mo6252() {
            return (T) new java.util.LinkedHashMap();
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ᮋ.ⰼ$ܓ, reason: contains not printable characters */
    public class C1378<T> implements p059.InterfaceC1404<T> {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.reflect.Type f6427;

        public C1378(java.lang.reflect.Type type) {
            this.f6427 = type;
        }

        @Override // p059.InterfaceC1404
        /* JADX INFO: renamed from: Ⲩ */
        public T mo6252() {
            java.lang.reflect.Type type = this.f6427;
            if (!(type instanceof java.lang.reflect.ParameterizedType)) {
                throw new p105.C2203("Invalid EnumSet type: " + this.f6427.toString());
            }
            java.lang.reflect.Type type2 = ((java.lang.reflect.ParameterizedType) type).getActualTypeArguments()[0];
            if (type2 instanceof java.lang.Class) {
                return (T) java.util.EnumSet.noneOf((java.lang.Class) type2);
            }
            throw new p105.C2203("Invalid EnumSet type: " + this.f6427.toString());
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ᮋ.ⰼ$ฝ, reason: contains not printable characters */
    public class C1379<T> implements p059.InterfaceC1404<T> {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.String f6428;

        public C1379(java.lang.String str) {
            this.f6428 = str;
        }

        @Override // p059.InterfaceC1404
        /* JADX INFO: renamed from: Ⲩ */
        public T mo6252() {
            throw new p105.C2203(this.f6428);
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ᮋ.ⰼ$ᔫ, reason: contains not printable characters */
    public class C1380<T> implements p059.InterfaceC1404<T> {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.String f6430;

        public C1380(java.lang.String str) {
            this.f6430 = str;
        }

        @Override // p059.InterfaceC1404
        /* JADX INFO: renamed from: Ⲩ */
        public T mo6252() {
            throw new p105.C2203(this.f6430);
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ᮋ.ⰼ$ᜩ, reason: contains not printable characters */
    public class C1381<T> implements p059.InterfaceC1404<T> {
        @Override // p059.InterfaceC1404
        /* JADX INFO: renamed from: Ⲩ */
        public T mo6252() {
            return (T) new p059.C1353();
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ᮋ.ⰼ$ᠰ, reason: contains not printable characters */
    public class C1382<T> implements p059.InterfaceC1404<T> {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.String f6432;

        public C1382(java.lang.String str) {
            this.f6432 = str;
        }

        @Override // p059.InterfaceC1404
        /* JADX INFO: renamed from: Ⲩ */
        public T mo6252() {
            throw new p105.C2203(this.f6432);
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ᮋ.ⰼ$ᡋ, reason: contains not printable characters */
    public class C1383<T> implements p059.InterfaceC1404<T> {
        @Override // p059.InterfaceC1404
        /* JADX INFO: renamed from: Ⲩ */
        public T mo6252() {
            return (T) new java.util.LinkedHashSet();
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ᮋ.ⰼ$ⰼ, reason: contains not printable characters */
    public class C1384<T> implements p059.InterfaceC1404<T> {
        @Override // p059.InterfaceC1404
        /* JADX INFO: renamed from: Ⲩ */
        public T mo6252() {
            return (T) new java.util.ArrayDeque();
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ᮋ.ⰼ$ⱍ, reason: contains not printable characters */
    public class C1385<T> implements p059.InterfaceC1404<T> {
        @Override // p059.InterfaceC1404
        /* JADX INFO: renamed from: Ⲩ */
        public T mo6252() {
            return (T) new java.util.concurrent.ConcurrentHashMap();
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ᮋ.ⰼ$Ⲩ, reason: contains not printable characters */
    public class C1386<T> implements p059.InterfaceC1404<T> {
        @Override // p059.InterfaceC1404
        /* JADX INFO: renamed from: Ⲩ */
        public T mo6252() {
            return (T) new java.util.TreeSet();
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ᮋ.ⰼ$わ, reason: contains not printable characters */
    public class C1387<T> implements p059.InterfaceC1404<T> {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.String f6433;

        public C1387(java.lang.String str) {
            this.f6433 = str;
        }

        @Override // p059.InterfaceC1404
        /* JADX INFO: renamed from: Ⲩ */
        public T mo6252() {
            throw new p105.C2203(this.f6433);
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ᮋ.ⰼ$㧷, reason: contains not printable characters */
    public class C1388<T> implements p059.InterfaceC1404<T> {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.reflect.Constructor f6434;

        public C1388(java.lang.reflect.Constructor constructor) {
            this.f6434 = constructor;
        }

        @Override // p059.InterfaceC1404
        /* JADX INFO: renamed from: Ⲩ */
        public T mo6252() {
            try {
                return (T) this.f6434.newInstance(null);
            } catch (java.lang.IllegalAccessException e) {
                throw p057.C1339.m6165(e);
            } catch (java.lang.InstantiationException e2) {
                throw new java.lang.RuntimeException("Failed to invoke constructor '" + p057.C1339.m6156(this.f6434) + "' with no args", e2);
            } catch (java.lang.reflect.InvocationTargetException e3) {
                throw new java.lang.RuntimeException("Failed to invoke constructor '" + p057.C1339.m6156(this.f6434) + "' with no args", e3.getCause());
            }
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ᮋ.ⰼ$㫗, reason: contains not printable characters */
    public class C1389<T> implements p059.InterfaceC1404<T> {
        @Override // p059.InterfaceC1404
        /* JADX INFO: renamed from: Ⲩ */
        public T mo6252() {
            return (T) new java.util.TreeMap();
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ᮋ.ⰼ$㭈, reason: contains not printable characters */
    public class C1390<T> implements p059.InterfaceC1404<T> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.reflect.Type f6435;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ p105.InterfaceC2198 f6437;

        public C1390(p105.InterfaceC2198 interfaceC2198, java.lang.reflect.Type type) {
            this.f6437 = interfaceC2198;
            this.f6435 = type;
        }

        @Override // p059.InterfaceC1404
        /* JADX INFO: renamed from: Ⲩ */
        public T mo6252() {
            return (T) this.f6437.m7939(this.f6435);
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ᮋ.ⰼ$㷘, reason: contains not printable characters */
    public class C1391<T> implements p059.InterfaceC1404<T> {
        @Override // p059.InterfaceC1404
        /* JADX INFO: renamed from: Ⲩ */
        public T mo6252() {
            return (T) new java.util.ArrayList();
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ᮋ.ⰼ$㿊, reason: contains not printable characters */
    public class C1392<T> implements p059.InterfaceC1404<T> {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.String f6439;

        public C1392(java.lang.String str) {
            this.f6439 = str;
        }

        @Override // p059.InterfaceC1404
        /* JADX INFO: renamed from: Ⲩ */
        public T mo6252() {
            throw new p105.C2203(this.f6439);
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ᮋ.ⰼ$䅗, reason: contains not printable characters */
    public class C1393<T> implements p059.InterfaceC1404<T> {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.reflect.Type f6440;

        public C1393(java.lang.reflect.Type type) {
            this.f6440 = type;
        }

        @Override // p059.InterfaceC1404
        /* JADX INFO: renamed from: Ⲩ */
        public T mo6252() {
            java.lang.reflect.Type type = this.f6440;
            if (!(type instanceof java.lang.reflect.ParameterizedType)) {
                throw new p105.C2203("Invalid EnumMap type: " + this.f6440.toString());
            }
            java.lang.reflect.Type type2 = ((java.lang.reflect.ParameterizedType) type).getActualTypeArguments()[0];
            if (type2 instanceof java.lang.Class) {
                return (T) new java.util.EnumMap((java.lang.Class) type2);
            }
            throw new p105.C2203("Invalid EnumMap type: " + this.f6440.toString());
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ᮋ.ⰼ$䅮, reason: contains not printable characters */
    public class C1394<T> implements p059.InterfaceC1404<T> {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.Class f6442;

        public C1394(java.lang.Class cls) {
            this.f6442 = cls;
        }

        @Override // p059.InterfaceC1404
        /* JADX INFO: renamed from: Ⲩ */
        public T mo6252() {
            try {
                return (T) p059.AbstractC1361.f6407.mo6215(this.f6442);
            } catch (java.lang.Exception e) {
                throw new java.lang.RuntimeException("Unable to create instance of " + this.f6442 + ". Registering an InstanceCreator or a TypeAdapter for this type, or adding a no-args constructor may fix this problem.", e);
            }
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ᮋ.ⰼ$䆛, reason: contains not printable characters */
    public class C1395<T> implements p059.InterfaceC1404<T> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final /* synthetic */ java.lang.reflect.Type f6443;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final /* synthetic */ p105.InterfaceC2198 f6445;

        public C1395(p105.InterfaceC2198 interfaceC2198, java.lang.reflect.Type type) {
            this.f6445 = interfaceC2198;
            this.f6443 = type;
        }

        @Override // p059.InterfaceC1404
        /* JADX INFO: renamed from: Ⲩ */
        public T mo6252() {
            return (T) this.f6445.m7939(this.f6443);
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ᮋ.ⰼ$䊌, reason: contains not printable characters */
    public class C1396<T> implements p059.InterfaceC1404<T> {
        @Override // p059.InterfaceC1404
        /* JADX INFO: renamed from: Ⲩ */
        public T mo6252() {
            return (T) new java.util.concurrent.ConcurrentSkipListMap();
        }
    }

    public C1376(java.util.Map<java.lang.reflect.Type, p105.InterfaceC2198<?>> map, boolean z, java.util.List<p105.InterfaceC2199> list) {
        this.f6426 = map;
        this.f6424 = z;
        this.f6425 = list;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static <T> p059.InterfaceC1404<T> m6246(java.lang.Class<? super T> cls, p105.InterfaceC2199.EnumC2200 enumC2200) {
        java.lang.String strM6151;
        if (java.lang.reflect.Modifier.isAbstract(cls.getModifiers())) {
            return null;
        }
        try {
            java.lang.reflect.Constructor<? super T> declaredConstructor = cls.getDeclaredConstructor(null);
            p105.InterfaceC2199.EnumC2200 enumC2201 = p105.InterfaceC2199.EnumC2200.ALLOW;
            if (enumC2200 == enumC2201 || (p059.C1405.m6269(declaredConstructor, null) && (enumC2200 != p105.InterfaceC2199.EnumC2200.BLOCK_ALL || java.lang.reflect.Modifier.isPublic(declaredConstructor.getModifiers())))) {
                return (enumC2200 != enumC2201 || (strM6151 = p057.C1339.m6151(declaredConstructor)) == null) ? new p059.C1376.C1388(declaredConstructor) : new p059.C1376.C1387(strM6151);
            }
            return new p059.C1376.C1379("Unable to invoke no-args constructor of " + cls + "; constructor is not accessible and ReflectionAccessFilter does not permit making it accessible. Register an InstanceCreator or a TypeAdapter for this type, change the visibility of the constructor or adjust the access filter.");
        } catch (java.lang.NoSuchMethodException unused) {
            return null;
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.String m6247(java.lang.Class<?> cls) {
        int modifiers = cls.getModifiers();
        if (java.lang.reflect.Modifier.isInterface(modifiers)) {
            return "Interfaces can't be instantiated! Register an InstanceCreator or a TypeAdapter for this type. Interface name: " + cls.getName();
        }
        if (!java.lang.reflect.Modifier.isAbstract(modifiers)) {
            return null;
        }
        return "Abstract classes can't be instantiated! Adjust the R8 configuration or register an InstanceCreator or a TypeAdapter for this type. Class name: " + cls.getName() + "\nSee " + p059.C1366.m6216("r8-abstract-class");
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static <T> p059.InterfaceC1404<T> m6248(java.lang.reflect.Type type, java.lang.Class<? super T> cls) {
        if (java.util.Collection.class.isAssignableFrom(cls)) {
            if (java.util.SortedSet.class.isAssignableFrom(cls)) {
                return new p059.C1376.C1386();
            }
            if (java.util.Set.class.isAssignableFrom(cls)) {
                return new p059.C1376.C1383();
            }
            return java.util.Queue.class.isAssignableFrom(cls) ? new p059.C1376.C1384() : new p059.C1376.C1391();
        }
        if (!java.util.Map.class.isAssignableFrom(cls)) {
            return null;
        }
        if (java.util.concurrent.ConcurrentNavigableMap.class.isAssignableFrom(cls)) {
            return new p059.C1376.C1396();
        }
        if (java.util.concurrent.ConcurrentMap.class.isAssignableFrom(cls)) {
            return new p059.C1376.C1385();
        }
        if (java.util.SortedMap.class.isAssignableFrom(cls)) {
            return new p059.C1376.C1389();
        }
        return (!(type instanceof java.lang.reflect.ParameterizedType) || java.lang.String.class.isAssignableFrom(p083.C1735.m7078(((java.lang.reflect.ParameterizedType) type).getActualTypeArguments()[0]).m7082())) ? new p059.C1376.C1381() : new p059.C1376.C1377();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static <T> p059.InterfaceC1404<T> m6249(java.lang.reflect.Type type, java.lang.Class<? super T> cls) {
        if (java.util.EnumSet.class.isAssignableFrom(cls)) {
            return new p059.C1376.C1378(type);
        }
        if (cls == java.util.EnumMap.class) {
            return new p059.C1376.C1393(type);
        }
        return null;
    }

    public java.lang.String toString() {
        return this.f6426.toString();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public <T> p059.InterfaceC1404<T> m6250(p083.C1735<T> c1735) {
        java.lang.reflect.Type typeM7083 = c1735.m7083();
        java.lang.Class<? super T> clsM7082 = c1735.m7082();
        p105.InterfaceC2198<?> interfaceC2198 = this.f6426.get(typeM7083);
        if (interfaceC2198 != null) {
            return new p059.C1376.C1390(interfaceC2198, typeM7083);
        }
        p105.InterfaceC2198<?> interfaceC2199 = this.f6426.get(clsM7082);
        if (interfaceC2199 != null) {
            return new p059.C1376.C1395(interfaceC2199, typeM7083);
        }
        p059.InterfaceC1404<T> interfaceC1404M6249 = m6249(typeM7083, clsM7082);
        if (interfaceC1404M6249 != null) {
            return interfaceC1404M6249;
        }
        p105.InterfaceC2199.EnumC2200 enumC2200M6268 = p059.C1405.m6268(this.f6425, clsM7082);
        p059.InterfaceC1404<T> interfaceC1404M6246 = m6246(clsM7082, enumC2200M6268);
        if (interfaceC1404M6246 != null) {
            return interfaceC1404M6246;
        }
        p059.InterfaceC1404<T> interfaceC1404M6248 = m6248(typeM7083, clsM7082);
        if (interfaceC1404M6248 != null) {
            return interfaceC1404M6248;
        }
        java.lang.String strM6247 = m6247(clsM7082);
        if (strM6247 != null) {
            return new p059.C1376.C1382(strM6247);
        }
        if (enumC2200M6268 == p105.InterfaceC2199.EnumC2200.ALLOW) {
            return m6251(clsM7082);
        }
        return new p059.C1376.C1380("Unable to create instance of " + clsM7082 + "; ReflectionAccessFilter does not permit using reflection or Unsafe. Register an InstanceCreator or a TypeAdapter for this type or adjust the access filter to allow using reflection.");
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final <T> p059.InterfaceC1404<T> m6251(java.lang.Class<? super T> cls) {
        if (this.f6424) {
            return new p059.C1376.C1394(cls);
        }
        java.lang.String str = "Unable to create instance of " + cls + "; usage of JDK Unsafe is disabled. Registering an InstanceCreator or a TypeAdapter for this type, adding a no-args constructor, or enabling usage of JDK Unsafe may fix this problem.";
        if (cls.getDeclaredConstructors().length == 0) {
            str = str + " Or adjust your R8 configuration to keep the no-args constructor of the class.";
        }
        return new p059.C1376.C1392(str);
    }
}
