.class Lcom/framework/starlib/permission/FloatPermissionManager$1;
.super Ljava/lang/Object;
.source "FloatPermissionManager.java"

# interfaces
.implements Lcom/framework/starlib/permission/FloatPermissionManager$OnConfirmResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/framework/starlib/permission/FloatPermissionManager;->ROM360PermissionApply(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/framework/starlib/permission/FloatPermissionManager;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/framework/starlib/permission/FloatPermissionManager;Landroid/content/Context;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/framework/starlib/permission/FloatPermissionManager$1;->this$0:Lcom/framework/starlib/permission/FloatPermissionManager;

    iput-object p2, p0, Lcom/framework/starlib/permission/FloatPermissionManager$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public confirmResult(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 129
    iget-object p1, p0, Lcom/framework/starlib/permission/FloatPermissionManager$1;->val$context:Landroid/content/Context;

    invoke-static {p1}, Lcom/framework/starlib/permission/rom/QikuUtils;->applyPermission(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    const-string p1, "FloatPermissionManager"

    const-string v0, "ROM:360, user manually refuse OVERLAY_PERMISSION"

    .line 131
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
