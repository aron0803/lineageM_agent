.class public final synthetic LΉ/㳟;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ܟ:Landroid/widget/ScrollView;

.field public final synthetic ⵢ:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/ScrollView;Landroid/widget/LinearLayout;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LΉ/㳟;->ܟ:Landroid/widget/ScrollView;

    iput-object p2, p0, LΉ/㳟;->ⵢ:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget-object v0, p0, LΉ/㳟;->ܟ:Landroid/widget/ScrollView;

    iget-object v1, p0, LΉ/㳟;->ⵢ:Landroid/widget/LinearLayout;

    invoke-static {v0, v1}, Lcom/lineagem/botv3/service/FloatingViewService;->Ў(Landroid/widget/ScrollView;Landroid/widget/LinearLayout;)V

    return-void
.end method
