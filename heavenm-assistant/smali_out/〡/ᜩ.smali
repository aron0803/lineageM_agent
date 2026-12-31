.class public final synthetic L〡/ᜩ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic ᡋ:L〡/㭈;

.field public final synthetic ⰼ:Landroid/widget/EditText;

.field public final synthetic 㷘:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(L〡/㭈;Landroid/widget/EditText;[Ljava/lang/String;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L〡/ᜩ;->ᡋ:L〡/㭈;

    iput-object p2, p0, L〡/ᜩ;->ⰼ:Landroid/widget/EditText;

    iput-object p3, p0, L〡/ᜩ;->㷘:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 1
    iget-object v0, p0, L〡/ᜩ;->ᡋ:L〡/㭈;

    iget-object v1, p0, L〡/ᜩ;->ⰼ:Landroid/widget/EditText;

    iget-object v2, p0, L〡/ᜩ;->㷘:[Ljava/lang/String;

    invoke-static {v0, v1, v2, p1, p2}, L〡/㭈;->ⰼ(L〡/㭈;Landroid/widget/EditText;[Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method
