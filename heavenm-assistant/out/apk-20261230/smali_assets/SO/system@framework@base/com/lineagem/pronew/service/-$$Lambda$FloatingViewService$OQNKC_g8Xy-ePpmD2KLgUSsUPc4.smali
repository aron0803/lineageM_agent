.class public final synthetic Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$OQNKC_g8Xy-ePpmD2KLgUSsUPc4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/lineagem/pronew/service/FloatingViewService;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/pronew/service/FloatingViewService;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$OQNKC_g8Xy-ePpmD2KLgUSsUPc4;->f$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iput-object p2, p0, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$OQNKC_g8Xy-ePpmD2KLgUSsUPc4;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget-object v0, p0, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$OQNKC_g8Xy-ePpmD2KLgUSsUPc4;->f$0:Lcom/lineagem/pronew/service/FloatingViewService;

    iget-object v1, p0, Lcom/lineagem/pronew/service/-$$Lambda$FloatingViewService$OQNKC_g8Xy-ePpmD2KLgUSsUPc4;->f$1:Ljava/util/List;

    invoke-virtual {v0, v1, p1, p2}, Lcom/lineagem/pronew/service/FloatingViewService;->lambda$ShowChooseList$9$FloatingViewService(Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method
