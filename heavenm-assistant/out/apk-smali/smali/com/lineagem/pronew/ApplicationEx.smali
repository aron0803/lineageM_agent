.class public Lcom/lineagem/pronew/ApplicationEx;
.super Lcom/framework/starlib/GameBotApp;
.source "ApplicationEx.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "DT0nBAgXNRwMKxsmEw=="

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/lineagem/pronew/ApplicationEx;->TAG:Ljava/lang/String;

    const/16 v0, 0x8

    .line 16
    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell$Config;->setFlags(I)V

    const/4 v0, 0x0

    .line 17
    invoke-static {v0}, Lcom/topjohnwu/superuser/Shell$Config;->verboseLogging(Z)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 20
    invoke-direct {p0}, Lcom/framework/starlib/GameBotApp;-><init>()V

    const-string v0, "DT0nBAgXNRwMKxsmEw=="

    .line 21
    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "DR0HSCg6HTwsBSEqJCdORhMRExBtbHZJQFV1SURlVEI="

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 0

    .line 30
    invoke-super {p0}, Lcom/framework/starlib/GameBotApp;->onCreate()V

    return-void
.end method
