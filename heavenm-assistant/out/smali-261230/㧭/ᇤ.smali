.class public final synthetic L㧭/ᇤ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ࠀ:Ljava/lang/String;

.field public final synthetic ᥤ:Ljava/lang/String;

.field public final synthetic 㟽:Lcom/lineagem/botv3/service/FloatingViewService;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㧭/ᇤ;->㟽:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-object p2, p0, L㧭/ᇤ;->ࠀ:Ljava/lang/String;

    iput-object p3, p0, L㧭/ᇤ;->ᥤ:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 1
    iget-object v0, p0, L㧭/ᇤ;->㟽:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-object v1, p0, L㧭/ᇤ;->ࠀ:Ljava/lang/String;

    iget-object v2, p0, L㧭/ᇤ;->ᥤ:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/lineagem/botv3/service/FloatingViewService;->ᐙ(Lcom/lineagem/botv3/service/FloatingViewService;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
