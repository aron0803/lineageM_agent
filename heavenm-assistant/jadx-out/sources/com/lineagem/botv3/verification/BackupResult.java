package com.lineagem.botv3.verification;

/* JADX INFO: loaded from: classes.dex */
public class BackupResult {
    private java.lang.String data;
    private java.lang.String message;
    private java.lang.String status;
    private java.lang.String token;

    public BackupResult(java.lang.String str, java.lang.String str2) {
        this.status = str;
        this.message = str2;
    }

    public static com.lineagem.botv3.verification.BackupResult emptyResponse() {
        return new com.lineagem.botv3.verification.BackupResult(p067.C1497.m6528("bgREKTep\n", "CGUtRVLNGHdBUQ/LyMohHL3Y2/DKjqeEhSb16HsjgQg=\n"), p067.C1497.m6528("VCk06NpKU/ZuDF5n5gfykwmVWfZLrezF1uAu1TsPzSw6fAaN\n", "s5+GD2/rtGPe6ebfCbt6wUzGCbkF/qmakKFnmX5LIpA=\n"));
    }

    public java.lang.String getData() {
        return this.data;
    }

    public java.lang.String getMessage() {
        return this.message;
    }

    public java.lang.String getStatus() {
        return this.status;
    }

    public java.lang.String getToken() {
        return this.token;
    }

    public void setData(java.lang.String str) {
        this.data = str;
    }

    public void setMessage(java.lang.String str) {
        this.message = str;
    }

    public void setStatus(java.lang.String str) {
        this.status = str;
    }

    public void setToken(java.lang.String str) {
        this.token = str;
    }
}
