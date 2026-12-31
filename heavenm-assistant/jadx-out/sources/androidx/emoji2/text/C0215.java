package androidx.emoji2.text;

/* JADX INFO: renamed from: androidx.emoji2.text.㿊, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C0215 {

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final char[] f952;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public final androidx.emoji2.text.C0215.C0216 f953 = new androidx.emoji2.text.C0215.C0216(1024);

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final p097.C2020 f954;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public final android.graphics.Typeface f955;

    /* JADX INFO: renamed from: androidx.emoji2.text.㿊$Ⲩ, reason: contains not printable characters */
    public static class C0216 {

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public androidx.emoji2.text.C0194 f956;

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public final android.util.SparseArray<androidx.emoji2.text.C0215.C0216> f957;

        public C0216() {
            this(1);
        }

        /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
        public final androidx.emoji2.text.C0194 m947() {
            return this.f956;
        }

        /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
        public void m948(androidx.emoji2.text.C0194 c0194, int i, int i2) {
            androidx.emoji2.text.C0215.C0216 c0216M949 = m949(c0194.m872(i));
            if (c0216M949 == null) {
                c0216M949 = new androidx.emoji2.text.C0215.C0216();
                this.f957.put(c0194.m872(i), c0216M949);
            }
            if (i2 > i) {
                c0216M949.m948(c0194, i + 1, i2);
            } else {
                c0216M949.f956 = c0194;
            }
        }

        /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
        public androidx.emoji2.text.C0215.C0216 m949(int i) {
            android.util.SparseArray<androidx.emoji2.text.C0215.C0216> sparseArray = this.f957;
            if (sparseArray == null) {
                return null;
            }
            return sparseArray.get(i);
        }

        public C0216(int i) {
            this.f957 = new android.util.SparseArray<>(i);
        }
    }

    public C0215(android.graphics.Typeface typeface, p097.C2020 c2020) {
        this.f955 = typeface;
        this.f954 = c2020;
        this.f952 = new char[c2020.m7317() * 2];
        m943(c2020);
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static androidx.emoji2.text.C0215 m939(android.graphics.Typeface typeface, java.nio.ByteBuffer byteBuffer) {
        try {
            p129.C2573.m9283("EmojiCompat.MetadataRepo.create");
            return new androidx.emoji2.text.C0215(typeface, androidx.emoji2.text.C0200.m901(byteBuffer));
        } finally {
            p129.C2573.m9282();
        }
    }

    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public void m940(androidx.emoji2.text.C0194 c0194) {
        p132.C2588.m9308(c0194, "emoji metadata cannot be null");
        p132.C2588.m9307(c0194.m873() > 0, "invalid metadata codepoint length");
        this.f953.m948(c0194, 0, c0194.m873() - 1);
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public char[] m941() {
        return this.f952;
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public androidx.emoji2.text.C0215.C0216 m942() {
        return this.f953;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final void m943(p097.C2020 c2020) {
        int iM7317 = c2020.m7317();
        for (int i = 0; i < iM7317; i++) {
            androidx.emoji2.text.C0194 c0194 = new androidx.emoji2.text.C0194(this, i);
            java.lang.Character.toChars(c0194.m874(), this.f952, i * 2);
            m940(c0194);
        }
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public android.graphics.Typeface m944() {
        return this.f955;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public p097.C2020 m945() {
        return this.f954;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public int m946() {
        return this.f954.m7318();
    }
}
