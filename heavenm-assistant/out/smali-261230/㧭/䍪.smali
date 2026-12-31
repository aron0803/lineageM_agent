.class public final synthetic L㧭/䍪;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic ࠀ:[Z

.field public final synthetic ᥤ:[Z

.field public final synthetic 㟽:Lcom/lineagem/botv3/service/FloatingViewService;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;[Z[Z)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㧭/䍪;->㟽:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-object p2, p0, L㧭/䍪;->ࠀ:[Z

    iput-object p3, p0, L㧭/䍪;->ᥤ:[Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 1
    iget-object v0, p0, L㧭/䍪;->㟽:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-object v1, p0, L㧭/䍪;->ࠀ:[Z

    iget-object v2, p0, L㧭/䍪;->ᥤ:[Z

    invoke-static {v0, v1, v2, p1, p2}, Lcom/lineagem/botv3/service/FloatingViewService;->ᜠ(Lcom/lineagem/botv3/service/FloatingViewService;[Z[ZLandroid/content/DialogInterface;I)V

    return-void
.end method
