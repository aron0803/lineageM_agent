package p108;

/* JADX INFO: renamed from: 㡘.ⰼ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC2217 implements p145.InterfaceC2786, java.lang.Comparable<p145.InterfaceC2786> {
    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof p145.InterfaceC2786)) {
            return false;
        }
        p145.InterfaceC2786 interfaceC2786 = (p145.InterfaceC2786) obj;
        if (size() != interfaceC2786.size()) {
            return false;
        }
        int size = size();
        for (int i = 0; i < size; i++) {
            if (mo9826(i) != interfaceC2786.mo9826(i) || mo7956(i) != interfaceC2786.mo7956(i)) {
                return false;
            }
        }
        return p042.C1221.m5752(getChronology(), interfaceC2786.getChronology());
    }

    public int hashCode() {
        int size = size();
        int iMo9826 = 157;
        for (int i = 0; i < size; i++) {
            iMo9826 = (((iMo9826 * 23) + mo9826(i)) * 23) + mo7956(i).hashCode();
        }
        return iMo9826 + getChronology().hashCode();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int mo7955(p145.InterfaceC2786 interfaceC2786) {
        if (this == interfaceC2786) {
            return 0;
        }
        if (size() != interfaceC2786.size()) {
            throw new java.lang.ClassCastException("ReadablePartial objects must have matching field types");
        }
        int size = size();
        for (int i = 0; i < size; i++) {
            if (mo7956(i) != interfaceC2786.mo7956(i)) {
                throw new java.lang.ClassCastException("ReadablePartial objects must have matching field types");
            }
        }
        int size2 = size();
        for (int i2 = 0; i2 < size2; i2++) {
            if (mo9826(i2) > interfaceC2786.mo9826(i2)) {
                return 1;
            }
            if (mo9826(i2) < interfaceC2786.mo9826(i2)) {
                return -1;
            }
        }
        return 0;
    }

    @Override // p145.InterfaceC2786
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public p145.AbstractC2783 mo7956(int i) {
        return mo7959(i, getChronology()).mo5724();
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public boolean m7957(p145.InterfaceC2786 interfaceC2786) {
        if (interfaceC2786 != null) {
            return mo7955(interfaceC2786) > 0;
        }
        throw new java.lang.IllegalArgumentException("Partial cannot be null");
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public boolean m7958(p145.InterfaceC2786 interfaceC2786) {
        if (interfaceC2786 != null) {
            return mo7955(interfaceC2786) < 0;
        }
        throw new java.lang.IllegalArgumentException("Partial cannot be null");
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public abstract p145.AbstractC2774 mo7959(int i, p145.AbstractC2778 abstractC2778);
}
