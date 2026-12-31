.class public final synthetic L㫙/ഋ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ࠀ:L㫙/ᗝ$㟽;

.field public final synthetic 㟽:L㫙/ᗝ;


# direct methods
.method public synthetic constructor <init>(L㫙/ᗝ;L㫙/ᗝ$㟽;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㫙/ഋ;->㟽:L㫙/ᗝ;

    iput-object p2, p0, L㫙/ഋ;->ࠀ:L㫙/ᗝ$㟽;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, L㫙/ഋ;->㟽:L㫙/ᗝ;

    iget-object v1, p0, L㫙/ഋ;->ࠀ:L㫙/ᗝ$㟽;

    invoke-static {v0, v1, p1}, L㫙/ᗝ;->ઔ(L㫙/ᗝ;L㫙/ᗝ$㟽;Landroid/view/View;)V

    return-void
.end method
