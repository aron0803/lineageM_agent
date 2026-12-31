.class Lcom/framework/starlib/permission/FloatPermissionManager$6;
.super Ljava/lang/Object;
.source "FloatPermissionManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/framework/starlib/permission/FloatPermissionManager;->showConfirmDialog(Landroid/content/Context;Ljava/lang/String;Lcom/framework/starlib/permission/FloatPermissionManager$OnConfirmResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/framework/starlib/permission/FloatPermissionManager;

.field final synthetic val$result:Lcom/framework/starlib/permission/FloatPermissionManager$OnConfirmResult;


# direct methods
.method constructor <init>(Lcom/framework/starlib/permission/FloatPermissionManager;Lcom/framework/starlib/permission/FloatPermissionManager$OnConfirmResult;)V
    .locals 0

    .line 229
    iput-object p1, p0, Lcom/framework/starlib/permission/FloatPermissionManager$6;->this$0:Lcom/framework/starlib/permission/FloatPermissionManager;

    iput-object p2, p0, Lcom/framework/starlib/permission/FloatPermissionManager$6;->val$result:Lcom/framework/starlib/permission/FloatPermissionManager$OnConfirmResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 233
    iget-object p2, p0, Lcom/framework/starlib/permission/FloatPermissionManager$6;->val$result:Lcom/framework/starlib/permission/FloatPermissionManager$OnConfirmResult;

    const/4 v0, 0x0

    invoke-interface {p2, v0}, Lcom/framework/starlib/permission/FloatPermissionManager$OnConfirmResult;->confirmResult(Z)V

    .line 234
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
