.class Lcom/framework/starlib/view/FloatLayout$3;
.super Ljava/lang/Object;
.source "FloatLayout.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/framework/starlib/view/FloatLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/framework/starlib/view/FloatLayout;


# direct methods
.method constructor <init>(Lcom/framework/starlib/view/FloatLayout;)V
    .locals 0

    .line 491
    iput-object p1, p0, Lcom/framework/starlib/view/FloatLayout$3;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 494
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout$3;->this$0:Lcom/framework/starlib/view/FloatLayout;

    iget p1, p1, Lcom/framework/starlib/view/FloatLayout;->RunButtonType:I

    if-nez p1, :cond_0

    .line 497
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout$3;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {p1}, Lcom/framework/starlib/view/FloatLayout;->FOnScriptRun()V

    goto :goto_0

    .line 501
    :cond_0
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout$3;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-virtual {p1}, Lcom/framework/starlib/view/FloatLayout;->FOnScriptStop()V

    .line 504
    :goto_0
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout$3;->this$0:Lcom/framework/starlib/view/FloatLayout;

    const/4 v0, -0x1

    invoke-static {p1, v0}, Lcom/framework/starlib/view/FloatLayout;->access$302(Lcom/framework/starlib/view/FloatLayout;I)I

    .line 505
    iget-object p1, p0, Lcom/framework/starlib/view/FloatLayout$3;->this$0:Lcom/framework/starlib/view/FloatLayout;

    invoke-static {p1}, Lcom/framework/starlib/view/FloatLayout;->access$400(Lcom/framework/starlib/view/FloatLayout;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/framework/starlib/view/FloatLayout;->access$500(Lcom/framework/starlib/view/FloatLayout;I)V

    return-void
.end method
