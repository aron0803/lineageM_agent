package p046;

/* JADX INFO: renamed from: ᛸ.ᡋ, reason: contains not printable characters */
/* JADX INFO: loaded from: classes.dex */
public enum EnumC1269 {
    NO_ERROR(0),
    PROTOCOL_ERROR(1),
    INTERNAL_ERROR(2),
    FLOW_CONTROL_ERROR(3),
    REFUSED_STREAM(7),
    CANCEL(8),
    COMPRESSION_ERROR(9),
    CONNECT_ERROR(10),
    ENHANCE_YOUR_CALM(11),
    INADEQUATE_SECURITY(12),
    HTTP_1_1_REQUIRED(13);


    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public final int f6123;

    EnumC1269(int i) {
        this.f6123 = i;
    }

    /* JADX INFO: renamed from: ᡋ, reason: contains not printable characters */
    public static p046.EnumC1269 m5893(int i) {
        for (p046.EnumC1269 enumC1269 : values()) {
            if (enumC1269.f6123 == i) {
                return enumC1269;
            }
        }
        return null;
    }
}
