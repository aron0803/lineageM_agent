.class public final synthetic Lଡ଼/䀻;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Lcom/lineagem/botv3/model/ฝ;

.field public final synthetic ⰼ:I

.field public final synthetic 㷘:[Landroidx/appcompat/widget/AppCompatCheckBox;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/model/ฝ;I[Landroidx/appcompat/widget/AppCompatCheckBox;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lଡ଼/䀻;->ᡋ:Lcom/lineagem/botv3/model/ฝ;

    iput p2, p0, Lଡ଼/䀻;->ⰼ:I

    iput-object p3, p0, Lଡ଼/䀻;->㷘:[Landroidx/appcompat/widget/AppCompatCheckBox;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lଡ଼/䀻;->ᡋ:Lcom/lineagem/botv3/model/ฝ;

    iget v1, p0, Lଡ଼/䀻;->ⰼ:I

    iget-object v2, p0, Lଡ଼/䀻;->㷘:[Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-static {v0, v1, v2, p1}, Lଡ଼/㨒;->䀻(Lcom/lineagem/botv3/model/ฝ;I[Landroidx/appcompat/widget/AppCompatCheckBox;Landroid/view/View;)V

    return-void
.end method
