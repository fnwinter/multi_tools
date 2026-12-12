.class public final Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "DeviceManage2601Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->initListener()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/kongzue/dialogx/interfaces/OnBindView<",
    "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u001c\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00022\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016\u00a8\u0006\u0008"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1",
    "Lcom/kongzue/dialogx/interfaces/OnBindView;",
    "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
    "onBind",
    "",
    "dialog",
    "v",
    "Landroid/view/View;",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.field final synthetic $list:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;

.method public static synthetic $r8$lambda$ZYag3zG7U0r8KC2a\u002du9F2Z1ggGo(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1;->onBind$lambda$2$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$j\u002dBaz1VQtc3h63aG\u002dONzk_kuQVo(Ljava/util/ArrayList;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 5
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1;->onBind$lambda$2$lambda$1(Ljava/util/ArrayList;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Ljava/util/ArrayList;Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Ljava/lang/String;",
      ">;",
      "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;",
      "I)V"
    }
  .end annotation
  .registers 4
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1;->$list:Ljava/util/ArrayList;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;
  .line 162
    invoke-direct { p0, p3 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
  .line 171
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$1(Ljava/util/ArrayList;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 12
  .line 177
    invoke-virtual { p1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getCurrentItemPosition()I
    move-result p1
    invoke-virtual { p0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p0
    const-string p1, "get(...)"
    invoke-static { p0, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    move-object v0, p0
    check-cast v0, Ljava/lang/String;
    const/4 v4, 4
    const/4 v5, 0
    const-string v1, "S"
    const-string v2, ""
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p0
  .line 178
    invoke-static { p0 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object p0
    const-string p1, "toHexString(...)"
    invoke-static { p0, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p0, p1 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p0
    const-string p1, "toUpperCase(...)"
    invoke-static { p0, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 180
    invoke-static { p2 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->access$getCurrentGear$p(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)I
    move-result p1
    invoke-static { p2 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->access$getBikeGear$p(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)I
    move-result p4
    if-eq p1, p4, :L0
  .line 181
    move-object p0, p2
    check-cast p0, Landroid/content/Context;
    sget p1, Lcom/ltwoo/estep/R$string;->set_speed_hint:I
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getString(I)Ljava/lang/String;
    move-result-object p1
    const-string p2, "getString(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 185
    invoke-static { p2 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->access$getDbcId$p(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)Ljava/lang/String;
    move-result-object p1
  .line 186
    const-string p4, "1"
    invoke-static { p1, p4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p4
    const-string v0, "02"
    if-eqz p4, :L1
    goto :L2
  :L1
  .line 187
    const-string p4, "2"
    invoke-static { p1, p4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L2
    const-string v0, "01"
  :L2
  .line 190
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
  .line 191
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD()Ljava/lang/String;
    move-result-object p1
    new-instance p4, Ljava/lang/StringBuilder;
    invoke-direct { p4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p4, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p4, "5354060"
    invoke-virtual { p1, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "000000000C40"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
  .line 192
    new-instance p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1$onBind$1$2$1;
    invoke-direct { p0, p2, p3 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1$onBind$1$2$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    move-object v3, p0
    check-cast v3, Lcom/clj/fastble/callback/BleWriteCallback;
    const/4 v5, 4
    const/4 v6, 0
    const/4 v4, 0
  .line 190
    invoke-static/range { v1 .. v6 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 8
  .line 164
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1;->$list:Ljava/util/ArrayList;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;
  .line 166
    sget v2, Lcom/ltwoo/estep/R$id;->wp_menu:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Lcom/aigestudio/wheelpicker/WheelPicker;
  .line 167
    move-object v3, v0
    check-cast v3, Ljava/util/List;
    invoke-virtual { v2, v3 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V
  .line 169
    sget v3, Lcom/ltwoo/estep/R$id;->iv_cancel:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/ImageView;
  .line 170
    new-instance v4, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1$$ExternalSyntheticLambda0;
    invoke-direct { v4, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 173
    sget v3, Lcom/ltwoo/estep/R$id;->menu_title:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/TextView;
  .line 174
    sget v4, Lcom/ltwoo/estep/R$string;->choice_speed:I
    invoke-virtual { v1, v4 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getString(I)Ljava/lang/String;
    move-result-object v4
    check-cast v4, Ljava/lang/CharSequence;
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 175
    sget v3, Lcom/ltwoo/estep/R$id;->iv_confirm:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/ImageView;
  .line 176
    new-instance v3, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1$$ExternalSyntheticLambda1;
    invoke-direct { v3, v0, v2, v1, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1$$ExternalSyntheticLambda1;-><init>(Ljava/util/ArrayList;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { p2, v3 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 162
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
