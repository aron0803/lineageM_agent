.class public final synthetic L㫙/ᑪ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ࠀ:Landroid/content/Context;

.field public final synthetic ᥤ:Landroid/widget/EditText;

.field public final synthetic 㟽:L㫙/䅈;

.field public final synthetic 䅓:Lcom/lineagem/botv3/model/㒄;


# direct methods
.method public synthetic constructor <init>(L㫙/䅈;Landroid/content/Context;Landroid/widget/EditText;Lcom/lineagem/botv3/model/㒄;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㫙/ᑪ;->㟽:L㫙/䅈;

    iput-object p2, p0, L㫙/ᑪ;->ࠀ:Landroid/content/Context;

    iput-object p3, p0, L㫙/ᑪ;->ᥤ:Landroid/widget/EditText;

    iput-object p4, p0, L㫙/ᑪ;->䅓:Lcom/lineagem/botv3/model/㒄;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 6

    .line 1
    iget-object v0, p0, L㫙/ᑪ;->㟽:L㫙/䅈;

    iget-object v1, p0, L㫙/ᑪ;->ࠀ:Landroid/content/Context;

    iget-object v2, p0, L㫙/ᑪ;->ᥤ:Landroid/widget/EditText;

    iget-object v3, p0, L㫙/ᑪ;->䅓:Lcom/lineagem/botv3/model/㒄;

    invoke-static {v0, v1, v2, v3, p1}, L㫙/䅈;->㟽(L㫙/䅈;Landroid/content/Context;Landroid/widget/EditText;Lcom/lineagem/botv3/model/㒄;Landroid/view/View;)V

    return-void
.end method
