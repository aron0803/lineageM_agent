.class public final synthetic L〡/㿊;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic ᡋ:Landroid/widget/EditText;

.field public final synthetic ⰼ:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;[Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L〡/㿊;->ᡋ:Landroid/widget/EditText;

    iput-object p2, p0, L〡/㿊;->ⰼ:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 1
    iget-object v0, p0, L〡/㿊;->ᡋ:Landroid/widget/EditText;

    iget-object v1, p0, L〡/㿊;->ⰼ:[Ljava/lang/String;

    invoke-static {v0, v1, p1, p2}, L〡/ᠰ;->ᡋ(Landroid/widget/EditText;[Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method
