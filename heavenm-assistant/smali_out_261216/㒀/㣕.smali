.class public final synthetic L㒀/㣕;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic ܟ:L㒀/ᢟ;

.field public final synthetic ⵢ:Landroid/widget/EditText;

.field public final synthetic 䀂:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(L㒀/ᢟ;Landroid/widget/EditText;[Ljava/lang/String;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㒀/㣕;->ܟ:L㒀/ᢟ;

    iput-object p2, p0, L㒀/㣕;->ⵢ:Landroid/widget/EditText;

    iput-object p3, p0, L㒀/㣕;->䀂:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 1
    iget-object v0, p0, L㒀/㣕;->ܟ:L㒀/ᢟ;

    iget-object v1, p0, L㒀/㣕;->ⵢ:Landroid/widget/EditText;

    iget-object v2, p0, L㒀/㣕;->䀂:[Ljava/lang/String;

    invoke-static {v0, v1, v2, p1, p2}, L㒀/ᢟ;->ܟ(L㒀/ᢟ;Landroid/widget/EditText;[Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method
