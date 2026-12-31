.class public final synthetic L㧭/㠦;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic 㟽:L㫙/ᥤ;


# direct methods
.method public synthetic constructor <init>(L㫙/ᥤ;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㧭/㠦;->㟽:L㫙/ᥤ;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 1
    iget-object v0, p0, L㧭/㠦;->㟽:L㫙/ᥤ;

    invoke-static {v0, p1}, Lcom/lineagem/botv3/service/FloatingViewService;->䄵(L㫙/ᥤ;Landroid/view/View;)V

    return-void
.end method
