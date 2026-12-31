.class public final synthetic L㖛/ᥤ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ࠀ:Lcom/lineagem/botv3/verification/VersionModel;

.field public final synthetic 㟽:Lcom/lineagem/botv3/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/MainActivity;Lcom/lineagem/botv3/verification/VersionModel;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㖛/ᥤ;->㟽:Lcom/lineagem/botv3/MainActivity;

    iput-object p2, p0, L㖛/ᥤ;->ࠀ:Lcom/lineagem/botv3/verification/VersionModel;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, L㖛/ᥤ;->㟽:Lcom/lineagem/botv3/MainActivity;

    iget-object v1, p0, L㖛/ᥤ;->ࠀ:Lcom/lineagem/botv3/verification/VersionModel;

    invoke-static {v0, v1, p1}, Lcom/lineagem/botv3/MainActivity;->䅈(Lcom/lineagem/botv3/MainActivity;Lcom/lineagem/botv3/verification/VersionModel;Landroid/view/View;)V

    return-void
.end method
