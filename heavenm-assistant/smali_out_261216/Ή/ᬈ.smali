.class public final synthetic LΉ/ᬈ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic ܟ:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/LinearLayout;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LΉ/ᬈ;->ܟ:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 4

    .line 1
    iget-object v0, p0, LΉ/ᬈ;->ܟ:Landroid/widget/LinearLayout;

    invoke-static {v0, p1, p2}, Lcom/lineagem/botv3/service/FloatingViewService;->Կ(Landroid/widget/LinearLayout;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
