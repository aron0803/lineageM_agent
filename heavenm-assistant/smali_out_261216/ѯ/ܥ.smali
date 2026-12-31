.class public final synthetic Lѯ/ܥ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ܟ:Lѯ/Ṡ;

.field public final synthetic ⵢ:Lѯ/Ṡ$ܟ;


# direct methods
.method public synthetic constructor <init>(Lѯ/Ṡ;Lѯ/Ṡ$ܟ;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lѯ/ܥ;->ܟ:Lѯ/Ṡ;

    iput-object p2, p0, Lѯ/ܥ;->ⵢ:Lѯ/Ṡ$ܟ;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lѯ/ܥ;->ܟ:Lѯ/Ṡ;

    iget-object v1, p0, Lѯ/ܥ;->ⵢ:Lѯ/Ṡ$ܟ;

    invoke-static {v0, v1, p1}, Lѯ/Ṡ;->ㄾ(Lѯ/Ṡ;Lѯ/Ṡ$ܟ;Landroid/view/View;)V

    return-void
.end method
