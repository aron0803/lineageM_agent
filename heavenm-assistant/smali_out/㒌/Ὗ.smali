.class public final synthetic L㒌/Ὗ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

.field public final synthetic ⰼ:Ljava/lang/String;

.field public final synthetic 㷘:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㒌/Ὗ;->ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-object p2, p0, L㒌/Ὗ;->ⰼ:Ljava/lang/String;

    iput-object p3, p0, L㒌/Ὗ;->㷘:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 1
    iget-object v0, p0, L㒌/Ὗ;->ᡋ:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-object v1, p0, L㒌/Ὗ;->ⰼ:Ljava/lang/String;

    iget-object v2, p0, L㒌/Ὗ;->㷘:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/lineagem/botv3/service/FloatingViewService;->㵯(Lcom/lineagem/botv3/service/FloatingViewService;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
