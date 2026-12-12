.class public final Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker$addListenerToWheelPicker$2;
.super Ljava/lang/Object;
.implements Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;
.source "WheelAreaPicker.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->addListenerToWheelPicker()V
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
    "com/aigestudio/wheelpicker/widgets/WheelAreaPicker$addListenerToWheelPicker$2",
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

.field final synthetic this$0:Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;

.method constructor <init>(Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;)V
  .registers 2
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker$addListenerToWheelPicker$2;->this$0:Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;
  .line 110
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onItemSelected(Lcom/aigestudio/wheelpicker/WheelPicker;Ljava/lang/Object;I)V
  .registers 6
    const-string p2, "picker"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 113
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker$addListenerToWheelPicker$2;->this$0:Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;
    invoke-static { p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->access$getCityList$p(Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;)Ljava/util/List;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result p1
    if-ge p3, p1, :L3
  .line 114
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker$addListenerToWheelPicker$2;->this$0:Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;
    invoke-static { p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->access$getAreaPicker$p(Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;)Lcom/aigestudio/wheelpicker/WheelPicker;
    move-result-object p1
    const/4 p2, 0
    const-string v0, "areaPicker"
    if-nez p1, :L0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object p1, p2
  :L0
    iget-object v1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker$addListenerToWheelPicker$2;->this$0:Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;
    invoke-static { v1 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->access$getCityList$p(Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;)Ljava/util/List;
    move-result-object v1
    invoke-interface { v1, p3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p3
    check-cast p3, Lcom/aigestudio/wheelpicker/model/City;
    invoke-virtual { p3 }, Lcom/aigestudio/wheelpicker/model/City;->getArea()Ljava/util/List;
    move-result-object p3
    invoke-virtual { p1, p3 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V
  .line 115
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker$addListenerToWheelPicker$2;->this$0:Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;
    invoke-static { p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->access$getAreaPicker$p(Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;)Lcom/aigestudio/wheelpicker/WheelPicker;
    move-result-object p1
    if-nez p1, :L1
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    goto :L2
  :L1
    move-object p2, p1
  :L2
    const/4 p1, 0
    invoke-virtual { p2, p1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setSelectedItemPosition(I)V
  :L3
    return-void
.end method
