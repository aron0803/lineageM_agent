package com.lineagem.botv3.verification;

/* JADX INFO: loaded from: classes.dex */
public class VerifyResult {
    private java.lang.String deadline;
    private java.lang.String ip;
    private java.lang.String sign;
    private int test;
    private long timestamp;
    private java.lang.String token;
    private java.lang.String variable;

    public java.lang.String getDeadline() {
        return this.deadline;
    }

    public java.lang.String getIP() {
        return this.ip;
    }

    public java.lang.String getSign() {
        return this.sign;
    }

    public int getTest() {
        return this.test;
    }

    public long getTimestamp() {
        return this.timestamp;
    }

    public java.lang.String getToken() {
        return this.token;
    }

    public java.lang.String getVariable() {
        return this.variable;
    }

    public p059.C1353<java.lang.String, java.lang.String> getVariables() {
        return (p059.C1353) p086.C1742.m7105(com.lineagem.botv3.plugin.C0755.m3867(this.variable, p086.C1744.m7113(java.lang.String.valueOf(getTimestamp())).toUpperCase()), p059.C1353.class);
    }
}
