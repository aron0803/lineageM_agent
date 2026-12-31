.class public final synthetic Lਜ/㭋;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic ࠀ:Landroid/widget/EditText;

.field public final synthetic ᥤ:[Ljava/lang/String;

.field public final synthetic 㟽:Lਜ/䀿;


# direct methods
.method public synthetic constructor <init>(Lਜ/䀿;Landroid/widget/EditText;[Ljava/lang/String;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lਜ/㭋;->㟽:Lਜ/䀿;

    iput-object p2, p0, Lਜ/㭋;->ࠀ:Landroid/widget/EditText;

    iput-object p3, p0, Lਜ/㭋;->ᥤ:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 1
    iget-object v0, p0, Lਜ/㭋;->㟽:Lਜ/䀿;

    iget-object v1, p0, Lਜ/㭋;->ࠀ:Landroid/widget/EditText;

    iget-object v2, p0, Lਜ/㭋;->ᥤ:[Ljava/lang/String;

    invoke-static {v0, v1, v2, p1, p2}, Lਜ/䀿;->㟽(Lਜ/䀿;Landroid/widget/EditText;[Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method
