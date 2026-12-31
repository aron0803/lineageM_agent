package androidx.lifecycle;

/* JADX INFO: renamed from: androidx.lifecycle.ⱍ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0360 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public java.util.concurrent.atomic.AtomicReference<java.lang.Object> f1457 = new java.util.concurrent.atomic.AtomicReference<>();

    /* JADX INFO: renamed from: androidx.lifecycle.ⱍ$ᡋ, reason: contains not printable characters */
    public enum EnumC0361 {
        ON_CREATE,
        ON_START,
        ON_RESUME,
        ON_PAUSE,
        ON_STOP,
        ON_DESTROY,
        ON_ANY;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static androidx.lifecycle.AbstractC0360.EnumC0361 m1555(androidx.lifecycle.AbstractC0360.EnumC0362 enumC0362) {
            int i = androidx.lifecycle.AbstractC0360.C0363.f1465[enumC0362.ordinal()];
            if (i == 1) {
                return ON_DESTROY;
            }
            if (i == 2) {
                return ON_STOP;
            }
            if (i != 3) {
                return null;
            }
            return ON_PAUSE;
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public static androidx.lifecycle.AbstractC0360.EnumC0361 m1556(androidx.lifecycle.AbstractC0360.EnumC0362 enumC0362) {
            int i = androidx.lifecycle.AbstractC0360.C0363.f1465[enumC0362.ordinal()];
            if (i == 1) {
                return ON_START;
            }
            if (i == 2) {
                return ON_RESUME;
            }
            if (i != 5) {
                return null;
            }
            return ON_CREATE;
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public androidx.lifecycle.AbstractC0360.EnumC0362 m1557() {
            switch (androidx.lifecycle.AbstractC0360.C0363.f1464[ordinal()]) {
                case 1:
                case 2:
                    return androidx.lifecycle.AbstractC0360.EnumC0362.CREATED;
                case 3:
                case 4:
                    return androidx.lifecycle.AbstractC0360.EnumC0362.STARTED;
                case 5:
                    return androidx.lifecycle.AbstractC0360.EnumC0362.RESUMED;
                case 6:
                    return androidx.lifecycle.AbstractC0360.EnumC0362.DESTROYED;
                default:
                    throw new java.lang.IllegalArgumentException(this + " has no target state");
            }
        }
    }

    /* JADX INFO: renamed from: androidx.lifecycle.ⱍ$ⰼ, reason: contains not printable characters */
    public enum EnumC0362 {
        DESTROYED,
        INITIALIZED,
        CREATED,
        STARTED,
        RESUMED;

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public boolean m1558(androidx.lifecycle.AbstractC0360.EnumC0362 enumC0362) {
            return compareTo(enumC0362) >= 0;
        }
    }

    /* JADX INFO: renamed from: androidx.lifecycle.ⱍ$Ⲩ, reason: contains not printable characters */
    public static /* synthetic */ class C0363 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public static final /* synthetic */ int[] f1464;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public static final /* synthetic */ int[] f1465;

        static {
            int[] iArr = new int[androidx.lifecycle.AbstractC0360.EnumC0361.values().length];
            f1464 = iArr;
            try {
                iArr[androidx.lifecycle.AbstractC0360.EnumC0361.ON_CREATE.ordinal()] = 1;
            } catch (java.lang.NoSuchFieldError unused) {
            }
            try {
                f1464[androidx.lifecycle.AbstractC0360.EnumC0361.ON_STOP.ordinal()] = 2;
            } catch (java.lang.NoSuchFieldError unused2) {
            }
            try {
                f1464[androidx.lifecycle.AbstractC0360.EnumC0361.ON_START.ordinal()] = 3;
            } catch (java.lang.NoSuchFieldError unused3) {
            }
            try {
                f1464[androidx.lifecycle.AbstractC0360.EnumC0361.ON_PAUSE.ordinal()] = 4;
            } catch (java.lang.NoSuchFieldError unused4) {
            }
            try {
                f1464[androidx.lifecycle.AbstractC0360.EnumC0361.ON_RESUME.ordinal()] = 5;
            } catch (java.lang.NoSuchFieldError unused5) {
            }
            try {
                f1464[androidx.lifecycle.AbstractC0360.EnumC0361.ON_DESTROY.ordinal()] = 6;
            } catch (java.lang.NoSuchFieldError unused6) {
            }
            try {
                f1464[androidx.lifecycle.AbstractC0360.EnumC0361.ON_ANY.ordinal()] = 7;
            } catch (java.lang.NoSuchFieldError unused7) {
            }
            int[] iArr2 = new int[androidx.lifecycle.AbstractC0360.EnumC0362.values().length];
            f1465 = iArr2;
            try {
                iArr2[androidx.lifecycle.AbstractC0360.EnumC0362.CREATED.ordinal()] = 1;
            } catch (java.lang.NoSuchFieldError unused8) {
            }
            try {
                f1465[androidx.lifecycle.AbstractC0360.EnumC0362.STARTED.ordinal()] = 2;
            } catch (java.lang.NoSuchFieldError unused9) {
            }
            try {
                f1465[androidx.lifecycle.AbstractC0360.EnumC0362.RESUMED.ordinal()] = 3;
            } catch (java.lang.NoSuchFieldError unused10) {
            }
            try {
                f1465[androidx.lifecycle.AbstractC0360.EnumC0362.DESTROYED.ordinal()] = 4;
            } catch (java.lang.NoSuchFieldError unused11) {
            }
            try {
                f1465[androidx.lifecycle.AbstractC0360.EnumC0362.INITIALIZED.ordinal()] = 5;
            } catch (java.lang.NoSuchFieldError unused12) {
            }
        }
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public abstract androidx.lifecycle.AbstractC0360.EnumC0362 mo1552();

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public abstract void mo1553(androidx.lifecycle.InterfaceC0352 interfaceC0352);

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public abstract void mo1554(androidx.lifecycle.InterfaceC0352 interfaceC0352);
}
