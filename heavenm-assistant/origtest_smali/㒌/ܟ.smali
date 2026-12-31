.class public final synthetic L㒌/ܟ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

.field public final synthetic ⰼ:Z

.field public final synthetic 㷘:Z


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;ZZ)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㒌/ܟ;->ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-boolean p2, p0, L㒌/ܟ;->ⰼ:Z

    iput-boolean p3, p0, L㒌/ܟ;->㷘:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 1
    iget-object v0, p0, L㒌/ܟ;->ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-boolean v1, p0, L㒌/ܟ;->ⰼ:Z

    iget-boolean v2, p0, L㒌/ܟ;->㷘:Z

    invoke-static {v0, v1, v2}, Lcom/lineagem/botv3/service/FloatingViewService;->㴈(Lcom/lineagem/botv3/service/FloatingViewService;ZZ)V

    return-void
.end method
