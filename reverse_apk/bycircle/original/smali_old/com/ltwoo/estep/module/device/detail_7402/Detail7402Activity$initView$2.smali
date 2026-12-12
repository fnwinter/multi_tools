.class public final Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initView$2;
.super Lcom/clj/fastble/callback/BleNotifyCallback;
.source "Detail7402Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->initView()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nDetail7402Activity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Detail7402Activity.kt\ncom/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initView$2\n+ 2 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n*L\n1#1,489:1\n1179#2,2:490\n*S KotlinDebug\n*F\n+ 1 Detail7402Activity.kt\ncom/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initView$2\n*L\n263#1:490,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0012\u0010\u0004\u001a\u00020\u00032\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0016J\u0012\u0010\u0007\u001a\u00020\u00032\u0008\u0010\u0008\u001a\u0004\u0018\u00010\tH\u0017\u00a8\u0006\n"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initView$2",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;

.method public static synthetic $r8$lambda$Lu6VvQ\u002dYjVAPnI4o1Ww1ajPeS50([BLcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initView$2;->onCharacteristicChanged$lambda$3([BLcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)V
    return-void
.end method

.method public static synthetic $r8$lambda$RD3whAuC5FRq_oPAPgf9Eog2L\u002d8()V
  .registers 0
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initView$2;->onCharacteristicChanged$lambda$3$lambda$1()V
    return-void
.end method

.method public static synthetic $r8$lambda$omvQdYkLE60VRDg6zTd5CQrLubU()V
  .registers 0
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initView$2;->onCharacteristicChanged$lambda$3$lambda$2()V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initView$2;->this$0:Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;
  .line 172
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleNotifyCallback;-><init>()V
    return-void
.end method

.method private final static onCharacteristicChanged$lambda$3([BLcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)V
  .registers 15
  .line 185
    invoke-static { p0 }, Lcom/ltwoo/estep/ble/ByteTransformUtil;->bytesToHex([B)Ljava/lang/String;
    move-result-object v0
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const-string v1, "onSuccessChar"
    invoke-static { v1, v0 }, Lcom/blankj/utilcode/util/LogUtils;->eTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 186
    invoke-static { p0 }, Lcom/ltwoo/estep/ble/ByteTransformUtil;->bytesToHex([B)Ljava/lang/String;
    move-result-object p0
    const-string v0, "bytesToHex(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p0, v0 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p0
    const-string v0, "toUpperCase(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 187
    move-object v0, p0
    check-cast v0, Ljava/lang/CharSequence;
    const-string v1, "EEEEEE"
    check-cast v1, Ljava/lang/CharSequence;
    const/4 v2, 0
    const/4 v3, 2
    const/4 v4, 0
    invoke-static { v0, v1, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  .line 188
    sget p0, Lcom/ltwoo/estep/R$string;->password_error:I
    invoke-virtual { p1, p0 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->getString(I)Ljava/lang/String;
    move-result-object p0
    check-cast p0, Ljava/lang/CharSequence;
    sget-object v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->ERROR:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    const-wide/16 v1, 500
    invoke-static { p0, v0, v1, v2 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->show(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;J)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initView$2$onCharacteristicChanged$1$1;
    invoke-direct { v0, p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initView$2$onCharacteristicChanged$1$1;-><init>(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)V
    check-cast v0, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    goto/16 :L22
  :L0
  .line 195
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD_2501()Ljava/lang/String;
    move-result-object v1
  .line 198
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, "0009"
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { v0, v5, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    const/16 v6, 20
    const/16 v7, 18
    const-string v8, "substring(...)"
    if-nez v5, :L21
  .line 200
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v9, "0109"
    invoke-virtual { v5, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { v0, v5, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    if-nez v5, :L21
  .line 202
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v9, "0209"
    invoke-virtual { v5, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { v0, v5, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    if-nez v5, :L21
  .line 204
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v9, "0309"
    invoke-virtual { v5, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { v0, v5, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    if-nez v5, :L21
  .line 206
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v9, "0409"
    invoke-virtual { v5, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { v0, v5, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    if-nez v5, :L21
  .line 208
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v9, "0509"
    invoke-virtual { v5, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { v0, v5, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    if-nez v5, :L21
  .line 210
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v9, "0609"
    invoke-virtual { v5, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { v0, v5, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    if-nez v5, :L21
  .line 212
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v9, "09"
    invoke-virtual { v5, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { v0, v5, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L1
    goto/16 :L21
  :L1
  .line 222
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v9, "0A01"
    invoke-virtual { v5, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { v0, v5, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    const/4 v9, 5
    if-eqz v5, :L9
  .line 223
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p0, v7, v6 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v8 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p0
  .line 225
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->batteryTxt:Landroid/widget/TextView;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, "%"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/16 v0, 100
    if-le p0, v0, :L2
  .line 227
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->batteryTxt:Landroid/widget/TextView;
    const/16 v2, 8
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L3
  :L2
  .line 229
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->batteryTxt:Landroid/widget/TextView;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setVisibility(I)V
  :L3
    if-le p0, v0, :L4
  .line 233
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_battery_charging:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L22
  :L4
    const/16 v0, 81
    if-gt v0, p0, :L5
    const/16 v1, 101
    if-ge p0, v1, :L5
  .line 236
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_battery_100:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L22
  :L5
    const/16 v1, 61
    if-gt v1, p0, :L6
    if-ge p0, v0, :L6
  .line 239
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_battery_75:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L22
  :L6
    const/16 v0, 31
    if-gt v0, p0, :L7
    if-ge p0, v1, :L7
  .line 242
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_battery_50:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L22
  :L7
  .line 244
    const-string v1, "loadAnimation(...)"
    if-gt v9, p0, :L8
    if-ge p0, v0, :L8
  .line 245
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_battery_30:I
    invoke-virtual { p0, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 246
    move-object p0, p1
    check-cast p0, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$anim;->big_to_small:I
    invoke-static { p0, v0 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p0
    invoke-static { p0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 247
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    invoke-virtual { p1, p0 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
    goto/16 :L22
  :L8
    if-ltz p0, :L22
    const/4 v0, 6
    if-ge p0, v0, :L22
  .line 250
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_battery_25:I
    invoke-virtual { p0, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 251
    move-object p0, p1
    check-cast p0, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$anim;->big_to_small:I
    invoke-static { p0, v0 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p0
    invoke-static { p0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 252
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    invoke-virtual { p1, p0 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
    goto/16 :L22
  :L9
  .line 258
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v10, "0B01"
    invoke-virtual { v5, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { v0, v5, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    const-string v10, ""
    if-eqz v5, :L13
  .line 259
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p0, v7, v6 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v8 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
  .line 260
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { v0, p0 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->setFirmware_version(Ljava/lang/String;)V
    const/4 v0, 3
  .line 262
    invoke-static { p0, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->addZeroForNum(Ljava/lang/String;I)Ljava/lang/String;
    move-result-object p0
  .line 263
    check-cast p0, Ljava/lang/CharSequence;
  :L10
  .line 490
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    if-ge v2, v0, :L11
    invoke-interface { p0, v2 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v0
  .line 264
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, "."
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v10
    add-int/lit8 v2, v2, 1
    goto :L10
  :L11
  .line 266
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->deviceVersion:Landroid/widget/TextView;
    const/4 v0, 1
    invoke-virtual { v10, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v8 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "v"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p0, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 268
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$getNeedBinding$p(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)Z
    move-result p0
    if-eqz p0, :L12
  .line 269
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->addEquipment()V
  :L12
  .line 271
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p0
    sget-object p1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_0900()Ljava/lang/String;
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
  .line 272
    new-instance p0, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initView$2$$ExternalSyntheticLambda1;
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initView$2$$ExternalSyntheticLambda1;-><init>()V
    const-wide/16 v0, 100
    invoke-static { p0, v0, v1 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
  .line 275
    new-instance p0, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initView$2$$ExternalSyntheticLambda2;
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initView$2$$ExternalSyntheticLambda2;-><init>()V
    const-wide/16 v0, 200
    invoke-static { p0, v0, v1 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
  .line 279
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
    goto/16 :L22
  :L13
  .line 283
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v11, "10"
    invoke-virtual { v5, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { v0, v5, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    const-string v11, "notify"
    if-eqz v5, :L14
  .line 284
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v11, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L22
  :L14
  .line 288
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v12, "14"
    invoke-virtual { v5, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { v0, v5, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L15
  .line 290
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/16 v1, 26
    const/16 v2, 22
    invoke-virtual { p0, v2, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v8 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
  .line 291
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p0, v7, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v8 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v1
    const/high16 v2, 1
    mul-int/2addr v1, v2
    add-int/2addr v0, v1
  .line 292
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$setBackShiftTimes$p(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;I)V
  .line 293
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    new-instance v1, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v1, v11, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
  .line 294
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p0
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne p0, v0, :L22
  .line 295
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->saveEquipmentData()V
    goto/16 :L22
  :L15
  .line 300
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v12, "17"
    invoke-virtual { v5, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { v0, v5, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L18
  .line 301
    const-string p0, "FFFFFF"
    check-cast p0, Ljava/lang/CharSequence;
    invoke-static { v0, p0, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L22
  .line 304
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->getTempPassword()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
  :L16
    if-ge v2, v0, :L17
    invoke-virtual { p0, v2 }, Ljava/lang/String;->charAt(I)C
    move-result v1
    const/16 v3, 16
  .line 305
    invoke-static { v3 }, Lkotlin/text/CharsKt;->checkRadix(I)I
    move-result v3
    invoke-static { v1, v3 }, Ljava/lang/Integer;->toString(II)Ljava/lang/String;
    move-result-object v1
    const-string v3, "toString(...)"
    invoke-static { v1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v10
    add-int/lit8 v2, v2, 1
    goto :L16
  :L17
  .line 307
    sget-object p0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->getTempPassword()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/ble/BleTool;->setPassword(Ljava/lang/String;)V
  .line 308
    sget-object p0, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { p0, v10 }, Lcom/ltwoo/estep/ble/InstructChar;->setSEND_PASSWORD(Ljava/lang/String;)V
  .line 309
    move-object p0, p1
    check-cast p0, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->success:I
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->getString(I)Ljava/lang/String;
    move-result-object p1
    const-string v0, "getString(...)"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    goto/16 :L22
  :L18
  .line 314
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v10, "18"
    invoke-virtual { v5, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { v0, v5, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L19
  .line 315
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v11, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L22
  :L19
  .line 319
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v10, "19"
    invoke-virtual { v5, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { v0, v5, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L20
  .line 320
    const-class p0, Lcom/ltwoo/estep/module/device/detail_7402/DeviceManage7402Activity;
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ActivityUtils;->finishActivity(Ljava/lang/Class;)V
  .line 321
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->finish()V
    goto/16 :L22
  :L20
  .line 326
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v5, "20"
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-static { v0, v1, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L22
  .line 327
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p0, v7, v6 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v8 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p0
  .line 328
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { v0, p0 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->setSpeed(I)V
    if-le p0, v9, :L22
  .line 330
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->gvBack:Lcom/ltwoo/estep/view/GearView;
    const/high16 v0, 16576
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/view/GearView;->setMinimumHeight(F)V
  .line 331
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->gvBack:Lcom/ltwoo/estep/view/GearView;
    const/high16 v0, 16528
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/view/GearView;->setHorizontalSpace(F)V
  .line 332
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->gvBack:Lcom/ltwoo/estep/view/GearView;
    const/high16 v0, 16672
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/view/GearView;->setVerticalSpace(F)V
  .line 333
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->gvBack:Lcom/ltwoo/estep/view/GearView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/GearView;->createGearView()V
    goto :L22
  :L21
  .line 213
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p0, v7, v6 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v8 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p0
    invoke-virtual { v0, p0 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->setCurrentBackGear(I)V
  .line 214
    sget-object p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getCurrentBackGear()I
    move-result p0
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$setCurrentGear$p(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;I)V
  .line 215
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->tvBackGear:Landroid/widget/TextView;
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getCurrentBackGear()I
    move-result v0
    invoke-static { v0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p0, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 217
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->gvBack:Lcom/ltwoo/estep/view/GearView;
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getSpeed()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/view/GearView;->setMaxNum(I)V
  .line 218
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act7402DeviceDetailBinding;->gvBack:Lcom/ltwoo/estep/view/GearView;
    sget-object p1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getCurrentBackGear()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/view/GearView;->setSelectGear(I)V
  :L22
    return-void
.end method

.method private final static onCharacteristicChanged$lambda$3$lambda$1()V
  .registers 6
  .line 273
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_0A00()Ljava/lang/String;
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

.method private final static onCharacteristicChanged$lambda$3$lambda$2()V
  .registers 6
  .line 277
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_1400()Ljava/lang/String;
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
  .line 184
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initView$2;->this$0:Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initView$2$$ExternalSyntheticLambda0;
    invoke-direct { v1, p1, v0 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initView$2$$ExternalSyntheticLambda0;-><init>([BLcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)V
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method

.method public onNotifyFailure(Lcom/clj/fastble/exception/BleException;)V
  .registers 2
  .line 179
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
    return-void
.end method

.method public onNotifySuccess()V
  .registers 3
  .line 174
    const-string v0, "notify success"
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const-string v1, "onSuccess"
    invoke-static { v1, v0 }, Lcom/blankj/utilcode/util/LogUtils;->eTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 175
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity$initView$2;->this$0:Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;->access$getFirmwareVersion(Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;)V
    return-void
.end method
