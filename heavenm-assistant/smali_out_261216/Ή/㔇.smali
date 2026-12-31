.class public final synthetic LΉ/㔇;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

.field public final synthetic ⵢ:I


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;I)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LΉ/㔇;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    iput p2, p0, LΉ/㔇;->ⵢ:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget-object v0, p0, LΉ/㔇;->ܟ:Lcom/lineagem/botv3/service/FloatingViewService;

    iget v1, p0, LΉ/㔇;->ⵢ:I

    invoke-static {v0, v1}, Lcom/lineagem/botv3/service/FloatingViewService;->Ϛ(Lcom/lineagem/botv3/service/FloatingViewService;I)V

    return-void
.end method
