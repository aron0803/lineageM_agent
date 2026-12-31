.class public final synthetic L㧭/ᘢ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic ࠀ:Landroidx/appcompat/widget/AppCompatSpinner;

.field public final synthetic ᥤ:Landroidx/appcompat/widget/AppCompatSpinner;

.field public final synthetic 㟽:Lcom/lineagem/botv3/service/FloatingViewService;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;Landroidx/appcompat/widget/AppCompatSpinner;Landroidx/appcompat/widget/AppCompatSpinner;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㧭/ᘢ;->㟽:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-object p2, p0, L㧭/ᘢ;->ࠀ:Landroidx/appcompat/widget/AppCompatSpinner;

    iput-object p3, p0, L㧭/ᘢ;->ᥤ:Landroidx/appcompat/widget/AppCompatSpinner;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    .line 1
    iget-object v0, p0, L㧭/ᘢ;->㟽:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-object v1, p0, L㧭/ᘢ;->ࠀ:Landroidx/appcompat/widget/AppCompatSpinner;

    iget-object v2, p0, L㧭/ᘢ;->ᥤ:Landroidx/appcompat/widget/AppCompatSpinner;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/lineagem/botv3/service/FloatingViewService;->㣒(Lcom/lineagem/botv3/service/FloatingViewService;Landroidx/appcompat/widget/AppCompatSpinner;Landroidx/appcompat/widget/AppCompatSpinner;Landroid/content/DialogInterface;I)V

    return-void
.end method
