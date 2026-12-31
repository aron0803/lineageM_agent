package androidx.media;

/* JADX INFO: loaded from: classes.dex */
class AudioAttributesImplBase implements androidx.media.AudioAttributesImpl {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int f1497 = 0;

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int f1495 = 0;

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int f1496 = 0;

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int f1498 = -1;

    public boolean equals(java.lang.Object obj) {
        if (!(obj instanceof androidx.media.AudioAttributesImplBase)) {
            return false;
        }
        androidx.media.AudioAttributesImplBase audioAttributesImplBase = (androidx.media.AudioAttributesImplBase) obj;
        return this.f1495 == audioAttributesImplBase.m1611() && this.f1496 == audioAttributesImplBase.m1609() && this.f1497 == audioAttributesImplBase.m1612() && this.f1498 == audioAttributesImplBase.f1498;
    }

    public int hashCode() {
        return java.util.Arrays.hashCode(new java.lang.Object[]{java.lang.Integer.valueOf(this.f1495), java.lang.Integer.valueOf(this.f1496), java.lang.Integer.valueOf(this.f1497), java.lang.Integer.valueOf(this.f1498)});
    }

    public java.lang.String toString() {
        java.lang.StringBuilder sb = new java.lang.StringBuilder("AudioAttributesCompat:");
        if (this.f1498 != -1) {
            sb.append(" stream=");
            sb.append(this.f1498);
            sb.append(" derived");
        }
        sb.append(" usage=");
        sb.append(androidx.media.AudioAttributesCompat.m1607(this.f1497));
        sb.append(" content=");
        sb.append(this.f1495);
        sb.append(" flags=0x");
        sb.append(java.lang.Integer.toHexString(this.f1496).toUpperCase());
        return sb.toString();
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int m1609() {
        int i = this.f1496;
        int iM1610 = m1610();
        if (iM1610 == 6) {
            i |= 4;
        } else if (iM1610 == 7) {
            i |= 1;
        }
        return i & 273;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int m1610() {
        int i = this.f1498;
        return i != -1 ? i : androidx.media.AudioAttributesCompat.m1608(false, this.f1496, this.f1497);
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int m1611() {
        return this.f1495;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int m1612() {
        return this.f1497;
    }
}
