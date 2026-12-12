.class final Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$2;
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
    "Lcom/aigestudio/wheelpicker/WheelPicker;",
    "Lkotlin/Unit;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
  }
  d2 = {
    "<anonymous>",
    "",
    "view",
    "Lcom/aigestudio/wheelpicker/WheelPicker;",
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

.field final synthetic $selectedItemPosition:I

.method constructor <init>(Ljava/util/List;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "*>;I)V"
    }
  .end annotation
  .registers 3
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$2;->$data:Ljava/util/List;
    iput p2, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$2;->$selectedItemPosition:I
    const/4 p1, 1
    invoke-direct { p0, p1 }, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    return-void
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 2
  .line 25
    check-cast p1, Lcom/aigestudio/wheelpicker/WheelPicker;
    invoke-virtual { p0, p1 }, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$2;->invoke(Lcom/aigestudio/wheelpicker/WheelPicker;)V
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method

.method public final invoke(Lcom/aigestudio/wheelpicker/WheelPicker;)V
  .registers 4
    const-string/jumbo v0, "view"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 41
    invoke-virtual { p1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getData()Ljava/util/List;
    move-result-object v0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$2;->$data:Ljava/util/List;
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 42
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$2;->$data:Ljava/util/List;
    invoke-virtual { p1, v0 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V
  :L0
  .line 44
    invoke-virtual { p1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getSelectedItemPosition()I
    move-result v0
    iget v1, p0, Lcom/aigestudio/wheelpicker/compose/WheelPickerComposableKt$WheelPickerComposable$2;->$selectedItemPosition:I
    if-eq v0, v1, :L1
  .line 45
    invoke-virtual { p1, v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setSelectedItemPosition(I)V
  :L1
    return-void
.end method
