.class public final synthetic L㫙/㟽;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ࠀ:Landroid/widget/EditText;

.field public final synthetic 㟽:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Landroid/widget/EditText;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㫙/㟽;->㟽:Landroid/content/Context;

    iput-object p2, p0, L㫙/㟽;->ࠀ:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 1
    iget-object v0, p0, L㫙/㟽;->㟽:Landroid/content/Context;

    iget-object v1, p0, L㫙/㟽;->ࠀ:Landroid/widget/EditText;

    invoke-static {v0, v1, p1}, L㫙/ᥤ;->㔜(Landroid/content/Context;Landroid/widget/EditText;Landroid/view/View;)V

    return-void
.end method
