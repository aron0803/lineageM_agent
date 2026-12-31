.class public final synthetic L㒌/㓁;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic ᡋ:[Ljava/lang/String;

.field public final synthetic ⰼ:[Z

.field public final synthetic 㷘:Lcom/gamebot/sdk/view/EditTextEx;


# direct methods
.method public synthetic constructor <init>([Ljava/lang/String;[ZLcom/gamebot/sdk/view/EditTextEx;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㒌/㓁;->ᡋ:[Ljava/lang/String;

    iput-object p2, p0, L㒌/㓁;->ⰼ:[Z

    iput-object p3, p0, L㒌/㓁;->㷘:Lcom/gamebot/sdk/view/EditTextEx;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 1
    iget-object v0, p0, L㒌/㓁;->ᡋ:[Ljava/lang/String;

    iget-object v1, p0, L㒌/㓁;->ⰼ:[Z

    iget-object v2, p0, L㒌/㓁;->㷘:Lcom/gamebot/sdk/view/EditTextEx;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/lineagem/botv3/service/FloatingViewService;->ވ([Ljava/lang/String;[ZLcom/gamebot/sdk/view/EditTextEx;Landroid/content/DialogInterface;I)V

    return-void
.end method
