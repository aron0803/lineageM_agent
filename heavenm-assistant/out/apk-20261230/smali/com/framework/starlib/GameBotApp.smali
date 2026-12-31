.class public Lcom/framework/starlib/GameBotApp;
.super Landroid/app/Application;
.source "GameBotApp.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 1

    .line 14
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 15
    invoke-virtual {p0}, Lcom/framework/starlib/GameBotApp;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/framework/starlib/SettingPreference;->setContext(Landroid/content/Context;)V

    return-void
.end method
