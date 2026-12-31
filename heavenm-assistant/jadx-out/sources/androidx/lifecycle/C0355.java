package androidx.lifecycle;

/* JADX INFO: renamed from: androidx.lifecycle.Ṝ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C0355 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final androidx.lifecycle.C0364 f1455;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final androidx.lifecycle.C0355.InterfaceC0358 f1456;

    /* JADX INFO: renamed from: androidx.lifecycle.Ṝ$ᡋ, reason: contains not printable characters */
    public static abstract class AbstractC0356 extends androidx.lifecycle.C0355.C0357 implements androidx.lifecycle.C0355.InterfaceC0358 {
        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public abstract <T extends androidx.lifecycle.AbstractC0374> T m1550(java.lang.String str, java.lang.Class<T> cls);

        @Override // androidx.lifecycle.C0355.InterfaceC0358
        /* JADX INFO: renamed from: Ⲩ */
        public <T extends androidx.lifecycle.AbstractC0374> T mo1478(java.lang.Class<T> cls) {
            throw new java.lang.UnsupportedOperationException("create(String, Class<?>) must be called on implementaions of KeyedFactory");
        }
    }

    /* JADX INFO: renamed from: androidx.lifecycle.Ṝ$ⰼ, reason: contains not printable characters */
    public static class C0357 {
        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public void m1551(androidx.lifecycle.AbstractC0374 abstractC0374) {
        }
    }

    /* JADX INFO: renamed from: androidx.lifecycle.Ṝ$Ⲩ, reason: contains not printable characters */
    public interface InterfaceC0358 {
        /* JADX INFO: renamed from: Ⲩ */
        <T extends androidx.lifecycle.AbstractC0374> T mo1478(java.lang.Class<T> cls);
    }

    public C0355(androidx.lifecycle.C0364 c0364, androidx.lifecycle.C0355.InterfaceC0358 interfaceC0358) {
        this.f1456 = interfaceC0358;
        this.f1455 = c0364;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public <T extends androidx.lifecycle.AbstractC0374> T m1548(java.lang.String str, java.lang.Class<T> cls) {
        T t = (T) this.f1455.m1559(str);
        if (cls.isInstance(t)) {
            java.lang.Object obj = this.f1456;
            if (obj instanceof androidx.lifecycle.C0355.C0357) {
                ((androidx.lifecycle.C0355.C0357) obj).m1551(t);
            }
            return t;
        }
        androidx.lifecycle.C0355.InterfaceC0358 interfaceC0358 = this.f1456;
        T t2 = interfaceC0358 instanceof androidx.lifecycle.C0355.AbstractC0356 ? (T) ((androidx.lifecycle.C0355.AbstractC0356) interfaceC0358).m1550(str, cls) : (T) interfaceC0358.mo1478(cls);
        this.f1455.m1562(str, t2);
        return t2;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public <T extends androidx.lifecycle.AbstractC0374> T m1549(java.lang.Class<T> cls) {
        java.lang.String canonicalName = cls.getCanonicalName();
        if (canonicalName == null) {
            throw new java.lang.IllegalArgumentException("Local and anonymous classes can not be ViewModels");
        }
        return (T) m1548("androidx.lifecycle.ViewModelProvider.DefaultKey:" + canonicalName, cls);
    }
}
