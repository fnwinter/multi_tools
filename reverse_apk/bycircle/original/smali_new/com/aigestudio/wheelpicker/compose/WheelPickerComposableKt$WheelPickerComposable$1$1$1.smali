.class public final Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$1$1$1;
.super Ljava/lang/Object;
.implements Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;
.source "WheelPickerComposable.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$1;->invoke(Landroid/content/Context;)Lcom/aigestudio/wheelpicker/WheelPicker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\"\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0016\u00a8\u0006\n"
  }
  d2 = {
    "com/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$1$1$1",
    "Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;",
    "onItemSelected",
    "",
    "picker",
    "Lcom/aigestudio/wheelpicker/WheelPicker;",
    "data",
    "",
    "position",
    "",
    "WheelPicker_release"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field final synthetic $onItemSelected:Lkotlin/jvm/functions/Function3;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function3<",
      "Lcom/aigestudio/wheelpicker/WheelPicker;",
      "Ljava/lang/Object;",
      "Ljava/lang/Integer;",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Lkotlin/jvm/functions/Function3;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlin/jvm/functions/Function3<",
      "-",
      "Lcom/aigestudio/wheelpicker/WheelPicker;",
      "Ljava/lang/Object;",
      "-",
      "Ljava/lang/Integer;",
      "Lkotlin/Unit;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$1$1$1;->$onItemSelected:Lkotlin/jvm/functions/Function3;
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onItemSelected(Lcom/aigestudio/wheelpicker/WheelPicker;Ljava/lang/Object;I)V
  .registers 5
    const-string v0, "picker"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 34
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$1$1$1;->$onItemSelected:Lkotlin/jvm/functions/Function3;
    if-eqz v0, :L0
    invoke-static { p3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p3
    invoke-interface { v0, p1, p2, p3 }, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    return-void
.end method
