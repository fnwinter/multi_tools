.class public final Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity$initView$1;
.super Lcom/clj/fastble/callback/BleNotifyCallback;
.source "Detail2601Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;->initView()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0012\u0010\u0004\u001a\u00020\u00032\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0016J\u0012\u0010\u0007\u001a\u00020\u00032\u0008\u0010\u0008\u001a\u0004\u0018\u00010\tH\u0017\u00a8\u0006\n"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2601/Detail2601Activity$initView$1",
    "Lcom/clj/fastble/callback/BleNotifyCallback;",
    "onNotifySuccess",
    "",
    "onNotifyFailure",
    "exception",
    "Lcom/clj/fastble/exception/BleException;",
    "onCharacteristicChanged",
    "data",
    "",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;

.method public static synthetic $r8$lambda$F97I1Wqw7AlGP4gVgk6Q3\u002d6VWWg([BLcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity$initView$1;->onCharacteristicChanged$lambda$3([BLcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;)V
    return-void
.end method

.method public static synthetic $r8$lambda$M1fYR_\u002d9J3dtSiOqrDvV3\u002dJrRD4()V
  .registers 0
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity$initView$1;->onNotifySuccess$lambda$0()V
    return-void
.end method

.method public static synthetic $r8$lambda$YSGtZoFDH806lcu2QEcNPb04M8s()V
  .registers 0
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity$initView$1;->onCharacteristicChanged$lambda$3$lambda$2()V
    return-void
.end method

.method public static synthetic $r8$lambda$wuPZXPn5SXQZ1TWEo47\u002d3QBH5Sk()V
  .registers 0
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity$initView$1;->onNotifySuccess$lambda$1()V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity$initView$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;
  .line 159
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleNotifyCallback;-><init>()V
    return-void
.end method

.method private final static onCharacteristicChanged$lambda$3([BLcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;)V
  .registers 10
  .line 182
    invoke-static { p0 }, Lcom/ltwoo/estep/ble/ByteTransformUtil;->bytesToHex([B)Ljava/lang/String;
    move-result-object v0
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const-string v1, "onSuccessChar"
    invoke-static { v1, v0 }, Lcom/blankj/utilcode/util/LogUtils;->eTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 183
    invoke-static { p0 }, Lcom/ltwoo/estep/ble/ByteTransformUtil;->bytesToHex([B)Ljava/lang/String;
    move-result-object p0
    const-string v0, "bytesToHex(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p0, v0 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p0
    const-string v0, "toUpperCase(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 186
    sget-object v0, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_FLAG()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "464646464646424407"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0
    const/4 v2, 2
    const/4 v3, 0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    const-string v4, "substring(...)"
    const/16 v5, 16
    if-eqz v0, :L0
  .line 187
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result p1
    add-int/lit8 p1, p1, -18
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    sub-int/2addr v0, v5
    invoke-virtual { p0, p1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 188
    const-string p1, "00"
    invoke-static { p0, p1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L25
  .line 190
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD()Ljava/lang/String;
    move-result-object p0
    sget-object p1, Lcom/ltwoo/estep/ble/Command_2601;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2601;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/Command_2601;->getC_47560040BF()Ljava/lang/String;
    move-result-object p1
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    goto/16 :L25
  :L0
  .line 195
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, "554201"
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    const-string v6, "notify"
    if-eqz v0, :L1
  .line 196
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v6, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L25
  :L1
  .line 199
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v7, "474202"
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L7
  .line 200
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    const/4 v1, 6
    sub-int/2addr v0, v1
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v2
    add-int/lit8 v2, v2, -4
    invoke-virtual { p0, v0, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, v5 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result p0
  .line 201
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;)Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->batteryTxt:Landroid/widget/TextView;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "%"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/16 v0, 80
    if-le p0, v0, :L2
  .line 204
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;)Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_battery_100:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L6
  :L2
    const/16 v0, 61
    if-gt v0, p0, :L3
    const/16 v2, 81
    if-ge p0, v2, :L3
  .line 207
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;)Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_battery_75:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto :L6
  :L3
    const/16 v2, 31
    if-gt v2, p0, :L4
    if-ge p0, v0, :L4
  .line 210
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;)Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_battery_50:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto :L6
  :L4
    const/4 v0, 5
  .line 212
    const-string v3, "loadAnimation(...)"
    if-gt v0, p0, :L5
    if-ge p0, v2, :L5
  .line 213
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;)Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_battery_30:I
    invoke-virtual { p0, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 214
    move-object p0, p1
    check-cast p0, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$anim;->big_to_small:I
    invoke-static { p0, v0 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p0
    invoke-static { p0, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 215
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;)Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    invoke-virtual { p1, p0 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
    goto :L6
  :L5
    if-ltz p0, :L6
    if-ge p0, v1, :L6
  .line 218
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;)Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_battery_25:I
    invoke-virtual { p0, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 219
    move-object p0, p1
    check-cast p0, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$anim;->big_to_small:I
    invoke-static { p0, v0 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p0
    invoke-static { p0, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 220
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;)Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    invoke-virtual { p1, p0 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
  :L6
  .line 225
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD()Ljava/lang/String;
    move-result-object p0
    sget-object p1, Lcom/ltwoo/estep/ble/Command_2601;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2601;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/Command_2601;->getC_474F0040BF()Ljava/lang/String;
    move-result-object p1
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  .line 228
    new-instance p0, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity$initView$1$$ExternalSyntheticLambda1;
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity$initView$1$$ExternalSyntheticLambda1;-><init>()V
    const-wide/16 v0, 200
    invoke-static { p0, v0, v1 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    goto/16 :L25
  :L7
  .line 234
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v7, "475406"
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L9
  .line 235
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    sub-int/2addr v0, v5
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v1
    add-int/lit8 v1, v1, -14
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 236
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;->access$getBikeGear$p(Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;)I
    move-result v1
    if-nez v1, :L8
  .line 237
    invoke-static { v0, v5 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result v0
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;->access$setBikeGear$p(Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;I)V
  :L8
  .line 239
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v6, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L25
  :L9
  .line 243
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v7, "474C07"
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L10
  .line 244
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v6, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L25
  :L10
  .line 248
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v7, "4B4507"
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L11
  .line 249
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    sub-int/2addr v0, v5
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v1
    add-int/lit8 v1, v1, -14
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 250
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;->access$getBikeGear$p(Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;)I
    move-result v1
    invoke-static { v0, v5 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result v0
    sub-int/2addr v1, v0
    invoke-static { p1, v1 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;->access$setCurrentGear$p(Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;I)V
  .line 251
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v6, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L25
  :L11
  .line 255
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v7, "4B5507"
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-nez v0, :L24
  .line 257
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v7, "4B4407"
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L12
    goto/16 :L24
  :L12
  .line 264
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v7, "475606"
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L13
  .line 265
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    add-int/lit8 v0, v0, -12
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v1
    add-int/lit8 v1, v1, -10
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 266
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v1
    add-int/lit8 v1, v1, -14
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v2
    add-int/lit8 v2, v2, -12
    invoke-virtual { p0, v1, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 267
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v2
    sub-int/2addr v2, v5
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v3
    add-int/lit8 v3, v3, -14
    invoke-virtual { p0, v2, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 269
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;)Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->deviceVersion:Landroid/widget/TextView;
  .line 270
    invoke-static { v2 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v2
    invoke-static { v1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v1
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "v"
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "."
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
  .line 269
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 272
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v6, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L25
  :L13
  .line 276
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object p1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "474B01"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p1, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L14
  .line 277
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v6, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L25
  :L14
  .line 281
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object p1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "534B04"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p1, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L15
  .line 282
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v6, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L25
  :L15
  .line 286
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object p1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "535406"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p1, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result p1
    if-nez p1, :L25
  .line 291
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object p1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "474707"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p1, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L16
  .line 292
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v6, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L25
  :L16
  .line 296
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object p1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "4B4307"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p1, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result p1
    if-nez p1, :L25
  .line 301
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object p1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "434607"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p1, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result p1
    if-nez p1, :L23
  .line 303
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object p1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "434207"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p1, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L17
    goto/16 :L23
  :L17
  .line 308
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object p1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "4B5104"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p1, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L18
  .line 309
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v6, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L25
  :L18
  .line 313
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object p1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "4B5304"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p1, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L19
  .line 314
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v6, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L25
  :L19
  .line 318
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object p1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "524404"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p1, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L20
  .line 319
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v6, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L25
  :L20
  .line 323
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object p1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "4751"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p1, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L21
  .line 324
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v6, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L25
  :L21
  .line 327
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object p1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "4354"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p1, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L22
  .line 328
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v6, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto :L25
  :L22
  .line 332
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object p1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "474F"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p1, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L25
  .line 333
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v6, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto :L25
  :L23
  .line 304
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v6, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto :L25
  :L24
  .line 258
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;->access$getBikeGear$p(Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;)I
    move-result v1
  .line 259
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v2
    sub-int/2addr v2, v5
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v3
    add-int/lit8 v3, v3, -14
    invoke-virtual { p0, v2, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 258
    invoke-static { v2, v5 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result v2
    invoke-virtual { v0, v1, v2 }, Lcom/ltwoo/estep/ble/BleTool;->changeHardwareGear2ShowGear(II)I
    move-result v0
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;->access$setCurrentGear$p(Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;I)V
  .line 260
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v6, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
  :L25
    return-void
.end method

.method private final static onCharacteristicChanged$lambda$3$lambda$2()V
  .registers 6
  .line 229
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2601;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2601;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2601;->getC_4B430040BF()Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method private final static onNotifySuccess$lambda$0()V
  .registers 6
  .line 164
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
  .line 165
    sget-object v1, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_FLAG()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2601;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2601;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2601;->getC_4244()Ljava/lang/String;
    move-result-object v2
    sget-object v3, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { v3 }, Lcom/ltwoo/estep/ble/InstructChar;->getCHAR_DEVICE_ID()Ljava/lang/String;
    move-result-object v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v4, "464646464646"
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "6D76"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
  .line 164
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method private final static onNotifySuccess$lambda$1()V
  .registers 6
  .line 171
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2601;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2601;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2601;->getC_47560040BF()Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method public onCharacteristicChanged([B)V
  .registers 4
  .line 181
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity$initView$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity$initView$1$$ExternalSyntheticLambda0;
    invoke-direct { v1, p1, v0 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity$initView$1$$ExternalSyntheticLambda0;-><init>([BLcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;)V
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method

.method public onNotifyFailure(Lcom/clj/fastble/exception/BleException;)V
  .registers 2
    return-void
.end method

.method public onNotifySuccess()V
  .registers 4
  .line 161
    const-string v0, "notify success"
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const-string v1, "onSuccess"
    invoke-static { v1, v0 }, Lcom/blankj/utilcode/util/LogUtils;->eTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 162
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity$initView$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;->access$getNeedBinding$p(Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;)Z
    move-result v0
    const-wide/16 v1, 100
    if-eqz v0, :L0
  .line 163
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity$initView$1$$ExternalSyntheticLambda2;
    invoke-direct { v0 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity$initView$1$$ExternalSyntheticLambda2;-><init>()V
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    goto :L1
  :L0
  .line 170
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity$initView$1$$ExternalSyntheticLambda3;
    invoke-direct { v0 }, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity$initView$1$$ExternalSyntheticLambda3;-><init>()V
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
  :L1
    return-void
.end method
