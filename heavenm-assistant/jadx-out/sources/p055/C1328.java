package p055;

/* JADX INFO: renamed from: ᨅ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public class C1328 extends p055.AbstractC1332 {

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static boolean f6318 = false;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final p055.C1328.C1329 f6319;

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final androidx.lifecycle.InterfaceC0380 f6320;

    /* JADX INFO: renamed from: ᨅ.ᡋ$ᡋ, reason: contains not printable characters */
    public static class C1329 extends androidx.lifecycle.AbstractC0374 {

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public static final androidx.lifecycle.C0355.InterfaceC0358 f6321 = new p055.C1328.C1329.C1330();

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public p137.C2603<p055.C1328.C1331> f6322 = new p137.C2603<>();

        /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
        public boolean f6323 = false;

        /* JADX INFO: renamed from: ᨅ.ᡋ$ᡋ$Ⲩ, reason: contains not printable characters */
        public static class C1330 implements androidx.lifecycle.C0355.InterfaceC0358 {
            @Override // androidx.lifecycle.C0355.InterfaceC0358
            /* JADX INFO: renamed from: Ⲩ */
            public <T extends androidx.lifecycle.AbstractC0374> T mo1478(java.lang.Class<T> cls) {
                return new p055.C1328.C1329();
            }
        }

        /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
        public static p055.C1328.C1329 m6126(androidx.lifecycle.C0364 c0364) {
            return (p055.C1328.C1329) new androidx.lifecycle.C0355(c0364, f6321).m1549(p055.C1328.C1329.class);
        }

        /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
        public void m6127() {
            int iM9346 = this.f6322.m9346();
            for (int i = 0; i < iM9346; i++) {
                this.f6322.m9348(i).m6130();
            }
        }

        @Override // androidx.lifecycle.AbstractC0374
        /* JADX INFO: renamed from: 㷘 */
        public void mo1473() {
            super.mo1473();
            int iM9346 = this.f6322.m9346();
            for (int i = 0; i < iM9346; i++) {
                this.f6322.m9348(i).m6131(true);
            }
            this.f6322.m9341();
        }

        /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
        public void m6128(java.lang.String str, java.io.FileDescriptor fileDescriptor, java.io.PrintWriter printWriter, java.lang.String[] strArr) {
            if (this.f6322.m9346() > 0) {
                printWriter.print(str);
                printWriter.println("Loaders:");
                java.lang.String str2 = str + "    ";
                for (int i = 0; i < this.f6322.m9346(); i++) {
                    p055.C1328.C1331 c1331M9348 = this.f6322.m9348(i);
                    printWriter.print(str);
                    printWriter.print("  #");
                    printWriter.print(this.f6322.m9340(i));
                    printWriter.print(": ");
                    printWriter.println(c1331M9348.toString());
                    c1331M9348.m6129(str2, fileDescriptor, printWriter, strArr);
                }
            }
        }
    }

    public C1328(androidx.lifecycle.InterfaceC0380 interfaceC0380, androidx.lifecycle.C0364 c0364) {
        this.f6320 = interfaceC0380;
        this.f6319 = p055.C1328.C1329.m6126(c0364);
    }

    public java.lang.String toString() {
        java.lang.StringBuilder sb = new java.lang.StringBuilder(128);
        sb.append("LoaderManager{");
        sb.append(java.lang.Integer.toHexString(java.lang.System.identityHashCode(this)));
        sb.append(" in ");
        p132.C2589.m9311(this.f6320, sb);
        sb.append("}}");
        return sb.toString();
    }

    @Override // p055.AbstractC1332
    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public void mo6124() {
        this.f6319.m6127();
    }

    @Override // p055.AbstractC1332
    @java.lang.Deprecated
    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public void mo6125(java.lang.String str, java.io.FileDescriptor fileDescriptor, java.io.PrintWriter printWriter, java.lang.String[] strArr) {
        this.f6319.m6128(str, fileDescriptor, printWriter, strArr);
    }

    /* JADX INFO: renamed from: ᨅ.ᡋ$Ⲩ, reason: contains not printable characters */
    public static class C1331<D> extends androidx.lifecycle.C0351<D> {

        /* JADX INFO: renamed from: ᠰ, reason: contains not printable characters */
        public androidx.lifecycle.InterfaceC0380 f6324;

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public final int f6325;

        /* JADX INFO: renamed from: 䆛, reason: contains not printable characters */
        public final android.os.Bundle f6326;

        public java.lang.String toString() {
            java.lang.StringBuilder sb = new java.lang.StringBuilder(64);
            sb.append("LoaderInfo{");
            sb.append(java.lang.Integer.toHexString(java.lang.System.identityHashCode(this)));
            sb.append(" #");
            sb.append(this.f6325);
            sb.append(" : ");
            p132.C2589.m9311(null, sb);
            sb.append("}}");
            return sb.toString();
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // androidx.lifecycle.LiveData
        /* JADX INFO: renamed from: Խ */
        public void mo1513(androidx.lifecycle.InterfaceC0344<? super D> interfaceC0344) {
            super.mo1513(interfaceC0344);
            this.f6324 = null;
        }

        @Override // androidx.lifecycle.C0351, androidx.lifecycle.LiveData
        /* JADX INFO: renamed from: ᜩ */
        public void mo1514(D d) {
            super.mo1514(d);
        }

        @Override // androidx.lifecycle.LiveData
        /* JADX INFO: renamed from: ⱍ */
        public void mo1517() {
            if (p055.C1328.f6318) {
                toString();
            }
            throw null;
        }

        @Override // androidx.lifecycle.LiveData
        /* JADX INFO: renamed from: 㫗 */
        public void mo1518() {
            if (p055.C1328.f6318) {
                toString();
            }
            throw null;
        }

        /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
        public void m6129(java.lang.String str, java.io.FileDescriptor fileDescriptor, java.io.PrintWriter printWriter, java.lang.String[] strArr) {
            printWriter.print(str);
            printWriter.print("mId=");
            printWriter.print(this.f6325);
            printWriter.print(" mArgs=");
            printWriter.println(this.f6326);
            printWriter.print(str);
            printWriter.print("mLoader=");
            printWriter.println((java.lang.Object) null);
            java.lang.StringBuilder sb = new java.lang.StringBuilder();
            sb.append(str);
            sb.append("  ");
            throw null;
        }

        /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
        public p125.C2566<D> m6131(boolean z) {
            if (p055.C1328.f6318) {
                toString();
            }
            throw null;
        }

        /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
        public void m6130() {
        }
    }
}
