.class public final synthetic L㫙/ⅉ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ࠀ:Lcom/lineagem/botv3/model/㵡;

.field public final synthetic ᥤ:Landroid/content/Context;

.field public final synthetic 㟽:L㫙/ᗝ;


# direct methods
.method public synthetic constructor <init>(L㫙/ᗝ;Lcom/lineagem/botv3/model/㵡;Landroid/content/Context;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㫙/ⅉ;->㟽:L㫙/ᗝ;

    iput-object p2, p0, L㫙/ⅉ;->ࠀ:Lcom/lineagem/botv3/model/㵡;

    iput-object p3, p0, L㫙/ⅉ;->ᥤ:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 1
    iget-object v0, p0, L㫙/ⅉ;->㟽:L㫙/ᗝ;

    iget-object v1, p0, L㫙/ⅉ;->ࠀ:Lcom/lineagem/botv3/model/㵡;

    iget-object v2, p0, L㫙/ⅉ;->ᥤ:Landroid/content/Context;

    invoke-static {v0, v1, v2, p1}, L㫙/ᗝ;->ᡨ(L㫙/ᗝ;Lcom/lineagem/botv3/model/㵡;Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method
