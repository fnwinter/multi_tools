.class public final Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2504CSpeedDialog$1$onBind$1$1;
.super Ljava/lang/Object;
.implements Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;
.source "DeviceManage2501Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2504CSpeedDialog$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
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
    "com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2504CSpeedDialog$1$onBind$1$1",
    "Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;",
    "onItemSelected",
    "",
    "picker",
    "Lcom/aigestudio/wheelpicker/WheelPicker;",
    "data",
    "",
    "position",
    "",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field final synthetic $flywheelList:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Ljava/util/ArrayList<",
      "Ljava/lang/String;",
      ">;>;"
    }
  .end annotation
.end field

.field final synthetic $wp2:Lcom/aigestudio/wheelpicker/WheelPicker;

.method constructor <init>(Ljava/util/ArrayList;Lcom/aigestudio/wheelpicker/WheelPicker;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Ljava/util/ArrayList<",
      "Ljava/lang/String;",
      ">;>;",
      "Lcom/aigestudio/wheelpicker/WheelPicker;",
      ")V"
    }
  .end annotation
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2504CSpeedDialog$1$onBind$1$1;->$flywheelList:Ljava/util/ArrayList;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2504CSpeedDialog$1$onBind$1$1;->$wp2:Lcom/aigestudio/wheelpicker/WheelPicker;
  .line 570
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onItemSelected(Lcom/aigestudio/wheelpicker/WheelPicker;Ljava/lang/Object;I)V
  .registers 4
    const-string p2, "picker"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 572
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2504CSpeedDialog$1$onBind$1$1;->$flywheelList:Ljava/util/ArrayList;
    invoke-virtual { p1, p3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p1
    const-string p2, "get(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/util/ArrayList;
  .line 573
    iget-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$show2504CSpeedDialog$1$onBind$1$1;->$wp2:Lcom/aigestudio/wheelpicker/WheelPicker;
    check-cast p1, Ljava/util/List;
    invoke-virtual { p2, p1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V
    return-void
.end method
