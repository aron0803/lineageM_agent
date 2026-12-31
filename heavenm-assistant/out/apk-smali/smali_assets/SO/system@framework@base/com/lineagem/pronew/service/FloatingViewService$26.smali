.class Lcom/lineagem/pronew/service/FloatingViewService$26;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lineagem/pronew/service/FloatingViewService;->ShowYesNoDialog(Ljava/lang/String;)V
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

    .line 5692
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$26;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 5695
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$26;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/lineagem/pronew/service/FloatingViewService;->YesNoReturn:Z

    .line 5696
    iget-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$26;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/lineagem/pronew/service/FloatingViewService;->IsYesNoReturn:Z

    return-void
.end method
