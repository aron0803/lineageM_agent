.class public final synthetic L㧭/ᝰ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ࠀ:I

.field public final synthetic 㟽:Lcom/lineagem/botv3/service/FloatingViewService;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;I)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㧭/ᝰ;->㟽:Lcom/lineagem/botv3/service/FloatingViewService;

    iput p2, p0, L㧭/ᝰ;->ࠀ:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget-object v0, p0, L㧭/ᝰ;->㟽:Lcom/lineagem/botv3/service/FloatingViewService;

    iget v1, p0, L㧭/ᝰ;->ࠀ:I

    invoke-static {v0, v1}, Lcom/lineagem/botv3/service/FloatingViewService;->デ(Lcom/lineagem/botv3/service/FloatingViewService;I)V

    return-void
.end method
