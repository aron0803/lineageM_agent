.class public final synthetic LΉ/ڴ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

.field public final synthetic ⵢ:Z

.field public final synthetic 䀂:Z


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;ZZ)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LΉ/ڴ;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-boolean p2, p0, LΉ/ڴ;->ⵢ:Z

    iput-boolean p3, p0, LΉ/ڴ;->䀂:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 1
    iget-object v0, p0, LΉ/ڴ;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-boolean v1, p0, LΉ/ڴ;->ⵢ:Z

    iget-boolean v2, p0, LΉ/ڴ;->䀂:Z

    invoke-static {v0, v1, v2}, Lcom/lineagem/botv3/service/FloatingViewService;->㞌(Lcom/lineagem/botv3/service/FloatingViewService;ZZ)V

    return-void
.end method
