package com.lineagem.botv3.verification;

/* JADX INFO: loaded from: classes.dex */
public class VersionData {
    private java.lang.String download;

    @p106.InterfaceC2210("md5_file")
    private java.lang.String md5;
    private java.lang.String message;

    @p106.InterfaceC2210("update")
    private int noSkip;
    private java.lang.String version;

    public java.lang.String getLink() {
        return this.download;
    }

    public java.lang.String getMd5() {
        return this.md5;
    }

    public java.lang.String getMessage() {
        return this.message;
    }

    public int getNoSkip() {
        return this.noSkip;
    }

    public java.lang.String getVersion() {
        return this.version;
    }
}
