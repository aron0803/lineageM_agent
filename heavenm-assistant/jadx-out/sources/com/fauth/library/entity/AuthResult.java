package com.fauth.library.entity;

/* JADX INFO: loaded from: classes.dex */
public class AuthResult {
    private java.lang.Integer code;
    private java.lang.Integer endtime;
    private java.lang.String msg;
    private java.lang.Integer remainingtimes;
    private java.lang.Integer servertime;
    private java.lang.Integer status;
    private java.lang.String token;

    public java.lang.Integer getCode() {
        return this.code;
    }

    public java.lang.Integer getEndtime() {
        return this.endtime;
    }

    public java.lang.String getMsg() {
        java.lang.String str = this.msg;
        return str == null ? "" : str;
    }

    public java.lang.Integer getRemainingtimes() {
        return this.remainingtimes;
    }

    public java.lang.Integer getServertime() {
        return this.servertime;
    }

    public java.lang.Integer getStatus() {
        return this.status;
    }

    public java.lang.String getToken() {
        return this.token;
    }

    public void setCode(java.lang.Integer num) {
        this.code = num;
    }

    public void setEndtime(java.lang.Integer num) {
        this.endtime = num;
    }

    public void setMsg(java.lang.String str) {
        this.msg = str;
    }

    public void setRemainingtimes(java.lang.Integer num) {
        this.remainingtimes = num;
    }

    public void setServertime(java.lang.Integer num) {
        this.servertime = num;
    }

    public void setStatus(java.lang.Integer num) {
        this.status = num;
    }

    public void setToken(java.lang.String str) {
        this.token = str;
    }
}
