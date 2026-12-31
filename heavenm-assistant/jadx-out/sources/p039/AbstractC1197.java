package p039;

/* JADX INFO: renamed from: ᓶ.Ⲩ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC1197 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p137.C2613<java.lang.String, java.lang.reflect.Method> f5138;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p137.C2613<java.lang.String, java.lang.Class> f5139;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p137.C2613<java.lang.String, java.lang.reflect.Method> f5140;

    public AbstractC1197(p137.C2613<java.lang.String, java.lang.reflect.Method> c2613, p137.C2613<java.lang.String, java.lang.reflect.Method> c2614, p137.C2613<java.lang.String, java.lang.Class> c2615) {
        this.f5140 = c2613;
        this.f5138 = c2614;
        this.f5139 = c2615;
    }

    /* JADX INFO: renamed from: ϖ, reason: contains not printable characters */
    public void m5680(boolean z, int i) {
        mo5669(i);
        mo5664(z);
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public boolean m5681(boolean z, int i) {
        return !mo5678(i) ? z : mo5674();
    }

    /* JADX INFO: renamed from: խ */
    public abstract void mo5664(boolean z);

    /* JADX INFO: renamed from: ܓ, reason: contains not printable characters */
    public int m5682(int i, int i2) {
        return !mo5678(i2) ? i : mo5666();
    }

    /* JADX INFO: renamed from: ฝ, reason: contains not printable characters */
    public <T extends android.os.Parcelable> T m5683(T t, int i) {
        return !mo5678(i) ? t : (T) mo5677();
    }

    /* JADX INFO: renamed from: ཝ */
    public abstract void mo5665(java.lang.CharSequence charSequence);

    /* JADX INFO: renamed from: ሧ, reason: contains not printable characters */
    public <T extends p039.InterfaceC1196> void m5684(T t, p039.AbstractC1197 abstractC1197) {
        try {
            m5703(t.getClass()).invoke(null, t, abstractC1197);
        } catch (java.lang.ClassNotFoundException e) {
            throw new java.lang.RuntimeException("VersionedParcel encountered ClassNotFoundException", e);
        } catch (java.lang.IllegalAccessException e2) {
            throw new java.lang.RuntimeException("VersionedParcel encountered IllegalAccessException", e2);
        } catch (java.lang.NoSuchMethodException e3) {
            throw new java.lang.RuntimeException("VersionedParcel encountered NoSuchMethodException", e3);
        } catch (java.lang.reflect.InvocationTargetException e4) {
            if (!(e4.getCause() instanceof java.lang.RuntimeException)) {
                throw new java.lang.RuntimeException("VersionedParcel encountered InvocationTargetException", e4);
            }
            throw ((java.lang.RuntimeException) e4.getCause());
        }
    }

    /* JADX INFO: renamed from: ᓕ, reason: contains not printable characters */
    public void m5686(p039.InterfaceC1196 interfaceC1196) {
        if (interfaceC1196 == null) {
            mo5673(null);
            return;
        }
        m5691(interfaceC1196);
        p039.AbstractC1197 abstractC1197Mo5668 = mo5668();
        m5684(interfaceC1196, abstractC1197Mo5668);
        abstractC1197Mo5668.mo5670();
    }

    /* JADX INFO: renamed from: ᔫ */
    public abstract int mo5666();

    /* JADX INFO: renamed from: ᚑ, reason: contains not printable characters */
    public void m5687(android.os.Parcelable parcelable, int i) {
        mo5669(i);
        mo5672(parcelable);
    }

    /* JADX INFO: renamed from: ᜩ */
    public abstract byte[] mo5667();

    /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
    public <T extends p039.InterfaceC1196> T m5688(java.lang.String str, p039.AbstractC1197 abstractC1197) {
        try {
            return (T) m5699(str).invoke(null, abstractC1197);
        } catch (java.lang.ClassNotFoundException e) {
            throw new java.lang.RuntimeException("VersionedParcel encountered ClassNotFoundException", e);
        } catch (java.lang.IllegalAccessException e2) {
            throw new java.lang.RuntimeException("VersionedParcel encountered IllegalAccessException", e2);
        } catch (java.lang.NoSuchMethodException e3) {
            throw new java.lang.RuntimeException("VersionedParcel encountered NoSuchMethodException", e3);
        } catch (java.lang.reflect.InvocationTargetException e4) {
            if (e4.getCause() instanceof java.lang.RuntimeException) {
                throw ((java.lang.RuntimeException) e4.getCause());
            }
            throw new java.lang.RuntimeException("VersionedParcel encountered InvocationTargetException", e4);
        }
    }

    /* JADX INFO: renamed from: ᡋ */
    public abstract p039.AbstractC1197 mo5668();

    /* JADX INFO: renamed from: ᯤ, reason: contains not printable characters */
    public void m5689(java.lang.String str, int i) {
        mo5669(i);
        mo5673(str);
    }

    /* JADX INFO: renamed from: Ṝ, reason: contains not printable characters */
    public <T extends p039.InterfaceC1196> T m5690(T t, int i) {
        return !mo5678(i) ? t : (T) m5697();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: ₪, reason: contains not printable characters */
    public final void m5691(p039.InterfaceC1196 interfaceC1196) {
        try {
            mo5673(m5692(interfaceC1196.getClass()).getName());
        } catch (java.lang.ClassNotFoundException e) {
            throw new java.lang.RuntimeException(interfaceC1196.getClass().getSimpleName() + " does not have a Parcelizer", e);
        }
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final java.lang.Class m5692(java.lang.Class<? extends p039.InterfaceC1196> cls) throws java.lang.ClassNotFoundException {
        java.lang.Class cls2 = this.f5139.get(cls.getName());
        if (cls2 != null) {
            return cls2;
        }
        java.lang.Class<?> cls3 = java.lang.Class.forName(java.lang.String.format("%s.%sParcelizer", cls.getPackage().getName(), cls.getSimpleName()), false, cls.getClassLoader());
        this.f5139.put(cls.getName(), cls3);
        return cls3;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean m5693() {
        return false;
    }

    /* JADX INFO: renamed from: ⲏ */
    public abstract void mo5669(int i);

    /* JADX INFO: renamed from: Ⲩ */
    public abstract void mo5670();

    /* JADX INFO: renamed from: わ */
    public abstract java.lang.String mo5671();

    /* JADX INFO: renamed from: 㔋, reason: contains not printable characters */
    public void m5694(java.lang.CharSequence charSequence, int i) {
        mo5669(i);
        mo5665(charSequence);
    }

    /* JADX INFO: renamed from: 㘣, reason: contains not printable characters */
    public void m5695(p039.InterfaceC1196 interfaceC1196, int i) {
        mo5669(i);
        m5686(interfaceC1196);
    }

    /* JADX INFO: renamed from: 㙼 */
    public abstract void mo5672(android.os.Parcelable parcelable);

    /* JADX INFO: renamed from: 㧷, reason: contains not printable characters */
    public java.lang.String m5696(java.lang.String str, int i) {
        return !mo5678(i) ? str : mo5671();
    }

    /* JADX INFO: renamed from: 㨒 */
    public abstract void mo5673(java.lang.String str);

    /* JADX INFO: renamed from: 㫗 */
    public abstract boolean mo5674();

    /* JADX INFO: renamed from: 㬸, reason: contains not printable characters */
    public <T extends p039.InterfaceC1196> T m5697() {
        java.lang.String strMo5671 = mo5671();
        if (strMo5671 == null) {
            return null;
        }
        return (T) m5688(strMo5671, mo5668());
    }

    /* JADX INFO: renamed from: 㭈 */
    public abstract java.lang.CharSequence mo5675();

    /* JADX INFO: renamed from: 㳪, reason: contains not printable characters */
    public void m5698(int i, int i2) {
        mo5669(i2);
        mo5676(i);
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final java.lang.reflect.Method m5699(java.lang.String str) throws java.lang.NoSuchMethodException {
        java.lang.reflect.Method method = this.f5140.get(str);
        if (method != null) {
            return method;
        }
        java.lang.System.currentTimeMillis();
        java.lang.reflect.Method declaredMethod = java.lang.Class.forName(str, true, p039.AbstractC1197.class.getClassLoader()).getDeclaredMethod("read", p039.AbstractC1197.class);
        this.f5140.put(str, declaredMethod);
        return declaredMethod;
    }

    /* JADX INFO: renamed from: 㾾, reason: contains not printable characters */
    public void m5700(byte[] bArr, int i) {
        mo5669(i);
        mo5679(bArr);
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public java.lang.CharSequence m5701(java.lang.CharSequence charSequence, int i) {
        return !mo5678(i) ? charSequence : mo5675();
    }

    /* JADX INFO: renamed from: 䀻 */
    public abstract void mo5676(int i);

    /* JADX INFO: renamed from: 䅗 */
    public abstract <T extends android.os.Parcelable> T mo5677();

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public byte[] m5702(byte[] bArr, int i) {
        return !mo5678(i) ? bArr : mo5667();
    }

    /* JADX INFO: renamed from: 䆛 */
    public abstract boolean mo5678(int i);

    /* JADX INFO: renamed from: 䇄 */
    public abstract void mo5679(byte[] bArr);

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public final java.lang.reflect.Method m5703(java.lang.Class cls) throws java.lang.NoSuchMethodException, java.lang.ClassNotFoundException {
        java.lang.reflect.Method method = this.f5138.get(cls.getName());
        if (method != null) {
            return method;
        }
        java.lang.Class clsM5692 = m5692(cls);
        java.lang.System.currentTimeMillis();
        java.lang.reflect.Method declaredMethod = clsM5692.getDeclaredMethod("write", cls, p039.AbstractC1197.class);
        this.f5138.put(cls.getName(), declaredMethod);
        return declaredMethod;
    }

    /* JADX INFO: renamed from: ᐂ, reason: contains not printable characters */
    public void m5685(boolean z, boolean z2) {
    }
}
