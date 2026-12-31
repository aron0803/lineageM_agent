.class Lcom/lineagem/pronew/service/FloatingViewService$48;
.super Ljava/lang/Object;
.source "FloatingViewService.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lineagem/pronew/service/FloatingViewService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lineagem/pronew/service/FloatingViewService$48$DeleteDailyRecordTask;
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lineagem/pronew/service/FloatingViewService;


# direct methods
.method constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;)V
    .locals 0

    .line 7137
    iput-object p1, p0, Lcom/lineagem/pronew/service/FloatingViewService$48;->this$0:Lcom/lineagem/pronew/service/FloatingViewService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 7139
    new-instance v0, Lcom/lineagem/pronew/service/FloatingViewService$48$DeleteDailyRecordTask;

    invoke-direct {v0, p0}, Lcom/lineagem/pronew/service/FloatingViewService$48$DeleteDailyRecordTask;-><init>(Lcom/lineagem/pronew/service/FloatingViewService$48;)V

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Integer;

    .line 7140
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x1

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Lcom/lineagem/pronew/service/FloatingViewService$48$DeleteDailyRecordTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method
