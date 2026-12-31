.class public final synthetic L㧭/䄵;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic ࠀ:[Z

.field public final synthetic ᥤ:Lcom/gamebot/sdk/view/EditTextEx;

.field public final synthetic 㟽:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>([Ljava/lang/String;[ZLcom/gamebot/sdk/view/EditTextEx;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㧭/䄵;->㟽:[Ljava/lang/String;

    iput-object p2, p0, L㧭/䄵;->ࠀ:[Z

    iput-object p3, p0, L㧭/䄵;->ᥤ:Lcom/gamebot/sdk/view/EditTextEx;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 1
    iget-object v0, p0, L㧭/䄵;->㟽:[Ljava/lang/String;

    iget-object v1, p0, L㧭/䄵;->ࠀ:[Z

    iget-object v2, p0, L㧭/䄵;->ᥤ:Lcom/gamebot/sdk/view/EditTextEx;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/lineagem/botv3/service/FloatingViewService;->ナ([Ljava/lang/String;[ZLcom/gamebot/sdk/view/EditTextEx;Landroid/content/DialogInterface;I)V

    return-void
.end method
