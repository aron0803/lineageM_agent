.class public final synthetic L㧭/ᖙ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic ࠀ:Landroid/widget/EditText;

.field public final synthetic ᥤ:Landroid/widget/EditText;

.field public final synthetic 㔜:L㫙/〇;

.field public final synthetic 㟽:Lcom/lineagem/botv3/service/FloatingViewService;

.field public final synthetic 䅓:Landroidx/appcompat/widget/AppCompatCheckBox;


# direct methods
.method public synthetic constructor <init>(Lcom/lineagem/botv3/service/FloatingViewService;Landroid/widget/EditText;Landroid/widget/EditText;Landroidx/appcompat/widget/AppCompatCheckBox;L㫙/〇;)V
    .registers 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㧭/ᖙ;->㟽:Lcom/lineagem/botv3/service/FloatingViewService;

    iput-object p2, p0, L㧭/ᖙ;->ࠀ:Landroid/widget/EditText;

    iput-object p3, p0, L㧭/ᖙ;->ᥤ:Landroid/widget/EditText;

    iput-object p4, p0, L㧭/ᖙ;->䅓:Landroidx/appcompat/widget/AppCompatCheckBox;

    iput-object p5, p0, L㧭/ᖙ;->㔜:L㫙/〇;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 8

    .line 1
    iget-object v0, p0, L㧭/ᖙ;->㟽:Lcom/lineagem/botv3/service/FloatingViewService;

    iget-object v1, p0, L㧭/ᖙ;->ࠀ:Landroid/widget/EditText;

    iget-object v2, p0, L㧭/ᖙ;->ᥤ:Landroid/widget/EditText;

    iget-object v3, p0, L㧭/ᖙ;->䅓:Landroidx/appcompat/widget/AppCompatCheckBox;

    iget-object v4, p0, L㧭/ᖙ;->㔜:L㫙/〇;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/lineagem/botv3/service/FloatingViewService;->ᝰ(Lcom/lineagem/botv3/service/FloatingViewService;Landroid/widget/EditText;Landroid/widget/EditText;Landroidx/appcompat/widget/AppCompatCheckBox;L㫙/〇;Landroid/view/View;)V

    return-void
.end method
