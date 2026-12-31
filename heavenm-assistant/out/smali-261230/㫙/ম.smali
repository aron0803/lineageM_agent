.class public final synthetic L㫙/ম;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ࠀ:I

.field public final synthetic ᥤ:[Landroidx/appcompat/widget/AppCompatCheckBox;

.field public final synthetic 㟽:Lcom/lineagem/botv3/model/㵡;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/model/㵡;I[Landroidx/appcompat/widget/AppCompatCheckBox;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㫙/ম;->㟽:Lcom/lineagem/botv3/model/㵡;

    iput p2, p0, L㫙/ম;->ࠀ:I

    iput-object p3, p0, L㫙/ম;->ᥤ:[Landroidx/appcompat/widget/AppCompatCheckBox;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 1
    iget-object v0, p0, L㫙/ম;->㟽:Lcom/lineagem/botv3/model/㵡;

    iget v1, p0, L㫙/ম;->ࠀ:I

    iget-object v2, p0, L㫙/ম;->ᥤ:[Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-static {v0, v1, v2, p1}, L㫙/ᗝ;->ຟ(Lcom/lineagem/botv3/model/㵡;I[Landroidx/appcompat/widget/AppCompatCheckBox;Landroid/view/View;)V

    return-void
.end method
