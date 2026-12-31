.class public final synthetic LΉ/ᬉ;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/app/TimePickerDialog$OnTimeSetListener;


# instance fields
.field public final synthetic ᝠ:Landroidx/appcompat/widget/AppCompatButton;


# direct methods
.method public synthetic constructor <init>(Landroidx/appcompat/widget/AppCompatButton;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LΉ/ᬉ;->ᝠ:Landroidx/appcompat/widget/AppCompatButton;

    return-void
.end method


# virtual methods
.method public final onTimeSet(Landroid/widget/TimePicker;II)V
    .registers 5

    .line 1
    iget-object v0, p0, LΉ/ᬉ;->ᝠ:Landroidx/appcompat/widget/AppCompatButton;

    invoke-static {v0, p1, p2, p3}, Lcom/lineagem/botv3/service/FloatingViewService;->㴑(Landroidx/appcompat/widget/AppCompatButton;Landroid/widget/TimePicker;II)V

    return-void
.end method
