package com.lineagem.botv3.verification;

/* JADX INFO: loaded from: classes.dex */
public class VerifyResponse {
    private java.lang.String message;
    private com.lineagem.botv3.verification.VerifyResult result;
    private java.lang.String status;

    public VerifyResponse(java.lang.String str, java.lang.String str2) {
        this.status = str;
        this.message = str2;
    }

    public static com.lineagem.botv3.verification.VerifyResponse emptyResponse(java.lang.String str) {
        java.lang.String strM6528 = p067.C1497.m6528("0L4HB5mH\n", "tt9ua/zjKhAY3kvQp+fqnwoUIWnfjRkzR8L77+INmFI=\n");
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        sb.append(p067.C1497.m6528("uQd2IQ3xUrUx9+RPs8rT\n", "UK7hyaB4tSCBElz3XHZb/hLlqwr19BfL3MUbmP9Avyg=\n"));
        if (p099.C2074.m7465(str)) {
            str = p067.C1497.m6528("VXb3UbDsHuvav8I7C1Tl\n", "BzOkAf+iTa6F+YNyRxGhvlYQoDkPSgy3Qgfa2b54GbI=\n");
        }
        sb.append(str);
        sb.append(p067.C1497.m6528("AoSa\n", "7TgTKnIHhIERMHv03rUgNyzSpulgxqjFJGWN9oV0kEU=\n"));
        return new com.lineagem.botv3.verification.VerifyResponse(strM6528, sb.toString());
    }

    public java.lang.String getMessage() {
        return this.message;
    }

    public com.lineagem.botv3.verification.VerifyResult getResult() {
        return this.result;
    }

    public java.lang.String getStatus() {
        return this.status;
    }

    public void setMessage(java.lang.String str) {
        this.message = str;
    }

    public void setResult(com.lineagem.botv3.verification.VerifyResult verifyResult) {
        this.result = verifyResult;
    }

    public void setStatus(java.lang.String str) {
        this.status = str;
    }

    public VerifyResponse(java.lang.String str, java.lang.String str2, java.lang.String str3) {
        this.status = str;
        this.message = str2;
    }
}
