.class public final synthetic Lᆎ/䀂;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ܟ:Lcom/lineagem/botv3/MainActivity;

.field public final synthetic ⵢ:Lcom/lineagem/botv3/verification/VersionModel;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/MainActivity;Lcom/lineagem/botv3/verification/VersionModel;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lᆎ/䀂;->ܟ:Lcom/lineagem/botv3/MainActivity;

    iput-object p2, p0, Lᆎ/䀂;->ⵢ:Lcom/lineagem/botv3/verification/VersionModel;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lᆎ/䀂;->ܟ:Lcom/lineagem/botv3/MainActivity;

    iget-object v1, p0, Lᆎ/䀂;->ⵢ:Lcom/lineagem/botv3/verification/VersionModel;

    invoke-static {v0, v1, p1}, Lcom/lineagem/botv3/MainActivity;->ڴ(Lcom/lineagem/botv3/MainActivity;Lcom/lineagem/botv3/verification/VersionModel;Landroid/view/View;)V

    return-void
.end method
