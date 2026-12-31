.class Lcom/lineagem/pronew/service/FloatingViewService$8;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lineagem/pronew/service/FloatingViewService;->AddButton_OnClick()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 1370
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$8;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1375
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const-string v0, "F2YKjujnvf7uo8PRjvTu"

    const-string v1, "Az0yBjQGOCAEKhEPDhs="

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 1413
    :pswitch_0
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$8;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v2, "LSB3GxUVJhxFaRRDCgcKFV1ZVh8lIyMNDwB6CQYwHAwFRzgud2cSHChtPxwVBG5HSjBbDg5GBwBRQEFuARI1BxU="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    .line 1414
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$8;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 1403
    :pswitch_1
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$8;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const-string v2, "LSB3GxUVJhxFaRRDCgcKFV1ZVh8lIyMNDwB6CQYwHAwFRzgud2cSHChtPxwVBCdSSmsXCh9HAh4dAnpwHQUBPw=="

    invoke-static {v2}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/lineagem/pronew/service/FloatingViewService;->Execute(Ljava/lang/String;)Ljava/util/List;

    .line 1404
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$8;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-static {v1}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Lcom/lineagem/pronew/StringFog;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Lcom/lineagem/pronew/service/FloatingViewService;->LogD(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x7f080356
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
