.class Lcom/framework/starlib/service/FloatMonkService$1;
.super Lcom/framework/starlib/view/FloatLayout;
.source "FloatMonkService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/framework/starlib/service/FloatMonkService;->createFloatWindow(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/framework/starlib/service/FloatMonkService;


# direct methods
.method constructor <init>(Lcom/framework/starlib/service/FloatMonkService;Landroid/content/Context;Lcom/framework/starlib/service/FloatMonkService;)V
    .locals 0

    .line 178
    iput-object p1, p0, Lcom/framework/starlib/service/FloatMonkService$1;->this$0:Lcom/framework/starlib/service/FloatMonkService;

    invoke-direct {p0, p2, p3}, Lcom/framework/starlib/view/FloatLayout;-><init>(Landroid/content/Context;Lcom/framework/starlib/service/FloatMonkService;)V

    return-void
.end method


# virtual methods
.method protected FOnScriptRun()V
    .locals 1

    .line 197
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService$1;->this$0:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0}, Lcom/framework/starlib/service/FloatMonkService;->OnScriptRun()V

    return-void
.end method

.method protected FOnScriptStop()V
    .locals 1

    .line 202
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService$1;->this$0:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0}, Lcom/framework/starlib/service/FloatMonkService;->OnScriptStop()V

    return-void
.end method

.method protected FOnSettingCancel()V
    .locals 1

    .line 187
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService$1;->this$0:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0}, Lcom/framework/starlib/service/FloatMonkService;->OnSettingLoad()V

    return-void
.end method

.method protected FOnSettingSave()V
    .locals 1

    .line 192
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService$1;->this$0:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0}, Lcom/framework/starlib/service/FloatMonkService;->OnSettingSave()V

    return-void
.end method

.method protected FloatViewcreateSettingView(Landroid/view/LayoutInflater;)V
    .locals 1

    .line 181
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService$1;->this$0:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0, p1}, Lcom/framework/starlib/service/FloatMonkService;->createSettingView(Landroid/view/LayoutInflater;)V

    return-void
.end method

.method protected FonScriptEnd()V
    .locals 1

    .line 207
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService$1;->this$0:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0}, Lcom/framework/starlib/service/FloatMonkService;->onScriptEnd()V

    return-void
.end method

.method protected fgetSettingLayoutResId()I
    .locals 1

    .line 212
    iget-object v0, p0, Lcom/framework/starlib/service/FloatMonkService$1;->this$0:Lcom/framework/starlib/service/FloatMonkService;

    invoke-virtual {v0}, Lcom/framework/starlib/service/FloatMonkService;->getSettingLayoutResId()I

    move-result v0

    return v0
.end method
