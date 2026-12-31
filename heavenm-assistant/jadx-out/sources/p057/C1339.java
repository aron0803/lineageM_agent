package p057;

/* JADX INFO: renamed from: ᨩ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1339 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final p057.C1339.AbstractC1340 f6352;

    /* JADX INFO: renamed from: ᨩ.Ⲩ$ᡋ, reason: contains not printable characters */
    public static abstract class AbstractC1340 {
        public AbstractC1340() {
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public abstract <T> java.lang.reflect.Constructor<T> mo6166(java.lang.Class<T> cls);

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public abstract java.lang.String[] mo6167(java.lang.Class<?> cls);

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public abstract java.lang.reflect.Method mo6168(java.lang.Class<?> cls, java.lang.reflect.Field field);

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public abstract boolean mo6169(java.lang.Class<?> cls);
    }

    /* JADX INFO: renamed from: ᨩ.Ⲩ$ⰼ, reason: contains not printable characters */
    public static class C1341 extends p057.C1339.AbstractC1340 {
        public C1341() {
            super();
        }

        @Override // p057.C1339.AbstractC1340
        /* JADX INFO: renamed from: ᡋ */
        public <T> java.lang.reflect.Constructor<T> mo6166(java.lang.Class<T> cls) {
            throw new java.lang.UnsupportedOperationException("Records are not supported on this JVM, this method should not be called");
        }

        @Override // p057.C1339.AbstractC1340
        /* JADX INFO: renamed from: ⰼ */
        public java.lang.String[] mo6167(java.lang.Class<?> cls) {
            throw new java.lang.UnsupportedOperationException("Records are not supported on this JVM, this method should not be called");
        }

        @Override // p057.C1339.AbstractC1340
        /* JADX INFO: renamed from: Ⲩ */
        public java.lang.reflect.Method mo6168(java.lang.Class<?> cls, java.lang.reflect.Field field) {
            throw new java.lang.UnsupportedOperationException("Records are not supported on this JVM, this method should not be called");
        }

        @Override // p057.C1339.AbstractC1340
        /* JADX INFO: renamed from: 㷘 */
        public boolean mo6169(java.lang.Class<?> cls) {
            return false;
        }
    }

    /* JADX INFO: renamed from: ᨩ.Ⲩ$㷘, reason: contains not printable characters */
    public static class C1343 extends p057.C1339.AbstractC1340 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.lang.reflect.Method f6353;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final java.lang.reflect.Method f6354;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.lang.reflect.Method f6355;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final java.lang.reflect.Method f6356;

        @Override // p057.C1339.AbstractC1340
        /* JADX INFO: renamed from: ᡋ */
        public <T> java.lang.reflect.Constructor<T> mo6166(java.lang.Class<T> cls) {
            try {
                java.lang.Object[] objArr = (java.lang.Object[]) this.f6353.invoke(cls, null);
                java.lang.Class<?>[] clsArr = new java.lang.Class[objArr.length];
                for (int i = 0; i < objArr.length; i++) {
                    clsArr[i] = (java.lang.Class) this.f6356.invoke(objArr[i], null);
                }
                return cls.getDeclaredConstructor(clsArr);
            } catch (java.lang.ReflectiveOperationException e) {
                throw p057.C1339.m6161(e);
            }
        }

        @Override // p057.C1339.AbstractC1340
        /* JADX INFO: renamed from: ⰼ */
        public java.lang.String[] mo6167(java.lang.Class<?> cls) {
            try {
                java.lang.Object[] objArr = (java.lang.Object[]) this.f6353.invoke(cls, null);
                java.lang.String[] strArr = new java.lang.String[objArr.length];
                for (int i = 0; i < objArr.length; i++) {
                    strArr[i] = (java.lang.String) this.f6354.invoke(objArr[i], null);
                }
                return strArr;
            } catch (java.lang.ReflectiveOperationException e) {
                throw p057.C1339.m6161(e);
            }
        }

        @Override // p057.C1339.AbstractC1340
        /* JADX INFO: renamed from: Ⲩ */
        public java.lang.reflect.Method mo6168(java.lang.Class<?> cls, java.lang.reflect.Field field) {
            try {
                return cls.getMethod(field.getName(), null);
            } catch (java.lang.ReflectiveOperationException e) {
                throw p057.C1339.m6161(e);
            }
        }

        @Override // p057.C1339.AbstractC1340
        /* JADX INFO: renamed from: 㷘 */
        public boolean mo6169(java.lang.Class<?> cls) {
            try {
                return ((java.lang.Boolean) this.f6355.invoke(cls, null)).booleanValue();
            } catch (java.lang.ReflectiveOperationException e) {
                throw p057.C1339.m6161(e);
            }
        }

        public C1343() throws java.lang.ClassNotFoundException {
            super();
            this.f6355 = java.lang.Class.class.getMethod("isRecord", null);
            this.f6353 = java.lang.Class.class.getMethod("getRecordComponents", null);
            java.lang.Class<?> cls = java.lang.Class.forName("java.lang.reflect.RecordComponent");
            this.f6354 = cls.getMethod("getName", null);
            this.f6356 = cls.getMethod("getType", null);
        }
    }

    static {
        p057.C1339.AbstractC1340 c1341;
        try {
            c1341 = new p057.C1339.C1343();
        } catch (java.lang.ReflectiveOperationException unused) {
            c1341 = new p057.C1339.C1341();
        }
        f6352 = c1341;
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static java.lang.reflect.Method m6150(java.lang.Class<?> cls, java.lang.reflect.Field field) {
        return f6352.mo6168(cls, field);
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public static java.lang.String m6151(java.lang.reflect.Constructor<?> constructor) {
        try {
            constructor.setAccessible(true);
            return null;
        } catch (java.lang.Exception e) {
            return "Failed making constructor '" + m6156(constructor) + "' accessible; either increase its visibility or write a custom InstanceCreator or TypeAdapter for its declaring type: " + e.getMessage() + m6163(e);
        }
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public static void m6152(java.lang.reflect.AccessibleObject accessibleObject) {
        try {
            accessibleObject.setAccessible(true);
        } catch (java.lang.Exception e) {
            throw new p105.C2203("Failed making " + m6159(accessibleObject, false) + " accessible; either increase its visibility or write a custom TypeAdapter for its declaring type." + m6163(e), e);
        }
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static <T> java.lang.reflect.Constructor<T> m6153(java.lang.Class<T> cls) {
        return f6352.mo6166(cls);
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static boolean m6154(java.lang.Class<?> cls) {
        return java.lang.reflect.Modifier.isStatic(cls.getModifiers());
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m6155(java.lang.reflect.AccessibleObject accessibleObject, java.lang.StringBuilder sb) {
        sb.append('(');
        java.lang.Class<?>[] parameterTypes = accessibleObject instanceof java.lang.reflect.Method ? ((java.lang.reflect.Method) accessibleObject).getParameterTypes() : ((java.lang.reflect.Constructor) accessibleObject).getParameterTypes();
        for (int i = 0; i < parameterTypes.length; i++) {
            if (i > 0) {
                sb.append(", ");
            }
            sb.append(parameterTypes[i].getSimpleName());
        }
        sb.append(')');
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.lang.String m6156(java.lang.reflect.Constructor<?> constructor) {
        java.lang.StringBuilder sb = new java.lang.StringBuilder(constructor.getDeclaringClass().getName());
        m6155(constructor, sb);
        return sb.toString();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static java.lang.String m6157(java.lang.reflect.Field field) {
        return field.getDeclaringClass().getName() + "#" + field.getName();
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static java.lang.String m6159(java.lang.reflect.AccessibleObject accessibleObject, boolean z) {
        java.lang.String str;
        if (accessibleObject instanceof java.lang.reflect.Field) {
            str = "field '" + m6157((java.lang.reflect.Field) accessibleObject) + "'";
        } else if (accessibleObject instanceof java.lang.reflect.Method) {
            java.lang.reflect.Method method = (java.lang.reflect.Method) accessibleObject;
            java.lang.StringBuilder sb = new java.lang.StringBuilder(method.getName());
            m6155(method, sb);
            str = "method '" + method.getDeclaringClass().getName() + "#" + sb.toString() + "'";
        } else if (accessibleObject instanceof java.lang.reflect.Constructor) {
            str = "constructor '" + m6156((java.lang.reflect.Constructor) accessibleObject) + "'";
        } else {
            str = "<unknown AccessibleObject> " + accessibleObject.toString();
        }
        if (!z || !java.lang.Character.isLowerCase(str.charAt(0))) {
            return str;
        }
        return java.lang.Character.toUpperCase(str.charAt(0)) + str.substring(1);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static java.lang.String[] m6160(java.lang.Class<?> cls) {
        return f6352.mo6167(cls);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.lang.RuntimeException m6161(java.lang.ReflectiveOperationException reflectiveOperationException) {
        throw new java.lang.RuntimeException("Unexpected ReflectiveOperationException occurred (Gson 2.11.0). To support Java records, reflection is utilized to read out information about records. All these invocations happens after it is established that records exist in the JVM. This exception is unexpected behavior.", reflectiveOperationException);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static boolean m6162(java.lang.Class<?> cls) {
        if (m6154(cls)) {
            return false;
        }
        return cls.isAnonymousClass() || cls.isLocalClass();
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static java.lang.String m6163(java.lang.Exception exc) {
        if (!exc.getClass().getName().equals("java.lang.reflect.InaccessibleObjectException")) {
            return "";
        }
        java.lang.String message = exc.getMessage();
        return "\nSee " + p059.C1366.m6216((message == null || !message.contains("to module com.google.gson")) ? "reflection-inaccessible" : "reflection-inaccessible-to-module-gson");
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static boolean m6164(java.lang.Class<?> cls) {
        return f6352.mo6169(cls);
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static java.lang.RuntimeException m6165(java.lang.IllegalAccessException illegalAccessException) {
        throw new java.lang.RuntimeException("Unexpected IllegalAccessException occurred (Gson 2.11.0). Certain ReflectionAccessFilter features require Java >= 9 to work correctly. If you are not using ReflectionAccessFilter, report this to the Gson maintainers.", illegalAccessException);
    }
}
