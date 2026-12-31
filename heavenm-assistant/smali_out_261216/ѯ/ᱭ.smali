.class public final synthetic Lѯ/ᱭ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ܟ:Lѯ/Ṡ;

.field public final synthetic ⵢ:Lcom/lineagem/botv3/model/ᬈ;


# direct methods
.method public synthetic constructor <init>(Lѯ/Ṡ;Lcom/lineagem/botv3/model/ᬈ;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lѯ/ᱭ;->ܟ:Lѯ/Ṡ;

    iput-object p2, p0, Lѯ/ᱭ;->ⵢ:Lcom/lineagem/botv3/model/ᬈ;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lѯ/ᱭ;->ܟ:Lѯ/Ṡ;

    iget-object v1, p0, Lѯ/ᱭ;->ⵢ:Lcom/lineagem/botv3/model/ᬈ;

    invoke-static {v0, v1, p1}, Lѯ/Ṡ;->㚎(Lѯ/Ṡ;Lcom/lineagem/botv3/model/ᬈ;Landroid/view/View;)V

    return-void
.end method
