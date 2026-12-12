.class public final Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker$addListenerToWheelPicker$1;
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
    "com/aigestudio/wheelpicker/widgets/WheelAreaPicker$addListenerToWheelPicker$1",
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
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker$addListenerToWheelPicker$1;->this$0:Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;
  .line 100
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onItemSelected(Lcom/aigestudio/wheelpicker/WheelPicker;Ljava/lang/Object;I)V
  .registers 4
    const-string p2, "picker"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 103
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker$addListenerToWheelPicker$1;->this$0:Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;
    invoke-static { p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->access$getProvinceList$p(Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;)Ljava/util/List;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result p1
    if-ge p3, p1, :L0
  .line 104
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker$addListenerToWheelPicker$1;->this$0:Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;
    invoke-static { p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->access$getProvinceList$p(Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;)Ljava/util/List;
    move-result-object p2
    invoke-interface { p2, p3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Lcom/aigestudio/wheelpicker/model/Province;
    invoke-virtual { p2 }, Lcom/aigestudio/wheelpicker/model/Province;->getCity()Ljava/util/List;
    move-result-object p2
    invoke-static { p1, p2 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->access$setCityList$p(Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;Ljava/util/List;)V
  .line 105
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker$addListenerToWheelPicker$1;->this$0:Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;
    invoke-static { p1, p3 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->access$setCityAndAreaData(Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;I)V
  :L0
    return-void
.end method
