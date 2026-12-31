.class public final synthetic L㒌/ᛸ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;


# instance fields
.field public final synthetic Ⲩ:[Z


# direct methods
.method public synthetic constructor <init>([Z)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㒌/ᛸ;->Ⲩ:[Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;IZ)V
    .registers 5

    .line 1
    iget-object v0, p0, L㒌/ᛸ;->Ⲩ:[Z

    invoke-static {v0, p1, p2, p3}, Lcom/lineagem/botv3/service/FloatingViewService;->ݻ([ZLandroid/content/DialogInterface;IZ)V

    return-void
.end method
