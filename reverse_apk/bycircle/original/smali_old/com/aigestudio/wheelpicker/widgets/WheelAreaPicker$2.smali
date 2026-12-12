.class Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker$2;
.super Ljava/lang/Object;
.implements Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;
.source "WheelAreaPicker.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->addListenerToWheelPicker()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;

.method constructor <init>(Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;)V
  .registers 2
  .line 122
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker$2;->this$0:Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onItemSelected(Lcom/aigestudio/wheelpicker/WheelPicker;Ljava/lang/Object;I)V
  .registers 4
  .line 126
    iget-object p1, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker$2;->this$0:Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;
    invoke-static { p1 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->access$300(Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;)Lcom/aigestudio/wheelpicker/WheelPicker;
    move-result-object p1
    iget-object p2, p0, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker$2;->this$0:Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;
    invoke-static { p2 }, Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;->access$000(Lcom/aigestudio/wheelpicker/widgets/WheelAreaPicker;)Ljava/util/List;
    move-result-object p2
    invoke-interface { p2, p3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Lcom/aigestudio/wheelpicker/model/City;
    invoke-virtual { p2 }, Lcom/aigestudio/wheelpicker/model/City;->getArea()Ljava/util/List;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V
    return-void
.end method
