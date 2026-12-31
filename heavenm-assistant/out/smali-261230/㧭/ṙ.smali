.class public final synthetic L㧭/ṙ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic ࠀ:Landroid/widget/EditText;

.field public final synthetic 㟽:Lcom/gamebot/sdk/view/EditTextEx;


# direct methods
.method public synthetic constructor <init>(Lcom/gamebot/sdk/view/EditTextEx;Landroid/widget/EditText;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㧭/ṙ;->㟽:Lcom/gamebot/sdk/view/EditTextEx;

    iput-object p2, p0, L㧭/ṙ;->ࠀ:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 1
    iget-object v0, p0, L㧭/ṙ;->㟽:Lcom/gamebot/sdk/view/EditTextEx;

    iget-object v1, p0, L㧭/ṙ;->ࠀ:Landroid/widget/EditText;

    invoke-static {v0, v1, p1, p2}, Lcom/lineagem/botv3/service/FloatingViewService;->㽫(Lcom/gamebot/sdk/view/EditTextEx;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method
