package p105;

/* JADX INFO: renamed from: 㠇.ϖ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC2162<T> {

    /* JADX INFO: renamed from: 㠇.ϖ$Ⲩ, reason: contains not printable characters */
    public class C2163 extends p105.AbstractC2162<T> {
        public C2163() {
        }

        @Override // p105.AbstractC2162
        /* JADX INFO: renamed from: ᡋ */
        public T mo4962(p054.C1325 c1325) {
            if (c1325.m6109() != p054.EnumC1323.NULL) {
                return (T) p105.AbstractC2162.this.mo4962(c1325);
            }
            c1325.m6101();
            return null;
        }

        @Override // p105.AbstractC2162
        /* JADX INFO: renamed from: 㷘 */
        public void mo4964(p054.C1324 c1324, T t) throws java.io.IOException {
            if (t == null) {
                c1324.mo6068();
            } else {
                p105.AbstractC2162.this.mo4964(c1324, t);
            }
        }
    }

    /* JADX INFO: renamed from: ᡋ */
    public abstract T mo4962(p054.C1325 c1325);

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final p105.AbstractC2201 m7878(T t) {
        try {
            p075.C1656 c1656 = new p075.C1656();
            mo4964(c1656, t);
            return c1656.m6862();
        } catch (java.io.IOException e) {
            throw new p105.C2203(e);
        }
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p105.AbstractC2162<T> m7879() {
        return new p105.AbstractC2162.C2163();
    }

    /* JADX INFO: renamed from: 㷘 */
    public abstract void mo4964(p054.C1324 c1324, T t);
}
