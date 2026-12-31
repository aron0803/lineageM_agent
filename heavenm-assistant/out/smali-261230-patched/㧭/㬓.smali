.class public final synthetic L㧭/㬓;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ࠀ:Landroid/widget/EditText;

.field public final synthetic ᥤ:L㫙/㙩;

.field public final synthetic 㟽:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;L㫙/㙩;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㧭/㬓;->㟽:Landroid/widget/EditText;

    iput-object p2, p0, L㧭/㬓;->ࠀ:Landroid/widget/EditText;

    iput-object p3, p0, L㧭/㬓;->ᥤ:L㫙/㙩;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 1
    iget-object v0, p0, L㧭/㬓;->㟽:Landroid/widget/EditText;

    iget-object v1, p0, L㧭/㬓;->ࠀ:Landroid/widget/EditText;

    iget-object v2, p0, L㧭/㬓;->ᥤ:L㫙/㙩;

    invoke-static {v0, v1, v2, p1}, Lcom/lineagem/botv3/service/FloatingViewService;->㡍(Landroid/widget/EditText;Landroid/widget/EditText;L㫙/㙩;Landroid/view/View;)V

    return-void
.end method
