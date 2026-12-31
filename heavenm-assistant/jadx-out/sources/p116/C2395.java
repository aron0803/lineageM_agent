package p116;

/* JADX INFO: renamed from: 㳪.ฝ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2395 {

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public final java.lang.Object f10964;

    public C2395(java.lang.Object obj) {
        this.f10964 = obj;
    }

    /* JADX INFO: renamed from: 䊌, reason: contains not printable characters */
    public static p116.C2395 m8612(java.lang.Object obj) {
        if (obj == null) {
            return null;
        }
        return new p116.C2395(obj);
    }

    public boolean equals(java.lang.Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || p116.C2395.class != obj.getClass()) {
            return false;
        }
        return p132.C2590.m9314(this.f10964, ((p116.C2395) obj).f10964);
    }

    public int hashCode() {
        java.lang.Object obj = this.f10964;
        if (obj == null) {
            return 0;
        }
        return obj.hashCode();
    }

    public java.lang.String toString() {
        return "DisplayCutoutCompat{" + this.f10964 + "}";
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public int m8613() {
        if (android.os.Build.VERSION.SDK_INT >= 28) {
            return p116.C2511.m9038(this.f10964).getSafeInsetLeft();
        }
        return 0;
    }

    /* JADX INFO: renamed from: ⰼ, reason: contains not printable characters */
    public int m8614() {
        if (android.os.Build.VERSION.SDK_INT >= 28) {
            return p116.C2511.m9038(this.f10964).getSafeInsetRight();
        }
        return 0;
    }

    /* JADX INFO: renamed from: Ⲩ, reason: contains not printable characters */
    public int m8615() {
        if (android.os.Build.VERSION.SDK_INT >= 28) {
            return p116.C2511.m9038(this.f10964).getSafeInsetBottom();
        }
        return 0;
    }

    /* JADX INFO: renamed from: 㷘, reason: contains not printable characters */
    public int m8616() {
        if (android.os.Build.VERSION.SDK_INT >= 28) {
            return p116.C2511.m9038(this.f10964).getSafeInsetTop();
        }
        return 0;
    }
}
