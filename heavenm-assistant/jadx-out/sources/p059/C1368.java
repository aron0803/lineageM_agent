package p059;

/* JADX INFO: renamed from: ᮋ.ᠰ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C1368 {
    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static void m6220(p105.AbstractC2201 abstractC2201, p054.C1324 c1324) {
        p075.C1612.f8318.mo4964(c1324, abstractC2201);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public static java.io.Writer m6221(java.lang.Appendable appendable) {
        return appendable instanceof java.io.Writer ? (java.io.Writer) appendable : new p059.C1368.C1369(appendable);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public static p105.AbstractC2201 m6222(p054.C1325 c1325) {
        boolean z;
        try {
            try {
                c1325.m6109();
                z = false;
                try {
                    return p075.C1612.f8318.mo4962(c1325);
                } catch (java.io.EOFException e) {
                    e = e;
                    if (z) {
                        return p105.C2206.f10361;
                    }
                    throw new p105.C2194(e);
                }
            } catch (java.io.EOFException e2) {
                e = e2;
                z = true;
            }
        } catch (java.lang.NumberFormatException e3) {
            throw new p105.C2194(e3);
        } catch (p054.C1327 e4) {
            throw new p105.C2194(e4);
        } catch (java.io.IOException e5) {
            throw new p105.C2203(e5);
        }
    }

    /* JADX INFO: renamed from: ᮋ.ᠰ$ᡋ, reason: contains not printable characters */
    public static final class C1369 extends java.io.Writer {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final java.lang.Appendable f6413;

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public final p059.C1368.C1369.C1370 f6414 = new p059.C1368.C1369.C1370();

        /* JADX INFO: renamed from: ᮋ.ᠰ$ᡋ$Ⲩ, reason: contains not printable characters */
        public static class C1370 implements java.lang.CharSequence {

            /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
            public char[] f6415;

            /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
            public java.lang.String f6416;

            public C1370() {
            }

            @Override // java.lang.CharSequence
            public char charAt(int i) {
                return this.f6415[i];
            }

            @Override // java.lang.CharSequence
            public int length() {
                return this.f6415.length;
            }

            @Override // java.lang.CharSequence
            public java.lang.CharSequence subSequence(int i, int i2) {
                return new java.lang.String(this.f6415, i, i2 - i);
            }

            @Override // java.lang.CharSequence
            public java.lang.String toString() {
                if (this.f6416 == null) {
                    this.f6416 = new java.lang.String(this.f6415);
                }
                return this.f6416;
            }

            /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
            public void m6223(char[] cArr) {
                this.f6415 = cArr;
                this.f6416 = null;
            }
        }

        public C1369(java.lang.Appendable appendable) {
            this.f6413 = appendable;
        }

        @Override // java.io.Writer
        public void write(char[] cArr, int i, int i2) throws java.io.IOException {
            this.f6414.m6223(cArr);
            this.f6413.append(this.f6414, i, i2 + i);
        }

        @Override // java.io.Writer, java.lang.Appendable
        public java.io.Writer append(java.lang.CharSequence charSequence) throws java.io.IOException {
            this.f6413.append(charSequence);
            return this;
        }

        @Override // java.io.Writer
        public void write(int i) throws java.io.IOException {
            this.f6413.append((char) i);
        }

        @Override // java.io.Writer, java.lang.Appendable
        public java.io.Writer append(java.lang.CharSequence charSequence, int i, int i2) throws java.io.IOException {
            this.f6413.append(charSequence, i, i2);
            return this;
        }

        @Override // java.io.Writer
        public void write(java.lang.String str, int i, int i2) throws java.io.IOException {
            java.util.Objects.requireNonNull(str);
            this.f6413.append(str, i, i2 + i);
        }

        @Override // java.io.Writer, java.io.Closeable, java.lang.AutoCloseable
        public void close() {
        }

        @Override // java.io.Writer, java.io.Flushable
        public void flush() {
        }
    }
}
