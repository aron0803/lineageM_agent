package p083;

/* JADX INFO: renamed from: Ⳣ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1735<T> {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final java.lang.reflect.Type f8981;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final int f8982;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.Class<? super T> f8983;

    public C1735() {
        java.lang.reflect.Type typeM7084 = m7084();
        this.f8981 = typeM7084;
        this.f8983 = (java.lang.Class<? super T>) p059.C1372.m6238(typeM7084);
        this.f8982 = typeM7084.hashCode();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p083.C1735<?> m7078(java.lang.reflect.Type type) {
        return new p083.C1735<>(type);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static boolean m7079() {
        return !java.util.Objects.equals(java.lang.System.getProperty("gson.allowCapturingTypeVariables"), "true");
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static <T> p083.C1735<T> m7080(java.lang.Class<T> cls) {
        return new p083.C1735<>(cls);
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static void m7081(java.lang.reflect.Type type) {
        if (type instanceof java.lang.reflect.TypeVariable) {
            java.lang.reflect.TypeVariable typeVariable = (java.lang.reflect.TypeVariable) type;
            throw new java.lang.IllegalArgumentException("TypeToken type argument must not contain a type variable; captured type variable " + typeVariable.getName() + " declared by " + typeVariable.getGenericDeclaration() + "\nSee " + p059.C1366.m6216("typetoken-type-variable"));
        }
        if (type instanceof java.lang.reflect.GenericArrayType) {
            m7081(((java.lang.reflect.GenericArrayType) type).getGenericComponentType());
            return;
        }
        int i = 0;
        if (type instanceof java.lang.reflect.ParameterizedType) {
            java.lang.reflect.ParameterizedType parameterizedType = (java.lang.reflect.ParameterizedType) type;
            java.lang.reflect.Type ownerType = parameterizedType.getOwnerType();
            if (ownerType != null) {
                m7081(ownerType);
            }
            java.lang.reflect.Type[] actualTypeArguments = parameterizedType.getActualTypeArguments();
            int length = actualTypeArguments.length;
            while (i < length) {
                m7081(actualTypeArguments[i]);
                i++;
            }
            return;
        }
        if (!(type instanceof java.lang.reflect.WildcardType)) {
            if (type == null) {
                throw new java.lang.IllegalArgumentException("TypeToken captured `null` as type argument; probably a compiler / runtime bug");
            }
            return;
        }
        java.lang.reflect.WildcardType wildcardType = (java.lang.reflect.WildcardType) type;
        for (java.lang.reflect.Type type2 : wildcardType.getLowerBounds()) {
            m7081(type2);
        }
        java.lang.reflect.Type[] upperBounds = wildcardType.getUpperBounds();
        int length2 = upperBounds.length;
        while (i < length2) {
            m7081(upperBounds[i]);
            i++;
        }
    }

    public final boolean equals(java.lang.Object obj) {
        return (obj instanceof p083.C1735) && p059.C1372.m6232(this.f8981, ((p083.C1735) obj).f8981);
    }

    public final int hashCode() {
        return this.f8982;
    }

    public final java.lang.String toString() {
        return p059.C1372.m6237(this.f8981);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.lang.Class<? super T> m7082() {
        return this.f8983;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.lang.reflect.Type m7083() {
        return this.f8981;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final java.lang.reflect.Type m7084() {
        java.lang.reflect.Type genericSuperclass = getClass().getGenericSuperclass();
        if (genericSuperclass instanceof java.lang.reflect.ParameterizedType) {
            java.lang.reflect.ParameterizedType parameterizedType = (java.lang.reflect.ParameterizedType) genericSuperclass;
            if (parameterizedType.getRawType() == p083.C1735.class) {
                java.lang.reflect.Type typeM6230 = p059.C1372.m6230(parameterizedType.getActualTypeArguments()[0]);
                if (m7079()) {
                    m7081(typeM6230);
                }
                return typeM6230;
            }
        } else if (genericSuperclass == p083.C1735.class) {
            throw new java.lang.IllegalStateException("TypeToken must be created with a type argument: new TypeToken<...>() {}; When using code shrinkers (ProGuard, R8, ...) make sure that generic signatures are preserved.\nSee " + p059.C1366.m6216("type-token-raw"));
        }
        throw new java.lang.IllegalStateException("Must only create direct subclasses of TypeToken");
    }

    public C1735(java.lang.reflect.Type type) {
        java.util.Objects.requireNonNull(type);
        java.lang.reflect.Type typeM6230 = p059.C1372.m6230(type);
        this.f8981 = typeM6230;
        this.f8983 = (java.lang.Class<? super T>) p059.C1372.m6238(typeM6230);
        this.f8982 = typeM6230.hashCode();
    }
}
