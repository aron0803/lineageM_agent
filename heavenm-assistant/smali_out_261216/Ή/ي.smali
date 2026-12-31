.class public final synthetic LΉ/ي;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ܟ:Lѯ/ᢟ;


# direct methods
.method public synthetic constructor <init>(Lѯ/ᢟ;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LΉ/ي;->ܟ:Lѯ/ᢟ;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 1
    iget-object v0, p0, LΉ/ي;->ܟ:Lѯ/ᢟ;

    invoke-static {v0, p1}, Lcom/lineagem/botv3/service/FloatingViewService;->ฟ(Lѯ/ᢟ;Landroid/view/View;)V

    return-void
.end method
