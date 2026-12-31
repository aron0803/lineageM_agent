.class public final synthetic Lⱽ/䀂;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic ܟ:Lcom/gamebot/sdk/view/CheckBoxEx;

.field public final synthetic ⵢ:Landroid/widget/CompoundButton$OnCheckedChangeListener;


# direct methods
.method public synthetic constructor <init>(Lcom/gamebot/sdk/view/CheckBoxEx;Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lⱽ/䀂;->ܟ:Lcom/gamebot/sdk/view/CheckBoxEx;

    iput-object p2, p0, Lⱽ/䀂;->ⵢ:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget-object v0, p0, Lⱽ/䀂;->ܟ:Lcom/gamebot/sdk/view/CheckBoxEx;

    iget-object v1, p0, Lⱽ/䀂;->ⵢ:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-static {v0, v1}, Lcom/gamebot/sdk/view/CheckBoxEx;->ܟ(Lcom/gamebot/sdk/view/CheckBoxEx;Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method
