.class public final synthetic L㒌/ݻ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

.field public final synthetic ⰼ:I


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;I)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㒌/ݻ;->ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

    iput p2, p0, L㒌/ݻ;->ⰼ:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget-object v0, p0, L㒌/ݻ;->ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

    iget v1, p0, L㒌/ݻ;->ⰼ:I

    invoke-static {v0, v1}, Lcom/lineagem/botv3/service/FloatingViewService;->ఓ(Lcom/lineagem/botv3/service/FloatingViewService;I)V

    return-void
.end method
