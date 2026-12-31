.class public final synthetic L㜫/ᥤ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ࠀ:Landroid/widget/CompoundButton$OnCheckedChangeListener;

.field public final synthetic 㟽:Lcom/gamebot/sdk/view/CheckBoxEx;


# direct methods
.method public synthetic constructor <init>(Lcom/gamebot/sdk/view/CheckBoxEx;Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, L㜫/ᥤ;->㟽:Lcom/gamebot/sdk/view/CheckBoxEx;

    iput-object p2, p0, L㜫/ᥤ;->ࠀ:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget-object v0, p0, L㜫/ᥤ;->㟽:Lcom/gamebot/sdk/view/CheckBoxEx;

    iget-object v1, p0, L㜫/ᥤ;->ࠀ:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-static {v0, v1}, Lcom/gamebot/sdk/view/CheckBoxEx;->㟽(Lcom/gamebot/sdk/view/CheckBoxEx;Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method
