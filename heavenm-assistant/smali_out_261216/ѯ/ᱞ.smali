.class public final synthetic Lѯ/ᱞ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ܟ:Lcom/lineagem/botv3/model/ᬈ;

.field public final synthetic ⵢ:I

.field public final synthetic 䀂:[Landroidx/appcompat/widget/AppCompatCheckBox;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/model/ᬈ;I[Landroidx/appcompat/widget/AppCompatCheckBox;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lѯ/ᱞ;->ܟ:Lcom/lineagem/botv3/model/ᬈ;

    iput p2, p0, Lѯ/ᱞ;->ⵢ:I

    iput-object p3, p0, Lѯ/ᱞ;->䀂:[Landroidx/appcompat/widget/AppCompatCheckBox;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lѯ/ᱞ;->ܟ:Lcom/lineagem/botv3/model/ᬈ;

    iget v1, p0, Lѯ/ᱞ;->ⵢ:I

    iget-object v2, p0, Lѯ/ᱞ;->䀂:[Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-static {v0, v1, v2, p1}, Lѯ/Ṡ;->ᱭ(Lcom/lineagem/botv3/model/ᬈ;I[Landroidx/appcompat/widget/AppCompatCheckBox;Landroid/view/View;)V

    return-void
.end method
