.class public final synthetic L㫙/㬓;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ࠀ:I

.field public final synthetic 㟽:L㫙/䅈;


# direct methods
.method public synthetic constructor <init>(L㫙/䅈;I)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㫙/㬓;->㟽:L㫙/䅈;

    iput p2, p0, L㫙/㬓;->ࠀ:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, L㫙/㬓;->㟽:L㫙/䅈;

    iget v1, p0, L㫙/㬓;->ࠀ:I

    invoke-static {v0, v1, p1}, L㫙/䅈;->え(L㫙/䅈;ILandroid/view/View;)V

    return-void
.end method
