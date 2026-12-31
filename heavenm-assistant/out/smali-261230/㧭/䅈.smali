.class public final synthetic L㧭/䅈;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ࠀ:Z

.field public final synthetic ᥤ:Z

.field public final synthetic 㟽:Lcom/lineagem/botv3/service/FloatingViewService;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;ZZ)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㧭/䅈;->㟽:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-boolean p2, p0, L㧭/䅈;->ࠀ:Z

    iput-boolean p3, p0, L㧭/䅈;->ᥤ:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 1
    iget-object v0, p0, L㧭/䅈;->㟽:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-boolean v1, p0, L㧭/䅈;->ࠀ:Z

    iget-boolean v2, p0, L㧭/䅈;->ᥤ:Z

    invoke-static {v0, v1, v2}, Lcom/lineagem/botv3/service/FloatingViewService;->ⱝ(Lcom/lineagem/botv3/service/FloatingViewService;ZZ)V

    return-void
.end method
