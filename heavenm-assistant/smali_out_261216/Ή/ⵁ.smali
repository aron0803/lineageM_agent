.class public final synthetic LΉ/ⵁ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic ܟ:Landroid/widget/LinearLayout;

.field public final synthetic ⵢ:Landroid/widget/ScrollView;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/ScrollView;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LΉ/ⵁ;->ܟ:Landroid/widget/LinearLayout;

    iput-object p2, p0, LΉ/ⵁ;->ⵢ:Landroid/widget/ScrollView;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 5

    .line 1
    iget-object v0, p0, LΉ/ⵁ;->ܟ:Landroid/widget/LinearLayout;

    iget-object v1, p0, LΉ/ⵁ;->ⵢ:Landroid/widget/ScrollView;

    invoke-static {v0, v1, p1, p2}, Lcom/lineagem/botv3/service/FloatingViewService;->ᣡ(Landroid/widget/LinearLayout;Landroid/widget/ScrollView;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
