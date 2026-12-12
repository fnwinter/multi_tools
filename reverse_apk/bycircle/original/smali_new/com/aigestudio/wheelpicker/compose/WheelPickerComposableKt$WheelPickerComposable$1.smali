.class final Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$1;
.super Lkotlin/jvm/internal/Lambda;
.implements Lkotlin/jvm/functions/Function1;
.source "WheelPickerComposable.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt;->WheelPickerComposable(Ljava/util/List;Landroidx/compose/ui/Modifier;ILkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/jvm/internal/Lambda;",
    "Lkotlin/jvm/functions/Function1<",
    "Landroid/content/Context;",
    "Lcom/aigestudio/wheelpicker/WheelPicker;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
  }
  d2 = {
    "<anonymous>",
    "Lcom/aigestudio/wheelpicker/WheelPicker;",
    "context",
    "Landroid/content/Context;",
    "invoke"
  }
  k = 3
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field final synthetic $data:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "*>;"
    }
  .end annotation
.end field

.field final synthetic $factory:Lkotlin/jvm/functions/Function1;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function1<",
      "Lcom/aigestudio/wheelpicker/WheelPicker;",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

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

.field final synthetic $selectedItemPosition:I

.method constructor <init>(Ljava/util/List;ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function3;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "*>;I",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Lcom/aigestudio/wheelpicker/WheelPicker;",
      "Lkotlin/Unit;",
      ">;",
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
  .registers 5
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$1;->$data:Ljava/util/List;
    iput p2, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$1;->$selectedItemPosition:I
    iput-object p3, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$1;->$factory:Lkotlin/jvm/functions/Function1;
    iput-object p4, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$1;->$onItemSelected:Lkotlin/jvm/functions/Function3;
    const/4 p1, 1
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public final invoke(Landroid/content/Context;)Lcom/aigestudio/wheelpicker/WheelPicker;
  .registers 6
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 28
    new-instance v0, Lcom/aigestudio/wheelpicker/WheelPicker;
    const/4 v1, 0
    const/4 v2, 2
    invoke-direct { v0, p1, v1, v2, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$1;->$data:Ljava/util/List;
    iget v1, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$1;->$selectedItemPosition:I
    iget-object v2, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$1;->$factory:Lkotlin/jvm/functions/Function1;
    iget-object v3, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$1;->$onItemSelected:Lkotlin/jvm/functions/Function3;
  .line 29
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V
  .line 30
    invoke-virtual { v0, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setSelectedItemPosition(I)V
    if-eqz v2, :L0
  .line 31
    invoke-interface { v2, v0 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
  :L0
  .line 32
    new-instance p1, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$1$1$1;
    invoke-direct { p1, v3 }, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$1$1$1;-><init>(Lkotlin/jvm/functions/Function3;)V
    check-cast p1, Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;
    invoke-virtual { v0, p1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setOnItemSelectedListener(Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;)V
    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 2
  .line 25
    check-cast p1, Landroid/content/Context;
    invoke-virtual { p0, p1 }, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$1;->invoke(Landroid/content/Context;)Lcom/aigestudio/wheelpicker/WheelPicker;
    move-result-object p1
    return-object p1
.end method
