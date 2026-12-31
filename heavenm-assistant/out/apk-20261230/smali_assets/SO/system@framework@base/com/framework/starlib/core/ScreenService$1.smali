.class final Lcom/framework/starlib/core/ScreenService$1;
.super Landroid/media/projection/MediaProjection$Callback;
.source "ScreenService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/framework/starlib/core/ScreenService;->setupProjection(Landroid/media/projection/MediaProjection;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 103
    invoke-direct {p0}, Landroid/media/projection/MediaProjection$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onStop()V
    .locals 2

    const-string v0, "[+]GBDataScreenService"

    const-string v1, "MediaProjection stopped. Need to re-request permission."

    .line 106
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 107
    invoke-static {v0}, Lcom/framework/starlib/core/ScreenService;->access$002(Z)Z

    const/4 v0, 0x0

    .line 108
    invoke-static {v0}, Lcom/framework/starlib/core/ScreenService;->access$102(Landroid/media/projection/MediaProjection;)Landroid/media/projection/MediaProjection;

    return-void
.end method
