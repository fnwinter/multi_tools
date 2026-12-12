.class public final Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "DeviceManage2501Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->initListener()V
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
    "com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;

.method public static synthetic $r8$lambda$L2eOFABTWfy_rVCnncBqgvZMjjo(Ljava/util/ArrayList;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 5
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1;->onBind$lambda$2$lambda$1(Ljava/util/ArrayList;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$M7LUNUZybyPXbRaMF1Bu4ANoc94(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1;->onBind$lambda$2$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Ljava/util/ArrayList;Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Ljava/lang/String;",
      ">;",
      "Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;",
      "I)V"
    }
  .end annotation
  .registers 4
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1;->$list:Ljava/util/ArrayList;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
  .line 255
    invoke-direct { p0, p3 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 2
  .line 263
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$1(Ljava/util/ArrayList;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 13
  .line 269
    invoke-virtual { p1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getCurrentItemPosition()I
    move-result p4
    invoke-virtual { p0, p4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p4
    const-string v0, "get(...)"
    invoke-static { p4, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    move-object v1, p4
    check-cast v1, Ljava/lang/String;
    const/4 v5, 4
    const/4 v6, 0
    const-string v2, "S"
    const-string v3, ""
    const/4 v4, 0
    invoke-static/range { v1 .. v6 }, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;
    move-result-object p4
    invoke-static { p4 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v5
    const/16 p4, 10
    if-ne v5, p4, :L0
  .line 272
    sget-object p4, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { p4 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getFirmware_version()Ljava/lang/String;
    move-result-object p4
    invoke-static { p4 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p4
    const/4 v0, 7
    if-ge p4, v0, :L0
    sget-object p4, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p4 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p4
    sget-object v0, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2501:Lcom/ltwoo/estep/ble/DeviceType;
    if-ne p4, v0, :L0
  .line 274
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 275
    sget p1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->getColor(I)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 276
    sget p1, Lcom/ltwoo/estep/R$layout;->dialog_tip_2:I
    new-instance p3, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$1;
    invoke-direct { p3, p2, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;I)V
    check-cast p3, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p0, p3 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 289
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    goto :L1
  :L0
  .line 293
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p4
  .line 294
    sget v0, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p2, v0 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->getColor(I)I
    move-result v0
    invoke-virtual { p4, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p4
  .line 295
    sget v6, Lcom/ltwoo/estep/R$layout;->dialog_new_speed:I
    new-instance v7, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$2;
    move-object v0, v7
    move-object v1, p2
    move-object v2, p0
    move-object v3, p1
    move-object v4, p3
    invoke-direct/range { v0 .. v6 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$2;-><init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Ljava/util/ArrayList;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/kongzue/dialogx/dialogs/CustomDialog;II)V
    check-cast v7, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p4, v7 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 340
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
  :L1
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 8
  .line 257
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1;->$list:Ljava/util/ArrayList;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
  .line 258
    sget v2, Lcom/ltwoo/estep/R$id;->wp_menu:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Lcom/aigestudio/wheelpicker/WheelPicker;
  .line 259
    move-object v3, v0
    check-cast v3, Ljava/util/List;
    invoke-virtual { v2, v3 }, Lcom/aigestudio/wheelpicker/WheelPicker;->setData(Ljava/util/List;)V
  .line 261
    sget v3, Lcom/ltwoo/estep/R$id;->iv_cancel:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/ImageView;
  .line 262
    new-instance v4, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$$ExternalSyntheticLambda0;
    invoke-direct { v4, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v3, v4 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 265
    sget v3, Lcom/ltwoo/estep/R$id;->menu_title:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v3
    check-cast v3, Landroid/widget/TextView;
  .line 266
    sget v4, Lcom/ltwoo/estep/R$string;->choice_speed:I
    invoke-virtual { v1, v4 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->getString(I)Ljava/lang/String;
    move-result-object v4
    check-cast v4, Ljava/lang/CharSequence;
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 267
    sget v3, Lcom/ltwoo/estep/R$id;->iv_confirm:I
    invoke-virtual { p2, v3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/ImageView;
  .line 268
    new-instance v3, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$$ExternalSyntheticLambda1;
    invoke-direct { v3, v0, v2, v1, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$$ExternalSyntheticLambda1;-><init>(Ljava/util/ArrayList;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { p2, v3 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 255
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
