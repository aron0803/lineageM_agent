package p075;

/* JADX INFO: renamed from: ⰱ.䅮, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1669 implements p105.InterfaceC2207 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p059.C1376 f8404;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p105.InterfaceC2202 f8405;

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final java.util.List<p105.InterfaceC2199> f8406;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p059.C1401 f8407;

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final p075.C1663 f8408;

    /* JADX INFO: renamed from: ⰱ.䅮$ᡋ, reason: contains not printable characters */
    public class C1670 extends p075.C1669.AbstractC1675 {

        /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
        public final /* synthetic */ boolean f8409;

        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
        public final /* synthetic */ boolean f8410;

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public final /* synthetic */ p105.AbstractC2162 f8411;

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public final /* synthetic */ p105.AbstractC2162 f8412;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final /* synthetic */ boolean f8413;

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public final /* synthetic */ java.lang.reflect.Method f8415;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C1670(java.lang.String str, java.lang.reflect.Field field, boolean z, java.lang.reflect.Method method, p105.AbstractC2162 abstractC2162, p105.AbstractC2162 abstractC2163, boolean z2, boolean z3) {
            super(str, field);
            this.f8413 = z;
            this.f8415 = method;
            this.f8411 = abstractC2162;
            this.f8412 = abstractC2163;
            this.f8409 = z2;
            this.f8410 = z3;
        }

        @Override // p075.C1669.AbstractC1675
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void mo6883(p054.C1325 c1325, java.lang.Object obj) throws java.lang.IllegalAccessException {
            java.lang.Object objMo4962 = this.f8412.mo4962(c1325);
            if (objMo4962 == null && this.f8409) {
                return;
            }
            if (this.f8413) {
                p075.C1669.m6877(obj, this.f8425);
            } else if (this.f8410) {
                throw new p105.C2203("Cannot set value of 'static final' " + p057.C1339.m6159(this.f8425, false));
            }
            this.f8425.set(obj, objMo4962);
        }

        @Override // p075.C1669.AbstractC1675
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void mo6884(p054.C1324 c1324, java.lang.Object obj) throws java.lang.IllegalAccessException {
            java.lang.Object objInvoke;
            if (this.f8413) {
                java.lang.reflect.Method method = this.f8415;
                if (method == null) {
                    p075.C1669.m6877(obj, this.f8425);
                } else {
                    p075.C1669.m6877(obj, method);
                }
            }
            java.lang.reflect.Method method2 = this.f8415;
            if (method2 != null) {
                try {
                    objInvoke = method2.invoke(obj, null);
                } catch (java.lang.reflect.InvocationTargetException e) {
                    throw new p105.C2203("Accessor " + p057.C1339.m6159(this.f8415, false) + " threw exception", e.getCause());
                }
            } else {
                objInvoke = this.f8425.get(obj);
            }
            if (objInvoke == obj) {
                return;
            }
            c1324.mo6064(this.f8427);
            this.f8411.mo4964(c1324, objInvoke);
        }

        @Override // p075.C1669.AbstractC1675
        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public void mo6885(p054.C1325 c1325, int i, java.lang.Object[] objArr) {
            java.lang.Object objMo4962 = this.f8412.mo4962(c1325);
            if (objMo4962 != null || !this.f8409) {
                objArr[i] = objMo4962;
                return;
            }
            throw new p105.C2168("null is not allowed as value for record component '" + this.f8426 + "' of primitive type; at path " + c1325.m6118());
        }
    }

    /* JADX INFO: renamed from: ⰱ.䅮$ⰼ, reason: contains not printable characters */
    public static abstract class AbstractC1671<T, A> extends p105.AbstractC2162<T> {

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final p075.C1669.C1672 f8416;

        public AbstractC1671(p075.C1669.C1672 c1672) {
            this.f8416 = c1672;
        }

        @Override // p105.AbstractC2162
        /* JADX INFO: renamed from: ᡋ */
        public T mo4962(p054.C1325 c1325) throws java.io.IOException {
            if (c1325.m6109() == p054.EnumC1323.NULL) {
                c1325.m6101();
                return null;
            }
            A aMo6888 = mo6888();
            java.util.Map<java.lang.String, p075.C1669.AbstractC1675> map = this.f8416.f8419;
            try {
                c1325.m6094();
                while (c1325.m6114()) {
                    p075.C1669.AbstractC1675 abstractC1675 = map.get(c1325.m6088());
                    if (abstractC1675 == null) {
                        c1325.m6120();
                    } else {
                        mo6887(aMo6888, c1325, abstractC1675);
                    }
                }
                c1325.m6092();
                return mo6886(aMo6888);
            } catch (java.lang.IllegalAccessException e) {
                throw p057.C1339.m6165(e);
            } catch (java.lang.IllegalStateException e2) {
                throw new p105.C2194(e2);
            }
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public abstract T mo6886(A a);

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public abstract void mo6887(A a, p054.C1325 c1325, p075.C1669.AbstractC1675 abstractC1675);

        @Override // p105.AbstractC2162
        /* JADX INFO: renamed from: 㷘 */
        public void mo4964(p054.C1324 c1324, T t) throws java.io.IOException {
            if (t == null) {
                c1324.mo6068();
                return;
            }
            c1324.mo6055();
            try {
                java.util.Iterator<p075.C1669.AbstractC1675> it = this.f8416.f8418.iterator();
                while (it.hasNext()) {
                    it.next().mo6884(c1324, t);
                }
                c1324.mo6078();
            } catch (java.lang.IllegalAccessException e) {
                throw p057.C1339.m6165(e);
            }
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public abstract A mo6888();
    }

    /* JADX INFO: renamed from: ⰱ.䅮$ⱍ, reason: contains not printable characters */
    public static class C1672 {

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public static final p075.C1669.C1672 f8417 = new p075.C1669.C1672(java.util.Collections.EMPTY_MAP, java.util.Collections.EMPTY_LIST);

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.util.List<p075.C1669.AbstractC1675> f8418;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.util.Map<java.lang.String, p075.C1669.AbstractC1675> f8419;

        public C1672(java.util.Map<java.lang.String, p075.C1669.AbstractC1675> map, java.util.List<p075.C1669.AbstractC1675> list) {
            this.f8419 = map;
            this.f8418 = list;
        }
    }

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: ⰱ.䅮$Ⲩ, reason: contains not printable characters */
    public class C1673<T> extends p105.AbstractC2162<T> {
        public C1673() {
        }

        public java.lang.String toString() {
            return "AnonymousOrNonStaticLocalClassAdapter";
        }

        @Override // p105.AbstractC2162
        /* JADX INFO: renamed from: ᡋ */
        public T mo4962(p054.C1325 c1325) throws java.io.IOException {
            c1325.m6120();
            return null;
        }

        @Override // p105.AbstractC2162
        /* JADX INFO: renamed from: 㷘 */
        public void mo4964(p054.C1324 c1324, T t) throws java.io.IOException {
            c1324.mo6068();
        }
    }

    /* JADX INFO: renamed from: ⰱ.䅮$㫗, reason: contains not printable characters */
    public static final class C1674<T> extends p075.C1669.AbstractC1671<T, java.lang.Object[]> {

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public static final java.util.Map<java.lang.Class<?>, java.lang.Object> f8421 = m6889();

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.lang.reflect.Constructor<T> f8422;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final java.lang.Object[] f8423;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final java.util.Map<java.lang.String, java.lang.Integer> f8424;

        public C1674(java.lang.Class<T> cls, p075.C1669.C1672 c1672, boolean z) {
            super(c1672);
            this.f8424 = new java.util.HashMap();
            java.lang.reflect.Constructor<T> constructorM6153 = p057.C1339.m6153(cls);
            this.f8422 = constructorM6153;
            if (z) {
                p075.C1669.m6877(null, constructorM6153);
            } else {
                p057.C1339.m6152(constructorM6153);
            }
            java.lang.String[] strArrM6160 = p057.C1339.m6160(cls);
            for (int i = 0; i < strArrM6160.length; i++) {
                this.f8424.put(strArrM6160[i], java.lang.Integer.valueOf(i));
            }
            java.lang.Class<?>[] parameterTypes = this.f8422.getParameterTypes();
            this.f8423 = new java.lang.Object[parameterTypes.length];
            for (int i2 = 0; i2 < parameterTypes.length; i2++) {
                this.f8423[i2] = f8421.get(parameterTypes[i2]);
            }
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public static java.util.Map<java.lang.Class<?>, java.lang.Object> m6889() {
            java.util.HashMap map = new java.util.HashMap();
            map.put(java.lang.Byte.TYPE, (byte) 0);
            map.put(java.lang.Short.TYPE, (short) 0);
            map.put(java.lang.Integer.TYPE, 0);
            map.put(java.lang.Long.TYPE, 0L);
            map.put(java.lang.Float.TYPE, java.lang.Float.valueOf(0.0f));
            map.put(java.lang.Double.TYPE, java.lang.Double.valueOf(0.0d));
            map.put(java.lang.Character.TYPE, (char) 0);
            map.put(java.lang.Boolean.TYPE, java.lang.Boolean.FALSE);
            return map;
        }

        @Override // p075.C1669.AbstractC1671
        /* JADX INFO: renamed from: Խ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public java.lang.Object[] mo6888() {
            return (java.lang.Object[]) this.f8423.clone();
        }

        @Override // p075.C1669.AbstractC1671
        /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public T mo6886(java.lang.Object[] objArr) {
            try {
                return this.f8422.newInstance(objArr);
            } catch (java.lang.IllegalAccessException e) {
                throw p057.C1339.m6165(e);
            } catch (java.lang.IllegalArgumentException e2) {
                e = e2;
                throw new java.lang.RuntimeException("Failed to invoke constructor '" + p057.C1339.m6156(this.f8422) + "' with args " + java.util.Arrays.toString(objArr), e);
            } catch (java.lang.InstantiationException e3) {
                e = e3;
                throw new java.lang.RuntimeException("Failed to invoke constructor '" + p057.C1339.m6156(this.f8422) + "' with args " + java.util.Arrays.toString(objArr), e);
            } catch (java.lang.reflect.InvocationTargetException e4) {
                throw new java.lang.RuntimeException("Failed to invoke constructor '" + p057.C1339.m6156(this.f8422) + "' with args " + java.util.Arrays.toString(objArr), e4.getCause());
            }
        }

        @Override // p075.C1669.AbstractC1671
        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters and merged with bridge method [inline-methods] */
        public void mo6887(java.lang.Object[] objArr, p054.C1325 c1325, p075.C1669.AbstractC1675 abstractC1675) {
            java.lang.Integer num = this.f8424.get(abstractC1675.f8426);
            if (num != null) {
                abstractC1675.mo6885(c1325, num.intValue(), objArr);
                return;
            }
            throw new java.lang.IllegalStateException("Could not find the index in the constructor '" + p057.C1339.m6156(this.f8422) + "' for field with name '" + abstractC1675.f8426 + "', unable to determine which argument in the constructor the field corresponds to. This is unexpected behavior, as we expect the RecordComponents to have the same names as the fields in the Java class, and that the order of the RecordComponents is the same as the order of the canonical constructor parameters.");
        }
    }

    /* JADX INFO: renamed from: ⰱ.䅮$㷘, reason: contains not printable characters */
    public static abstract class AbstractC1675 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.lang.reflect.Field f8425;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final java.lang.String f8426;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final java.lang.String f8427;

        public AbstractC1675(java.lang.String str, java.lang.reflect.Field field) {
            this.f8427 = str;
            this.f8425 = field;
            this.f8426 = field.getName();
        }

        /* JADX INFO: renamed from: ᡋ */
        public abstract void mo6883(p054.C1325 c1325, java.lang.Object obj);

        /* JADX INFO: renamed from: ⰼ */
        public abstract void mo6884(p054.C1324 c1324, java.lang.Object obj);

        /* JADX INFO: renamed from: Ⲩ */
        public abstract void mo6885(p054.C1325 c1325, int i, java.lang.Object[] objArr);
    }

    public C1669(p059.C1376 c1376, p105.InterfaceC2202 interfaceC2202, p059.C1401 c1401, p075.C1663 c1663, java.util.List<p105.InterfaceC2199> list) {
        this.f8404 = c1376;
        this.f8405 = interfaceC2202;
        this.f8407 = c1401;
        this.f8408 = c1663;
        this.f8406 = list;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static <M extends java.lang.reflect.AccessibleObject & java.lang.reflect.Member> void m6877(java.lang.Object obj, M m) {
        if (java.lang.reflect.Modifier.isStatic(m.getModifiers())) {
            obj = null;
        }
        if (p059.C1405.m6269(m, obj)) {
            return;
        }
        throw new p105.C2203(p057.C1339.m6159(m, true) + " is not accessible and ReflectionAccessFilter does not permit making it accessible. Register a TypeAdapter for the declaring type, adjust the access filter or increase the visibility of the element and its declaring type.");
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static java.lang.IllegalArgumentException m6878(java.lang.Class<?> cls, java.lang.String str, java.lang.reflect.Field field, java.lang.reflect.Field field2) {
        throw new java.lang.IllegalArgumentException("Class " + cls.getName() + " declares multiple JSON fields named '" + str + "'; conflict is caused by fields " + p057.C1339.m6157(field) + " and " + p057.C1339.m6157(field2) + "\nSee " + p059.C1366.m6216("duplicate-fields"));
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public final boolean m6879(java.lang.reflect.Field field, boolean z) {
        return !this.f8407.m6264(field, z);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public final p075.C1669.C1672 m6880(p105.C2181 c2181, p083.C1735<?> c1735, java.lang.Class<?> cls, boolean z, boolean z2) {
        boolean z3;
        p083.C1735<?> c1736;
        boolean z4;
        int i;
        int i2;
        p075.C1669.AbstractC1675 abstractC1675;
        if (cls.isInterface()) {
            return p075.C1669.C1672.f8417;
        }
        java.util.LinkedHashMap linkedHashMap = new java.util.LinkedHashMap();
        java.util.LinkedHashMap linkedHashMap2 = new java.util.LinkedHashMap();
        p083.C1735<?> c1735M7078 = c1735;
        boolean z5 = z;
        java.lang.Class<?> clsM7082 = cls;
        while (clsM7082 != java.lang.Object.class) {
            java.lang.reflect.Field[] declaredFields = clsM7082.getDeclaredFields();
            boolean z6 = true;
            boolean z7 = false;
            if (clsM7082 != cls && declaredFields.length > 0) {
                p105.InterfaceC2199.EnumC2200 enumC2200M6268 = p059.C1405.m6268(this.f8406, clsM7082);
                if (enumC2200M6268 == p105.InterfaceC2199.EnumC2200.BLOCK_ALL) {
                    throw new p105.C2203("ReflectionAccessFilter does not permit using reflection for " + clsM7082 + " (supertype of " + cls + "). Register a TypeAdapter for this type or adjust the access filter.");
                }
                z5 = enumC2200M6268 == p105.InterfaceC2199.EnumC2200.BLOCK_INACCESSIBLE;
            }
            boolean z8 = z5;
            int length = declaredFields.length;
            int i3 = 0;
            while (i3 < length) {
                int i4 = i3;
                java.lang.reflect.Field field = declaredFields[i4];
                boolean zM6879 = this.m6879(field, z6);
                boolean zM68710 = this.m6879(field, z7);
                if (zM6879 || zM68710) {
                    java.lang.reflect.Method methodM6150 = null;
                    if (!z2) {
                        z3 = zM68710;
                    } else if (java.lang.reflect.Modifier.isStatic(field.getModifiers())) {
                        z3 = z7;
                    } else {
                        methodM6150 = p057.C1339.m6150(clsM7082, field);
                        if (!z8) {
                            p057.C1339.m6152(methodM6150);
                        }
                        if (methodM6150.getAnnotation(p106.InterfaceC2210.class) != null && field.getAnnotation(p106.InterfaceC2210.class) == null) {
                            throw new p105.C2203("@SerializedName on " + p057.C1339.m6159(methodM6150, z7) + " is not supported");
                        }
                        z3 = zM68710;
                    }
                    if (!z8 && methodM6150 == null) {
                        p057.C1339.m6152(field);
                    }
                    java.lang.reflect.Type typeM6225 = p059.C1372.m6225(c1735M7078.m7083(), clsM7082, field.getGenericType());
                    java.util.List<java.lang.String> listM6881 = this.m6881(field);
                    c1736 = c1735M7078;
                    z4 = false;
                    java.lang.String str = listM6881.get(0);
                    i = i4;
                    i2 = length;
                    p075.C1669.AbstractC1675 abstractC1675M6882 = this.m6882(c2181, field, methodM6150, str, p083.C1735.m7078(typeM6225), zM6879, z8);
                    if (z3) {
                        for (java.lang.String str2 : listM6881) {
                            p075.C1669.AbstractC1675 abstractC1676 = (p075.C1669.AbstractC1675) linkedHashMap.put(str2, abstractC1675M6882);
                            if (abstractC1676 != null) {
                                throw m6878(cls, str2, abstractC1676.f8425, field);
                            }
                        }
                    }
                    if (zM6879 && (abstractC1675 = (p075.C1669.AbstractC1675) linkedHashMap2.put(str, abstractC1675M6882)) != null) {
                        throw m6878(cls, str, abstractC1675.f8425, field);
                    }
                } else {
                    i2 = length;
                    i = i4;
                    c1736 = c1735M7078;
                    z4 = z7;
                }
                i3 = i + 1;
                this = this;
                z7 = z4;
                c1735M7078 = c1736;
                length = i2;
                z6 = true;
            }
            c1735M7078 = p083.C1735.m7078(p059.C1372.m6225(c1735M7078.m7083(), clsM7082, clsM7082.getGenericSuperclass()));
            clsM7082 = c1735M7078.m7082();
            z5 = z8;
        }
        return new p075.C1669.C1672(linkedHashMap, new java.util.ArrayList(linkedHashMap2.values()));
    }

    @Override // p105.InterfaceC2207
    /* JADX INFO: renamed from: Ⲩ */
    public <T> p105.AbstractC2162<T> mo4966(p105.C2181 c2181, p083.C1735<T> c1735) {
        java.lang.Class<? super T> clsM7082 = c1735.m7082();
        if (!java.lang.Object.class.isAssignableFrom(clsM7082)) {
            return null;
        }
        if (p057.C1339.m6162(clsM7082)) {
            return new p075.C1669.C1673();
        }
        p105.InterfaceC2199.EnumC2200 enumC2200M6268 = p059.C1405.m6268(this.f8406, clsM7082);
        if (enumC2200M6268 != p105.InterfaceC2199.EnumC2200.BLOCK_ALL) {
            boolean z = enumC2200M6268 == p105.InterfaceC2199.EnumC2200.BLOCK_INACCESSIBLE;
            return p057.C1339.m6164(clsM7082) ? new p075.C1669.C1674(clsM7082, m6880(c2181, c1735, clsM7082, z, true), z) : new p075.C1669.C1676(this.f8404.m6250(c1735), m6880(c2181, c1735, clsM7082, z, false));
        }
        throw new p105.C2203("ReflectionAccessFilter does not permit using reflection for " + clsM7082 + ". Register a TypeAdapter for this type or adjust the access filter.");
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public final java.util.List<java.lang.String> m6881(java.lang.reflect.Field field) {
        p106.InterfaceC2210 interfaceC2210 = (p106.InterfaceC2210) field.getAnnotation(p106.InterfaceC2210.class);
        if (interfaceC2210 == null) {
            return java.util.Collections.singletonList(this.f8405.mo7897(field));
        }
        java.lang.String strValue = interfaceC2210.value();
        java.lang.String[] strArrAlternate = interfaceC2210.alternate();
        if (strArrAlternate.length == 0) {
            return java.util.Collections.singletonList(strValue);
        }
        java.util.ArrayList arrayList = new java.util.ArrayList(strArrAlternate.length + 1);
        arrayList.add(strValue);
        java.util.Collections.addAll(arrayList, strArrAlternate);
        return arrayList;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final p075.C1669.AbstractC1675 m6882(p105.C2181 c2181, java.lang.reflect.Field field, java.lang.reflect.Method method, java.lang.String str, p083.C1735<?> c1735, boolean z, boolean z2) {
        p105.AbstractC2162<?> c1677;
        boolean zM6267 = p059.C1403.m6267(c1735.m7082());
        int modifiers = field.getModifiers();
        boolean z3 = false;
        if (java.lang.reflect.Modifier.isStatic(modifiers) && java.lang.reflect.Modifier.isFinal(modifiers)) {
            z3 = true;
        }
        p106.InterfaceC2209 interfaceC2209 = (p106.InterfaceC2209) field.getAnnotation(p106.InterfaceC2209.class);
        p105.AbstractC2162<?> abstractC2162M6873 = interfaceC2209 != null ? this.f8408.m6873(this.f8404, c2181, c1735, interfaceC2209, false) : null;
        boolean z4 = abstractC2162M6873 != null;
        if (abstractC2162M6873 == null) {
            abstractC2162M6873 = c2181.m7920(c1735);
        }
        p105.AbstractC2162<?> abstractC2162 = abstractC2162M6873;
        if (z) {
            c1677 = z4 ? abstractC2162 : new p075.C1677<>(c2181, abstractC2162, c1735.m7083());
        } else {
            c1677 = abstractC2162;
        }
        return new p075.C1669.C1670(str, field, z2, method, c1677, abstractC2162, zM6267, z3);
    }

    /* JADX INFO: renamed from: ⰱ.䅮$䊌, reason: contains not printable characters */
    public static final class C1676<T> extends p075.C1669.AbstractC1671<T, T> {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final p059.InterfaceC1404<T> f8428;

        public C1676(p059.InterfaceC1404<T> interfaceC1404, p075.C1669.C1672 c1672) {
            super(c1672);
            this.f8428 = interfaceC1404;
        }

        @Override // p075.C1669.AbstractC1671
        /* JADX INFO: renamed from: 㫗 */
        public void mo6887(T t, p054.C1325 c1325, p075.C1669.AbstractC1675 abstractC1675) {
            abstractC1675.mo6883(c1325, t);
        }

        @Override // p075.C1669.AbstractC1671
        /* JADX INFO: renamed from: 䊌 */
        public T mo6888() {
            return this.f8428.mo6252();
        }

        @Override // p075.C1669.AbstractC1671
        /* JADX INFO: renamed from: ⱍ */
        public T mo6886(T t) {
            return t;
        }
    }
}
