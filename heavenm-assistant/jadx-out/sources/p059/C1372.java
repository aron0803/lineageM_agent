package p059;

/* JADX INFO: renamed from: ᮋ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1372 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static final java.lang.reflect.Type[] f6417 = new java.lang.reflect.Type[0];

    /* JADX INFO: renamed from: ᮋ.ᡋ$ᡋ, reason: contains not printable characters */
    public static final class C1373 implements java.lang.reflect.ParameterizedType, java.io.Serializable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.lang.reflect.Type f6418;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final java.lang.reflect.Type f6419;

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public final java.lang.reflect.Type[] f6420;

        public C1373(java.lang.reflect.Type type, java.lang.reflect.Type type2, java.lang.reflect.Type... typeArr) {
            java.util.Objects.requireNonNull(type2);
            if (type == null && p059.C1372.m6227(type2)) {
                throw new java.lang.IllegalArgumentException("Must specify owner type for " + type2);
            }
            this.f6418 = type == null ? null : p059.C1372.m6230(type);
            this.f6419 = p059.C1372.m6230(type2);
            java.lang.reflect.Type[] typeArr2 = (java.lang.reflect.Type[]) typeArr.clone();
            this.f6420 = typeArr2;
            int length = typeArr2.length;
            for (int i = 0; i < length; i++) {
                java.util.Objects.requireNonNull(this.f6420[i]);
                p059.C1372.m6231(this.f6420[i]);
                java.lang.reflect.Type[] typeArr3 = this.f6420;
                typeArr3[i] = p059.C1372.m6230(typeArr3[i]);
            }
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static int m6245(java.lang.Object obj) {
            if (obj != null) {
                return obj.hashCode();
            }
            return 0;
        }

        public boolean equals(java.lang.Object obj) {
            return (obj instanceof java.lang.reflect.ParameterizedType) && p059.C1372.m6232(this, (java.lang.reflect.ParameterizedType) obj);
        }

        @Override // java.lang.reflect.ParameterizedType
        public java.lang.reflect.Type[] getActualTypeArguments() {
            return (java.lang.reflect.Type[]) this.f6420.clone();
        }

        @Override // java.lang.reflect.ParameterizedType
        public java.lang.reflect.Type getOwnerType() {
            return this.f6418;
        }

        @Override // java.lang.reflect.ParameterizedType
        public java.lang.reflect.Type getRawType() {
            return this.f6419;
        }

        public int hashCode() {
            return (java.util.Arrays.hashCode(this.f6420) ^ this.f6419.hashCode()) ^ m6245(this.f6418);
        }

        public java.lang.String toString() {
            int length = this.f6420.length;
            if (length == 0) {
                return p059.C1372.m6237(this.f6419);
            }
            java.lang.StringBuilder sb = new java.lang.StringBuilder((length + 1) * 30);
            sb.append(p059.C1372.m6237(this.f6419));
            sb.append("<");
            sb.append(p059.C1372.m6237(this.f6420[0]));
            for (int i = 1; i < length; i++) {
                sb.append(", ");
                sb.append(p059.C1372.m6237(this.f6420[i]));
            }
            sb.append(">");
            return sb.toString();
        }
    }

    /* JADX INFO: renamed from: ᮋ.ᡋ$ⰼ, reason: contains not printable characters */
    public static final class C1374 implements java.lang.reflect.WildcardType, java.io.Serializable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.lang.reflect.Type f6421;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final java.lang.reflect.Type f6422;

        public C1374(java.lang.reflect.Type[] typeArr, java.lang.reflect.Type[] typeArr2) {
            p059.C1398.m6253(typeArr2.length <= 1);
            p059.C1398.m6253(typeArr.length == 1);
            if (typeArr2.length != 1) {
                java.util.Objects.requireNonNull(typeArr[0]);
                p059.C1372.m6231(typeArr[0]);
                this.f6422 = null;
                this.f6421 = p059.C1372.m6230(typeArr[0]);
                return;
            }
            java.util.Objects.requireNonNull(typeArr2[0]);
            p059.C1372.m6231(typeArr2[0]);
            p059.C1398.m6253(typeArr[0] == java.lang.Object.class);
            this.f6422 = p059.C1372.m6230(typeArr2[0]);
            this.f6421 = java.lang.Object.class;
        }

        public boolean equals(java.lang.Object obj) {
            return (obj instanceof java.lang.reflect.WildcardType) && p059.C1372.m6232(this, (java.lang.reflect.WildcardType) obj);
        }

        @Override // java.lang.reflect.WildcardType
        public java.lang.reflect.Type[] getLowerBounds() {
            java.lang.reflect.Type type = this.f6422;
            return type != null ? new java.lang.reflect.Type[]{type} : p059.C1372.f6417;
        }

        @Override // java.lang.reflect.WildcardType
        public java.lang.reflect.Type[] getUpperBounds() {
            return new java.lang.reflect.Type[]{this.f6421};
        }

        public int hashCode() {
            java.lang.reflect.Type type = this.f6422;
            return (type != null ? type.hashCode() + 31 : 1) ^ (this.f6421.hashCode() + 31);
        }

        public java.lang.String toString() {
            if (this.f6422 != null) {
                return "? super " + p059.C1372.m6237(this.f6422);
            }
            if (this.f6421 == java.lang.Object.class) {
                return "?";
            }
            return "? extends " + p059.C1372.m6237(this.f6421);
        }
    }

    /* JADX INFO: renamed from: ᮋ.ᡋ$Ⲩ, reason: contains not printable characters */
    public static final class C1375 implements java.lang.reflect.GenericArrayType, java.io.Serializable {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.lang.reflect.Type f6423;

        public C1375(java.lang.reflect.Type type) {
            java.util.Objects.requireNonNull(type);
            this.f6423 = p059.C1372.m6230(type);
        }

        public boolean equals(java.lang.Object obj) {
            return (obj instanceof java.lang.reflect.GenericArrayType) && p059.C1372.m6232(this, (java.lang.reflect.GenericArrayType) obj);
        }

        @Override // java.lang.reflect.GenericArrayType
        public java.lang.reflect.Type getGenericComponentType() {
            return this.f6423;
        }

        public int hashCode() {
            return this.f6423.hashCode();
        }

        public java.lang.String toString() {
            return p059.C1372.m6237(this.f6423) + "[]";
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static java.lang.reflect.Type m6224(java.lang.reflect.Type type, java.lang.Class<?> cls) {
        java.lang.reflect.Type typeM6240 = m6240(type, cls, java.util.Collection.class);
        return typeM6240 instanceof java.lang.reflect.ParameterizedType ? ((java.lang.reflect.ParameterizedType) typeM6240).getActualTypeArguments()[0] : java.lang.Object.class;
    }

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public static java.lang.reflect.Type m6225(java.lang.reflect.Type type, java.lang.Class<?> cls, java.lang.reflect.Type type2) {
        return m6241(type, cls, type2, new java.util.HashMap());
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public static java.lang.reflect.Type m6226(java.lang.reflect.Type type, java.lang.Class<?> cls, java.lang.reflect.TypeVariable<?> typeVariable) {
        java.lang.Class<?> clsM6239 = m6239(typeVariable);
        if (clsM6239 != null) {
            java.lang.reflect.Type typeM6228 = m6228(type, cls, clsM6239);
            if (typeM6228 instanceof java.lang.reflect.ParameterizedType) {
                return ((java.lang.reflect.ParameterizedType) typeM6228).getActualTypeArguments()[m6243(clsM6239.getTypeParameters(), typeVariable)];
            }
        }
        return typeVariable;
    }

    /* JADX INFO: renamed from: ᔫ, reason: contains not printable characters */
    public static boolean m6227(java.lang.reflect.Type type) {
        if (type instanceof java.lang.Class) {
            java.lang.Class cls = (java.lang.Class) type;
            if (!java.lang.reflect.Modifier.isStatic(cls.getModifiers()) && cls.getDeclaringClass() != null) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static java.lang.reflect.Type m6228(java.lang.reflect.Type type, java.lang.Class<?> cls, java.lang.Class<?> cls2) {
        if (cls2 == cls) {
            return type;
        }
        if (cls2.isInterface()) {
            java.lang.Class<?>[] interfaces = cls.getInterfaces();
            int length = interfaces.length;
            for (int i = 0; i < length; i++) {
                java.lang.Class<?> cls3 = interfaces[i];
                if (cls3 == cls2) {
                    return cls.getGenericInterfaces()[i];
                }
                if (cls2.isAssignableFrom(cls3)) {
                    return m6228(cls.getGenericInterfaces()[i], interfaces[i], cls2);
                }
            }
        }
        if (!cls.isInterface()) {
            while (cls != java.lang.Object.class) {
                java.lang.Class<? super java.lang.Object> superclass = cls.getSuperclass();
                if (superclass == cls2) {
                    return cls.getGenericSuperclass();
                }
                if (cls2.isAssignableFrom(superclass)) {
                    return m6228(cls.getGenericSuperclass(), superclass, cls2);
                }
                cls = superclass;
            }
        }
        return cls2;
    }

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public static java.lang.reflect.ParameterizedType m6229(java.lang.reflect.Type type, java.lang.reflect.Type type2, java.lang.reflect.Type... typeArr) {
        return new p059.C1372.C1373(type, type2, typeArr);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static java.lang.reflect.Type m6230(java.lang.reflect.Type type) {
        if (type instanceof java.lang.Class) {
            java.lang.Class cls = (java.lang.Class) type;
            return cls.isArray() ? new p059.C1372.C1375(m6230(cls.getComponentType())) : cls;
        }
        if (type instanceof java.lang.reflect.ParameterizedType) {
            java.lang.reflect.ParameterizedType parameterizedType = (java.lang.reflect.ParameterizedType) type;
            return new p059.C1372.C1373(parameterizedType.getOwnerType(), parameterizedType.getRawType(), parameterizedType.getActualTypeArguments());
        }
        if (type instanceof java.lang.reflect.GenericArrayType) {
            return new p059.C1372.C1375(((java.lang.reflect.GenericArrayType) type).getGenericComponentType());
        }
        if (!(type instanceof java.lang.reflect.WildcardType)) {
            return type;
        }
        java.lang.reflect.WildcardType wildcardType = (java.lang.reflect.WildcardType) type;
        return new p059.C1372.C1374(wildcardType.getUpperBounds(), wildcardType.getLowerBounds());
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static void m6231(java.lang.reflect.Type type) {
        p059.C1398.m6253(((type instanceof java.lang.Class) && ((java.lang.Class) type).isPrimitive()) ? false : true);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public static boolean m6232(java.lang.reflect.Type type, java.lang.reflect.Type type2) {
        if (type == type2) {
            return true;
        }
        if (type instanceof java.lang.Class) {
            return type.equals(type2);
        }
        if (type instanceof java.lang.reflect.ParameterizedType) {
            if (!(type2 instanceof java.lang.reflect.ParameterizedType)) {
                return false;
            }
            java.lang.reflect.ParameterizedType parameterizedType = (java.lang.reflect.ParameterizedType) type;
            java.lang.reflect.ParameterizedType parameterizedType2 = (java.lang.reflect.ParameterizedType) type2;
            return m6244(parameterizedType.getOwnerType(), parameterizedType2.getOwnerType()) && parameterizedType.getRawType().equals(parameterizedType2.getRawType()) && java.util.Arrays.equals(parameterizedType.getActualTypeArguments(), parameterizedType2.getActualTypeArguments());
        }
        if (type instanceof java.lang.reflect.GenericArrayType) {
            if (type2 instanceof java.lang.reflect.GenericArrayType) {
                return m6232(((java.lang.reflect.GenericArrayType) type).getGenericComponentType(), ((java.lang.reflect.GenericArrayType) type2).getGenericComponentType());
            }
            return false;
        }
        if (type instanceof java.lang.reflect.WildcardType) {
            if (!(type2 instanceof java.lang.reflect.WildcardType)) {
                return false;
            }
            java.lang.reflect.WildcardType wildcardType = (java.lang.reflect.WildcardType) type;
            java.lang.reflect.WildcardType wildcardType2 = (java.lang.reflect.WildcardType) type2;
            return java.util.Arrays.equals(wildcardType.getUpperBounds(), wildcardType2.getUpperBounds()) && java.util.Arrays.equals(wildcardType.getLowerBounds(), wildcardType2.getLowerBounds());
        }
        if (!(type instanceof java.lang.reflect.TypeVariable) || !(type2 instanceof java.lang.reflect.TypeVariable)) {
            return false;
        }
        java.lang.reflect.TypeVariable typeVariable = (java.lang.reflect.TypeVariable) type;
        java.lang.reflect.TypeVariable typeVariable2 = (java.lang.reflect.TypeVariable) type2;
        return java.util.Objects.equals(typeVariable.getGenericDeclaration(), typeVariable2.getGenericDeclaration()) && typeVariable.getName().equals(typeVariable2.getName());
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static java.lang.reflect.GenericArrayType m6233(java.lang.reflect.Type type) {
        return new p059.C1372.C1375(type);
    }

    /* JADX INFO: renamed from: わ, reason: contains not printable characters */
    public static java.lang.reflect.WildcardType m6234(java.lang.reflect.Type type) {
        return new p059.C1372.C1374(type instanceof java.lang.reflect.WildcardType ? ((java.lang.reflect.WildcardType) type).getUpperBounds() : new java.lang.reflect.Type[]{type}, f6417);
    }

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public static java.lang.reflect.WildcardType m6235(java.lang.reflect.Type type) {
        return new p059.C1372.C1374(new java.lang.reflect.Type[]{java.lang.Object.class}, type instanceof java.lang.reflect.WildcardType ? ((java.lang.reflect.WildcardType) type).getLowerBounds() : new java.lang.reflect.Type[]{type});
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public static java.lang.reflect.Type m6236(java.lang.reflect.Type type) {
        return type instanceof java.lang.reflect.GenericArrayType ? ((java.lang.reflect.GenericArrayType) type).getGenericComponentType() : ((java.lang.Class) type).getComponentType();
    }

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public static java.lang.String m6237(java.lang.reflect.Type type) {
        return type instanceof java.lang.Class ? ((java.lang.Class) type).getName() : type.toString();
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public static java.lang.Class<?> m6238(java.lang.reflect.Type type) {
        if (type instanceof java.lang.Class) {
            return (java.lang.Class) type;
        }
        if (type instanceof java.lang.reflect.ParameterizedType) {
            java.lang.reflect.Type rawType = ((java.lang.reflect.ParameterizedType) type).getRawType();
            p059.C1398.m6253(rawType instanceof java.lang.Class);
            return (java.lang.Class) rawType;
        }
        if (type instanceof java.lang.reflect.GenericArrayType) {
            return java.lang.reflect.Array.newInstance(m6238(((java.lang.reflect.GenericArrayType) type).getGenericComponentType()), 0).getClass();
        }
        if (type instanceof java.lang.reflect.TypeVariable) {
            return java.lang.Object.class;
        }
        if (type instanceof java.lang.reflect.WildcardType) {
            return m6238(((java.lang.reflect.WildcardType) type).getUpperBounds()[0]);
        }
        throw new java.lang.IllegalArgumentException("Expected a Class, ParameterizedType, or GenericArrayType, but <" + type + "> is of type " + (type == null ? "null" : type.getClass().getName()));
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public static java.lang.Class<?> m6239(java.lang.reflect.TypeVariable<?> typeVariable) {
        java.lang.reflect.GenericDeclaration genericDeclaration = typeVariable.getGenericDeclaration();
        if (genericDeclaration instanceof java.lang.Class) {
            return (java.lang.Class) genericDeclaration;
        }
        return null;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public static java.lang.reflect.Type m6240(java.lang.reflect.Type type, java.lang.Class<?> cls, java.lang.Class<?> cls2) {
        if (type instanceof java.lang.reflect.WildcardType) {
            type = ((java.lang.reflect.WildcardType) type).getUpperBounds()[0];
        }
        p059.C1398.m6253(cls2.isAssignableFrom(cls));
        return m6225(type, cls, m6228(type, cls, cls2));
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0049  */
    /* JADX WARN: Code duplicated, block: B:27:0x004d  */
    /* JADX WARN: Code duplicated, block: B:30:0x005f  */
    /* JADX WARN: Code duplicated, block: B:31:0x0064  */
    /* JADX WARN: Code duplicated, block: B:33:0x006a  */
    /* JADX WARN: Code duplicated, block: B:35:0x0080  */
    /* JADX WARN: Code duplicated, block: B:37:0x008e A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:38:0x0090  */
    /* JADX WARN: Code duplicated, block: B:42:0x009f  */
    /* JADX WARN: Code duplicated, block: B:43:0x00a8  */
    /* JADX WARN: Code duplicated, block: B:45:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:47:0x00b9  */
    /* JADX WARN: Code duplicated, block: B:49:0x00c3 A[EDGE_INSN: B:49:0x00c3->B:55:0x00d9 BREAK  A[LOOP:0: B:3:0x0001->B:61:?]] */
    /* JADX WARN: Code duplicated, block: B:50:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:64:0x009a A[SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r11v0, types: [java.lang.reflect.Type] */
    /* JADX WARN: Type inference failed for: r11v1, types: [java.lang.reflect.Type] */
    /* JADX WARN: Type inference failed for: r11v10, types: [java.lang.Object, java.lang.reflect.Type] */
    /* JADX WARN: Type inference failed for: r11v11, types: [java.lang.reflect.Type] */
    /* JADX WARN: Type inference failed for: r11v2, types: [java.lang.reflect.WildcardType] */
    /* JADX WARN: Type inference failed for: r11v3, types: [java.lang.reflect.WildcardType] */
    /* JADX WARN: Type inference failed for: r11v4, types: [java.lang.reflect.WildcardType] */
    /* JADX WARN: Type inference failed for: r11v5, types: [java.lang.reflect.ParameterizedType] */
    /* JADX WARN: Type inference failed for: r11v6, types: [java.lang.reflect.GenericArrayType] */
    /* JADX WARN: Type inference failed for: r11v7 */
    /* JADX WARN: Type inference failed for: r11v9 */
    /* JADX WARN: Type inference failed for: r12v0, types: [java.util.Map, java.util.Map<java.lang.reflect.TypeVariable<?>, java.lang.reflect.Type>] */
    /* JADX WARN: Type inference failed for: r1v17 */
    /* JADX WARN: Type inference failed for: r1v19 */
    /* JADX INFO: renamed from: 䅗, reason: contains not printable characters */
    public static java.lang.reflect.Type m6241(java.lang.reflect.Type type, java.lang.Class<?> cls, java.lang.reflect.Type type2, java.util.Map<java.lang.reflect.TypeVariable<?>, java.lang.reflect.Type> map) {
        int i;
        java.lang.reflect.Type[] lowerBounds;
        java.lang.reflect.Type[] upperBounds;
        java.lang.reflect.Type typeM6241;
        java.lang.reflect.Type typeM6242;
        java.lang.reflect.Type typeM6243;
        boolean z;
        java.lang.reflect.Type[] actualTypeArguments;
        int length;
        java.lang.reflect.Type typeM6229;
        java.lang.reflect.Type typeM6244;
        java.lang.reflect.Type genericComponentType;
        java.lang.reflect.Type typeM6245;
        java.lang.reflect.TypeVariable typeVariable;
        java.lang.reflect.TypeVariable typeVariable2 = null;
        do {
            if (!(type2 instanceof java.lang.reflect.TypeVariable)) {
                if (!(type2 instanceof java.lang.Class)) {
                    if (type2 instanceof java.lang.reflect.GenericArrayType) {
                        if (type2 instanceof java.lang.reflect.ParameterizedType) {
                            if (type2 instanceof java.lang.reflect.WildcardType) {
                                break;
                            }
                            type2 = (java.lang.reflect.WildcardType) type2;
                            lowerBounds = type2.getLowerBounds();
                            upperBounds = type2.getUpperBounds();
                            if (lowerBounds.length == 1) {
                                if (upperBounds.length != 1) {
                                    break;
                                }
                                type2 = m6234(typeM6241);
                                break;
                            }
                            typeM6242 = m6241(type, cls, lowerBounds[0], map);
                            if (typeM6242 != lowerBounds[0]) {
                                break;
                            }
                            type2 = m6235(typeM6242);
                            break;
                        }
                        type2 = (java.lang.reflect.ParameterizedType) type2;
                        java.lang.reflect.Type ownerType = type2.getOwnerType();
                        typeM6243 = m6241(type, cls, ownerType, map);
                        z = !m6244(typeM6243, ownerType);
                        actualTypeArguments = type2.getActualTypeArguments();
                        length = actualTypeArguments.length;
                        for (i = 0; i < length; i++) {
                            typeM6244 = m6241(type, cls, actualTypeArguments[i], map);
                            if (m6244(typeM6244, actualTypeArguments[i])) {
                                if (!z) {
                                    actualTypeArguments = (java.lang.reflect.Type[]) actualTypeArguments.clone();
                                    z = true;
                                }
                                actualTypeArguments[i] = typeM6244;
                            }
                        }
                        if (z) {
                            break;
                        }
                        typeM6229 = m6229(typeM6243, type2.getRawType(), actualTypeArguments);
                        type2 = typeM6229;
                        break;
                    }
                    type2 = (java.lang.reflect.GenericArrayType) type2;
                    genericComponentType = type2.getGenericComponentType();
                    typeM6245 = m6241(type, cls, genericComponentType, map);
                    if (m6244(genericComponentType, typeM6245)) {
                        typeM6229 = m6233(typeM6245);
                        type2 = typeM6229;
                        break;
                    }
                    break;
                }
                java.lang.Class cls2 = (java.lang.Class) type2;
                if (!cls2.isArray()) {
                    if (type2 instanceof java.lang.reflect.GenericArrayType) {
                        if (type2 instanceof java.lang.reflect.ParameterizedType) {
                            if (type2 instanceof java.lang.reflect.WildcardType) {
                                break;
                            }
                            type2 = (java.lang.reflect.WildcardType) type2;
                            lowerBounds = type2.getLowerBounds();
                            upperBounds = type2.getUpperBounds();
                            if (lowerBounds.length == 1) {
                                if (upperBounds.length != 1 && (typeM6241 = m6241(type, cls, upperBounds[0], map)) != upperBounds[0]) {
                                    type2 = m6234(typeM6241);
                                    break;
                                }
                                break;
                                break;
                            }
                            typeM6242 = m6241(type, cls, lowerBounds[0], map);
                            if (typeM6242 != lowerBounds[0]) {
                                break;
                            }
                            type2 = m6235(typeM6242);
                            break;
                        }
                        type2 = (java.lang.reflect.ParameterizedType) type2;
                        java.lang.reflect.Type ownerType2 = type2.getOwnerType();
                        typeM6243 = m6241(type, cls, ownerType2, map);
                        z = !m6244(typeM6243, ownerType2);
                        actualTypeArguments = type2.getActualTypeArguments();
                        length = actualTypeArguments.length;
                        while (i < length) {
                            typeM6244 = m6241(type, cls, actualTypeArguments[i], map);
                            if (m6244(typeM6244, actualTypeArguments[i])) {
                                if (!z) {
                                    actualTypeArguments = (java.lang.reflect.Type[]) actualTypeArguments.clone();
                                    z = true;
                                }
                                actualTypeArguments[i] = typeM6244;
                            }
                        }
                        if (z) {
                            break;
                        }
                        typeM6229 = m6229(typeM6243, type2.getRawType(), actualTypeArguments);
                        type2 = typeM6229;
                        break;
                    }
                    type2 = (java.lang.reflect.GenericArrayType) type2;
                    genericComponentType = type2.getGenericComponentType();
                    typeM6245 = m6241(type, cls, genericComponentType, map);
                    if (m6244(genericComponentType, typeM6245)) {
                        break;
                    }
                    typeM6229 = m6233(typeM6245);
                    type2 = typeM6229;
                    break;
                }
                java.lang.Class<?> componentType = cls2.getComponentType();
                java.lang.reflect.Type typeM6246 = m6241(type, cls, componentType, map);
                if (!m6244(componentType, typeM6246)) {
                    typeM6229 = m6233(typeM6246);
                    type2 = typeM6229;
                    break;
                }
                type2 = cls2;
                break;
            }
            typeVariable = (java.lang.reflect.TypeVariable) type2;
            java.lang.reflect.Type type3 = (java.lang.reflect.Type) map.get(typeVariable);
            java.lang.Class cls3 = java.lang.Void.TYPE;
            if (type3 != null) {
                return type3 == cls3 ? type2 : type3;
            }
            map.put(typeVariable, cls3);
            if (typeVariable2 == null) {
                typeVariable2 = typeVariable;
            }
            type2 = m6226(type, cls, typeVariable);
        } while (type2 != typeVariable);
        if (typeVariable2 != null) {
            map.put(typeVariable2, type2);
        }
        return type2;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public static java.lang.reflect.Type[] m6242(java.lang.reflect.Type type, java.lang.Class<?> cls) {
        if (type == java.util.Properties.class) {
            return new java.lang.reflect.Type[]{java.lang.String.class, java.lang.String.class};
        }
        java.lang.reflect.Type typeM6240 = m6240(type, cls, java.util.Map.class);
        return typeM6240 instanceof java.lang.reflect.ParameterizedType ? ((java.lang.reflect.ParameterizedType) typeM6240).getActualTypeArguments() : new java.lang.reflect.Type[]{java.lang.Object.class, java.lang.Object.class};
    }

    /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
    public static int m6243(java.lang.Object[] objArr, java.lang.Object obj) {
        int length = objArr.length;
        for (int i = 0; i < length; i++) {
            if (obj.equals(objArr[i])) {
                return i;
            }
        }
        throw new java.util.NoSuchElementException();
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static boolean m6244(java.lang.Object obj, java.lang.Object obj2) {
        return java.util.Objects.equals(obj, obj2);
    }
}
