.class public final Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2;
.super Lcom/clj/fastble/callback/BleNotifyCallback;
.source "Detail2202Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->initView()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nDetail2202Activity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Detail2202Activity.kt\ncom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2\n+ 2 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n*L\n1#1,604:1\n1179#2,2:605\n*S KotlinDebug\n*F\n+ 1 Detail2202Activity.kt\ncom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2\n*L\n276#1:605,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0012\u0010\u0004\u001a\u00020\u00032\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0016J\u0012\u0010\u0007\u001a\u00020\u00032\u0008\u0010\u0008\u001a\u0004\u0018\u00010\tH\u0017\u00a8\u0006\n"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;

.method public static synthetic $r8$lambda$_nVWwY9ZFn\u002dZxWGkirQttPSXzYw()V
  .registers 0
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2;->onNotifySuccess$lambda$0()V
    return-void
.end method

.method public static synthetic $r8$lambda$aGPNx1XTzi7unJipsFVwC1qXYSI([BLcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2;->onCharacteristicChanged$lambda$3([BLcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)V
    return-void
.end method

.method public static synthetic $r8$lambda$b670NiIPv6JFGVPGsNcSS87_sV0(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2;->onNotifySuccess$lambda$1(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2;->this$0:Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;
  .line 177
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleNotifyCallback;-><init>()V
    return-void
.end method

.method private final static onCharacteristicChanged$lambda$3([BLcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)V
  .registers 18
    move-object/from16 v0, p1
  .line 195
    invoke-static/range { p0 .. p0 }, Lcom/ltwoo/estep/ble/ByteTransformUtil;->bytesToHex([B)Ljava/lang/String;
    move-result-object v1
    filled-new-array { v1 }, [Ljava/lang/Object;
    move-result-object v1
    const-string v2, "onSuccessChar"
    invoke-static { v2, v1 }, Lcom/blankj/utilcode/util/LogUtils;->eTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 196
    invoke-static/range { p0 .. p0 }, Lcom/ltwoo/estep/ble/ByteTransformUtil;->bytesToHex([B)Ljava/lang/String;
    move-result-object v1
    const-string v2, "bytesToHex(...)"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { v1, v2 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "toUpperCase(...)"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 197
    move-object v2, v1
    check-cast v2, Ljava/lang/CharSequence;
    const-string v3, "EEEEEE"
    check-cast v3, Ljava/lang/CharSequence;
    const/4 v4, 0
    const/4 v5, 2
    const/4 v6, 0
    invoke-static { v2, v3, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L0
  .line 198
    sget v1, Lcom/ltwoo/estep/R$string;->password_error:I
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    sget-object v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->ERROR:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    const-wide/16 v3, 500
    invoke-static { v1, v2, v3, v4 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->show(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;J)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
    new-instance v2, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2$onCharacteristicChanged$1$1;
    invoke-direct { v2, v0 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2$onCharacteristicChanged$1$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    goto/16 :L33
  :L0
  .line 205
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD_2501()Ljava/lang/String;
    move-result-object v3
  .line 208
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v8, "0009"
    invoke-virtual { v7, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    invoke-static { v2, v7, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    const-string v8, "notify"
    if-nez v7, :L32
  .line 210
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v9, "0109"
    invoke-virtual { v7, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    invoke-static { v2, v7, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-nez v7, :L32
  .line 212
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v9, "0209"
    invoke-virtual { v7, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    invoke-static { v2, v7, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-nez v7, :L32
  .line 214
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v9, "0309"
    invoke-virtual { v7, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    invoke-static { v2, v7, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-nez v7, :L32
  .line 216
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v9, "0409"
    invoke-virtual { v7, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    invoke-static { v2, v7, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-nez v7, :L32
  .line 218
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v9, "0509"
    invoke-virtual { v7, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    invoke-static { v2, v7, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-nez v7, :L32
  .line 220
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v9, "0609"
    invoke-virtual { v7, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    invoke-static { v2, v7, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-nez v7, :L32
  .line 222
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v9, "09"
    invoke-virtual { v7, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    invoke-static { v2, v7, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L1
    goto/16 :L32
  :L1
  .line 235
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v9, "0A01"
    invoke-virtual { v7, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    invoke-static { v2, v7, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    const/16 v9, 20
    const/16 v10, 18
    const-string v11, "substring(...)"
    if-eqz v7, :L9
  .line 236
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1, v10, v9 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v2, v1 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v1
  .line 238
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;
    move-result-object v2
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;->batteryTxt:Landroid/widget/TextView;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v5, "%"
    invoke-virtual { v3, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/16 v2, 100
    if-le v1, v2, :L2
  .line 240
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;
    move-result-object v3
    iget-object v3, v3, Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;->batteryTxt:Landroid/widget/TextView;
    const/16 v4, 8
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L3
  :L2
  .line 242
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;
    move-result-object v3
    iget-object v3, v3, Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;->batteryTxt:Landroid/widget/TextView;
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setVisibility(I)V
  :L3
    if-le v1, v2, :L4
  .line 246
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_battery_charging:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L33
  :L4
    const/16 v2, 81
    if-gt v2, v1, :L5
    const/16 v3, 101
    if-ge v1, v3, :L5
  .line 249
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_battery_100:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L33
  :L5
    const/16 v3, 61
    if-gt v3, v1, :L6
    if-ge v1, v2, :L6
  .line 252
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_battery_75:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L33
  :L6
    const/16 v2, 31
    if-gt v2, v1, :L7
    if-ge v1, v3, :L7
  .line 255
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_battery_50:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L33
  :L7
    const/4 v3, 5
  .line 257
    const-string v4, "loadAnimation(...)"
    if-gt v3, v1, :L8
    if-ge v1, v2, :L8
  .line 258
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v2, Lcom/ltwoo/estep/R$drawable;->ic_battery_30:I
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 259
    move-object v1, v0
    check-cast v1, Landroid/content/Context;
    sget v2, Lcom/ltwoo/estep/R$anim;->big_to_small:I
    invoke-static { v1, v2 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object v1
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 260
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
    goto/16 :L33
  :L8
    if-ltz v1, :L33
    const/4 v2, 6
    if-ge v1, v2, :L33
  .line 263
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v2, Lcom/ltwoo/estep/R$drawable;->ic_battery_25:I
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 264
    move-object v1, v0
    check-cast v1, Landroid/content/Context;
    sget v2, Lcom/ltwoo/estep/R$anim;->big_to_small:I
    invoke-static { v1, v2 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object v1
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 265
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
    goto/16 :L33
  :L9
  .line 271
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v12, "0B01"
    invoke-virtual { v7, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    invoke-static { v2, v7, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    const-string v12, "."
    const-string v13, "v"
    const-string v14, ""
    if-eqz v7, :L12
  .line 272
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1, v10, v9 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v2, v1 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 273
    sget-object v2, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { v2, v1 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->setFirmware_version(Ljava/lang/String;)V
    const/4 v2, 3
  .line 275
    invoke-static { v1, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->addZeroForNum(Ljava/lang/String;I)Ljava/lang/String;
    move-result-object v1
  .line 276
    check-cast v1, Ljava/lang/CharSequence;
    move v2, v4
  :L10
  .line 605
    invoke-interface { v1 }, Ljava/lang/CharSequence;->length()I
    move-result v3
    if-ge v2, v3, :L11
    invoke-interface { v1, v2 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v3
  .line 277
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v14
    add-int/lit8 v2, v2, 1
    goto :L10
  :L11
  .line 279
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;->deviceVersion:Landroid/widget/TextView;
    const/4 v2, 1
    invoke-virtual { v14, v2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7, v13 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 283
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;-><init>()V
  .line 285
    new-array v3, v5, [Landroidx/fragment/app/Fragment;
    aput-object v1, v3, v4
    invoke-virtual/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->getTab3()Landroidx/fragment/app/Fragment;
    move-result-object v1
    aput-object v1, v3, v2
    invoke-static { v3 }, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v1
  .line 286
    sget-object v7, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;->Companion:Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;
    move-result-object v3
    iget-object v3, v3, Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;->vpCtrl:Lcom/ltwoo/estep/view/ViewPagerForScrollView;
    const-string v4, "vpCtrl"
    invoke-static { v3, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    move-object v8, v3
    check-cast v8, Landroidx/viewpager/widget/ViewPager;
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;
    move-result-object v3
    iget-object v9, v3, Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    const/4 v11, 4
    const/4 v12, 0
    const/4 v10, 0
    invoke-static/range { v7 .. v12 }, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;->install$default(Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;Landroidx/viewpager/widget/ViewPager;Lcom/angcyo/tablayout/DslTabLayout;Ljava/lang/Boolean;ILjava/lang/Object;)Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;
  .line 287
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;
    move-result-object v3
    iget-object v3, v3, Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;->vpCtrl:Lcom/ltwoo/estep/view/ViewPagerForScrollView;
    invoke-virtual { v3, v2 }, Lcom/ltwoo/estep/view/ViewPagerForScrollView;->setOffscreenPageLimit(I)V
  .line 288
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;
    move-result-object v2
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;->vpCtrl:Lcom/ltwoo/estep/view/ViewPagerForScrollView;
    invoke-virtual/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;
    move-result-object v3
    new-instance v4, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2$onCharacteristicChanged$1$3;
    invoke-direct { v4, v1, v3 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2$onCharacteristicChanged$1$3;-><init>(Ljava/util/List;Landroidx/fragment/app/FragmentManager;)V
    check-cast v4, Landroidx/viewpager/widget/PagerAdapter;
    invoke-virtual { v2, v4 }, Lcom/ltwoo/estep/view/ViewPagerForScrollView;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V
  .line 297
    check-cast v0, Landroidx/lifecycle/LifecycleOwner;
    invoke-static { v0 }, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;
    move-result-object v0
    move-object v7, v0
    check-cast v7, Lkotlinx/coroutines/CoroutineScope;
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2$onCharacteristicChanged$1$4;
    invoke-direct { v0, v6 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2$onCharacteristicChanged$1$4;-><init>(Lkotlin/coroutines/Continuation;)V
    move-object v10, v0
    check-cast v10, Lkotlin/jvm/functions/Function2;
    const/4 v11, 3
    const/4 v8, 0
    const/4 v9, 0
    invoke-static/range { v7 .. v12 }, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    goto/16 :L33
  :L12
  .line 316
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v15, "10"
    invoke-virtual { v7, v15 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    invoke-static { v2, v7, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L13
  .line 317
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    new-instance v2, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v2, v8, v1 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L33
  :L13
  .line 322
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v15, "11"
    invoke-virtual { v7, v15 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    invoke-static { v2, v7, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L14
  .line 323
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    new-instance v2, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v2, v8, v1 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L33
  :L14
  .line 327
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v15, "14"
    invoke-virtual { v7, v15 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    invoke-static { v2, v7, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    const/high16 v15, 1
    const/16 v9, 26
    const/16 v4, 22
    if-eqz v7, :L15
  .line 329
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1, v4, v9 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v2, v3 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v2
  .line 330
    sget-object v3, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1, v10, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v4
    invoke-static { v4, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v3, v4 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v3
    mul-int/2addr v3, v15
    add-int/2addr v2, v3
  .line 331
    invoke-static { v0, v2 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$setBackShiftTimes$p(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;I)V
  .line 332
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    new-instance v2, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v2, v8, v1 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
  .line 334
    sget-object v9, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_1500()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v10
    const/4 v13, 6
    const/4 v14, 0
    const/4 v11, 0
    const/4 v12, 0
    invoke-static/range { v9 .. v14 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    goto/16 :L33
  :L15
  .line 338
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v15, "15"
    invoke-virtual { v7, v15 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    const/4 v15, 0
    invoke-static { v2, v7, v15, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L17
  .line 340
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1, v4, v9 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v2, v3 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v2
  .line 341
    sget-object v3, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1, v10, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v4
    invoke-static { v4, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v3, v4 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v3
    const/high16 v4, 1
    mul-int/2addr v3, v4
    add-int/2addr v2, v3
  .line 342
    invoke-static { v0, v2 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$setFrontShiftTimes$p(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;I)V
  .line 343
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object v2
    sget-object v3, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne v2, v3, :L16
  .line 344
    invoke-virtual/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->saveEquipmentData()V
  :L16
  .line 346
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    new-instance v2, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v2, v8, v1 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L33
  :L17
  .line 350
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v9, "17"
    invoke-virtual { v7, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    const/4 v9, 0
    invoke-static { v2, v7, v9, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L20
  .line 351
    const-string v1, "FFFFFF"
    check-cast v1, Ljava/lang/CharSequence;
    invoke-static { v2, v1, v9, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L33
  .line 354
    invoke-virtual/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->getTempPassword()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v2
    const/4 v4, 0
  :L18
    if-ge v4, v2, :L19
    invoke-virtual { v1, v4 }, Ljava/lang/String;->charAt(I)C
    move-result v3
    const/16 v5, 16
  .line 355
    invoke-static { v5 }, Lkotlin/text/CharsKt;->checkRadix(I)I
    move-result v5
    invoke-static { v3, v5 }, Ljava/lang/Integer;->toString(II)Ljava/lang/String;
    move-result-object v3
    const-string v5, "toString(...)"
    invoke-static { v3, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v14
    add-int/lit8 v4, v4, 1
    goto :L18
  :L19
  .line 357
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->getTempPassword()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/ble/BleTool;->setPassword(Ljava/lang/String;)V
  .line 358
    sget-object v1, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { v1, v14 }, Lcom/ltwoo/estep/ble/InstructChar;->setSEND_PASSWORD(Ljava/lang/String;)V
  .line 359
    move-object v1, v0
    check-cast v1, Landroid/content/Context;
    sget v2, Lcom/ltwoo/estep/R$string;->success:I
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v2, "getString(...)"
    invoke-static { v0, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    goto/16 :L33
  :L20
  .line 364
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v9, "18"
    invoke-virtual { v7, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    const/4 v9, 0
    invoke-static { v2, v7, v9, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L21
  .line 365
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    new-instance v2, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v2, v8, v1 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L33
  :L21
  .line 369
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v9, "19"
    invoke-virtual { v7, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    const/4 v9, 0
    invoke-static { v2, v7, v9, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L22
  .line 370
    const-class v1, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;
    invoke-static { v1 }, Lcom/blankj/utilcode/util/ActivityUtils;->finishActivity(Ljava/lang/Class;)V
  .line 371
    invoke-virtual/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->finish()V
    goto/16 :L33
  :L22
  .line 375
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v9, "1A"
    invoke-virtual { v7, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    const/4 v9, 0
    invoke-static { v2, v7, v9, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L23
  .line 376
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    new-instance v2, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v2, v8, v1 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L33
  :L23
  .line 379
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v9, "1B"
    invoke-virtual { v7, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    const/4 v9, 0
    invoke-static { v2, v7, v9, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L24
  .line 380
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    new-instance v2, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v2, v8, v1 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L33
  :L24
  .line 384
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v9, "20"
    invoke-virtual { v7, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    const/4 v9, 0
    invoke-static { v2, v7, v9, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L25
  .line 385
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/16 v2, 20
    invoke-virtual { v1, v10, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
  .line 386
    sget-object v1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { v1, v0 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->setSpeed(I)V
    goto/16 :L33
  :L25
  .line 390
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v9, "21"
    invoke-virtual { v7, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    const/4 v9, 0
    invoke-static { v2, v7, v9, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L26
  .line 391
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    new-instance v2, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v2, v8, v1 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L33
  :L26
  .line 394
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v9, "22"
    invoke-virtual { v7, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    const/4 v9, 0
    invoke-static { v2, v7, v9, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L27
  .line 395
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    new-instance v2, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v2, v8, v1 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L33
  :L27
  .line 399
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v9, "23"
    invoke-virtual { v7, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    const/4 v9, 0
    invoke-static { v2, v7, v9, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L28
  .line 400
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    new-instance v2, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v2, v8, v1 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L33
  :L28
  .line 402
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v8, "26"
    invoke-virtual { v7, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    const/4 v8, 0
    invoke-static { v2, v7, v8, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L29
  .line 403
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/16 v3, 20
    invoke-virtual { v1, v10, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v5
    invoke-static { v5, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v2, v5 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    sget-object v5, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1, v3, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v5, v1 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v13 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$setChildVersion$p(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;Ljava/lang/String;)V
  .line 405
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getNeedBinding$p(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)Z
    move-result v1
    if-eqz v1, :L33
  .line 406
    invoke-virtual/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->addEquipment()V
    goto/16 :L33
  :L29
  .line 410
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v7, "27"
    invoke-virtual { v3, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    const/4 v7, 0
    invoke-static { v2, v3, v7, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L33
    const/16 v2, 20
  .line 411
    invoke-virtual { v1, v10, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v5, "00"
    invoke-static { v3, v5 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L33
  .line 412
    invoke-virtual { v1, v2, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 413
    const-string v2, "01"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L30
  .line 415
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;-><init>()V
    check-cast v1, Landroidx/fragment/app/Fragment;
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->setTab3(Landroidx/fragment/app/Fragment;)V
  .line 416
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/ble/BleTool;->setShifterType(Ljava/lang/String;)V
    goto :L33
  :L30
  .line 419
    const-string v2, "02"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L31
  .line 421
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2202/Shifter2202Fragment;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/device/detail_2202/Shifter2202Fragment;-><init>()V
    check-cast v1, Landroidx/fragment/app/Fragment;
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->setTab3(Landroidx/fragment/app/Fragment;)V
  .line 422
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/ble/BleTool;->setShifterType(Ljava/lang/String;)V
    goto :L33
  :L31
  .line 426
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2202/Shifter2202Fragment;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/device/detail_2202/Shifter2202Fragment;-><init>()V
    check-cast v1, Landroidx/fragment/app/Fragment;
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->setTab3(Landroidx/fragment/app/Fragment;)V
  .line 427
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/ble/BleTool;->setShifterType(Ljava/lang/String;)V
    goto :L33
  :L32
  .line 223
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v3
    new-instance v4, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v4, v8, v1 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v3, v4 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
  .line 225
    const-string v1, "0000000000000000000000"
    check-cast v1, Ljava/lang/CharSequence;
    const/4 v3, 0
    invoke-static { v2, v1, v3, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L33
  .line 226
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne v1, v2, :L33
  .line 227
    invoke-virtual/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->getJumpToForceUpgrade()Z
    move-result v1
    if-eqz v1, :L33
  .line 228
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getSoftRollTwoVersion(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)V
  :L33
    return-void
.end method

.method private final static onNotifySuccess$lambda$0()V
  .registers 6
  .line 181
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_270100()Ljava/lang/String;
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

.method private final static onNotifySuccess$lambda$1(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)V
  .registers 1
  .line 184
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getFirmwareVersion(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)V
    return-void
.end method

.method public onCharacteristicChanged([B)V
  .registers 4
  .line 194
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2;->this$0:Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2$$ExternalSyntheticLambda2;
    invoke-direct { v1, p1, v0 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2$$ExternalSyntheticLambda2;-><init>([BLcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)V
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method

.method public onNotifyFailure(Lcom/clj/fastble/exception/BleException;)V
  .registers 2
  .line 189
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
    return-void
.end method

.method public onNotifySuccess()V
  .registers 5
  .line 179
    const-string v0, "notify success"
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const-string v1, "onSuccess"
    invoke-static { v1, v0 }, Lcom/blankj/utilcode/util/LogUtils;->eTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 180
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2$$ExternalSyntheticLambda0;
    invoke-direct { v0 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2$$ExternalSyntheticLambda0;-><init>()V
    const-wide/16 v1, 100
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
  .line 183
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2;->this$0:Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2$$ExternalSyntheticLambda1;
    invoke-direct { v1, v0 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$initView$2$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)V
    const-wide/16 v2, 500
    invoke-static { v1, v2, v3 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
.end method
