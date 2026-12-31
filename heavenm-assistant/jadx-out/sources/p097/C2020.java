package p097;

/* JADX INFO: renamed from: 㘣.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public final class C2020 extends p097.C2021 {
    /* JADX INFO: renamed from: Խ, reason: contains not printable characters */
    public static p097.C2020 m7313(java.nio.ByteBuffer byteBuffer) {
        return m7314(byteBuffer, new p097.C2020());
    }

    /* JADX INFO: renamed from: ᜩ, reason: contains not printable characters */
    public static p097.C2020 m7314(java.nio.ByteBuffer byteBuffer, p097.C2020 c2020) {
        byteBuffer.order(java.nio.ByteOrder.LITTLE_ENDIAN);
        return c2020.m7315(byteBuffer.getInt(byteBuffer.position()) + byteBuffer.position(), byteBuffer);
    }

    /* JADX INFO: renamed from: ⱍ, reason: contains not printable characters */
    public p097.C2020 m7315(int i, java.nio.ByteBuffer byteBuffer) {
        m7316(i, byteBuffer);
        return this;
    }

    /* JADX INFO: renamed from: 㫗, reason: contains not printable characters */
    public void m7316(int i, java.nio.ByteBuffer byteBuffer) {
        m7321(i, byteBuffer);
    }

    /* JADX INFO: renamed from: 㭈, reason: contains not printable characters */
    public int m7317() {
        int iM7320 = m7320(6);
        if (iM7320 != 0) {
            return m7324(iM7320);
        }
        return 0;
    }

    /* JADX INFO: renamed from: 㿊, reason: contains not printable characters */
    public int m7318() {
        int iM7320 = m7320(4);
        if (iM7320 != 0) {
            return this.f9741.getInt(iM7320 + this.f9743);
        }
        return 0;
    }

    /* JADX INFO: renamed from: 䅮, reason: contains not printable characters */
    public p097.C2022 m7319(p097.C2022 c2022, int i) {
        int iM7320 = m7320(6);
        if (iM7320 != 0) {
            return c2022.m7328(m7322(m7323(iM7320) + (i * 4)), this.f9741);
        }
        return null;
    }
}
