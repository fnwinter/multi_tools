.class public final Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2;
.super Lcom/clj/fastble/callback/BleNotifyCallback;
.source "Detail2201Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->initView()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nDetail2201Activity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Detail2201Activity.kt\ncom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2\n+ 2 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n*L\n1#1,548:1\n1179#2,2:549\n*S KotlinDebug\n*F\n+ 1 Detail2201Activity.kt\ncom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2\n*L\n268#1:549,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0012\u0010\u0004\u001a\u00020\u00032\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0016J\u0012\u0010\u0007\u001a\u00020\u00032\u0008\u0010\u0008\u001a\u0004\u0018\u00010\tH\u0017\u00a8\u0006\n"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;

.method public static synthetic $r8$lambda$0SxD2Ls_m1NioBFdvN21AFgWy4E()V
  .registers 0
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2;->onNotifySuccess$lambda$0()V
    return-void
.end method

.method public static synthetic $r8$lambda$IIgnACKnSeV1y7FRQlUWaquiXWI(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2;->onNotifySuccess$lambda$1(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)V
    return-void
.end method

.method public static synthetic $r8$lambda$NzQb_9fFnLvBTJaN0O0dOUO9\u002d_M()V
  .registers 0
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2;->onCharacteristicChanged$lambda$4$lambda$3()V
    return-void
.end method

.method public static synthetic $r8$lambda$wACzkQaLlLNvF1t8N92QGUmW2tY([BLcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2;->onCharacteristicChanged$lambda$4([BLcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2;->this$0:Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;
  .line 177
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleNotifyCallback;-><init>()V
    return-void
.end method

.method private final static onCharacteristicChanged$lambda$4([BLcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)V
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
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    sget-object v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->ERROR:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    const-wide/16 v3, 500
    invoke-static { v1, v2, v3, v4 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->show(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;J)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
    new-instance v2, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2$onCharacteristicChanged$1$1;
    invoke-direct { v2, v0 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2$onCharacteristicChanged$1$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    goto/16 :L32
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
    if-nez v7, :L31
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
    if-nez v7, :L31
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
    if-nez v7, :L31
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
    if-nez v7, :L31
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
    if-nez v7, :L31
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
    if-nez v7, :L31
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
    if-nez v7, :L31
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
    goto/16 :L31
  :L1
  .line 227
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
  .line 228
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1, v10, v9 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v2, v1 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v1
  .line 230
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-result-object v2
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->batteryTxt:Landroid/widget/TextView;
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
  .line 232
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-result-object v3
    iget-object v3, v3, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->batteryTxt:Landroid/widget/TextView;
    const/16 v4, 8
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L3
  :L2
  .line 234
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-result-object v3
    iget-object v3, v3, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->batteryTxt:Landroid/widget/TextView;
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setVisibility(I)V
  :L3
    if-le v1, v2, :L4
  .line 238
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_battery_charging:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L32
  :L4
    const/16 v2, 81
    if-gt v2, v1, :L5
    const/16 v3, 101
    if-ge v1, v3, :L5
  .line 241
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_battery_100:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L32
  :L5
    const/16 v3, 61
    if-gt v3, v1, :L6
    if-ge v1, v2, :L6
  .line 244
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_battery_75:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L32
  :L6
    const/16 v2, 31
    if-gt v2, v1, :L7
    if-ge v1, v3, :L7
  .line 247
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_battery_50:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L32
  :L7
    const/4 v3, 5
  .line 249
    const-string v4, "loadAnimation(...)"
    if-gt v3, v1, :L8
    if-ge v1, v2, :L8
  .line 250
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v2, Lcom/ltwoo/estep/R$drawable;->ic_battery_30:I
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 251
    move-object v1, v0
    check-cast v1, Landroid/content/Context;
    sget v2, Lcom/ltwoo/estep/R$anim;->big_to_small:I
    invoke-static { v1, v2 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object v1
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 252
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
    goto/16 :L32
  :L8
    if-ltz v1, :L32
    const/4 v2, 6
    if-ge v1, v2, :L32
  .line 255
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v2, Lcom/ltwoo/estep/R$drawable;->ic_battery_25:I
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 256
    move-object v1, v0
    check-cast v1, Landroid/content/Context;
    sget v2, Lcom/ltwoo/estep/R$anim;->big_to_small:I
    invoke-static { v1, v2 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object v1
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 257
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
    goto/16 :L32
  :L9
  .line 263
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
    const-string v12, ""
    if-eqz v7, :L13
  .line 264
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1, v10, v9 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v2, v1 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 265
    sget-object v2, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { v2, v1 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->setFirmware_version(Ljava/lang/String;)V
    const/4 v2, 3
  .line 267
    invoke-static { v1, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->addZeroForNum(Ljava/lang/String;I)Ljava/lang/String;
    move-result-object v1
  .line 268
    check-cast v1, Ljava/lang/CharSequence;
    move v2, v4
  :L10
  .line 549
    invoke-interface { v1 }, Ljava/lang/CharSequence;->length()I
    move-result v3
    if-ge v2, v3, :L11
    invoke-interface { v1, v2 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v3
  .line 269
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v7, "."
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v12
    add-int/lit8 v2, v2, 1
    goto :L10
  :L11
  .line 271
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->deviceVersion:Landroid/widget/TextView;
    const/4 v2, 1
    invoke-virtual { v12, v2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    new-instance v6, Ljava/lang/StringBuilder;
    const-string v7, "v"
    invoke-direct { v6, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v6, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 273
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$getNeedBinding$p(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)Z
    move-result v1
    if-eqz v1, :L12
  .line 274
    invoke-virtual/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->addEquipment()V
  :L12
  .line 278
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;-><init>()V
  .line 280
    new-array v3, v5, [Landroidx/fragment/app/Fragment;
    aput-object v1, v3, v4
    invoke-virtual/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->getTab3()Landroidx/fragment/app/Fragment;
    move-result-object v1
    aput-object v1, v3, v2
    invoke-static { v3 }, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v1
  .line 281
    sget-object v3, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;->Companion:Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-result-object v4
    iget-object v4, v4, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->vpCtrl:Lcom/ltwoo/estep/view/ViewPagerForScrollView;
    const-string v5, "vpCtrl"
    invoke-static { v4, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v4, Landroidx/viewpager/widget/ViewPager;
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-result-object v5
    iget-object v5, v5, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    const/4 v7, 4
    const/4 v8, 0
    const/4 v6, 0
    invoke-static/range { v3 .. v8 }, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;->install$default(Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;Landroidx/viewpager/widget/ViewPager;Lcom/angcyo/tablayout/DslTabLayout;Ljava/lang/Boolean;ILjava/lang/Object;)Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;
  .line 282
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-result-object v3
    iget-object v3, v3, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->vpCtrl:Lcom/ltwoo/estep/view/ViewPagerForScrollView;
    invoke-virtual { v3, v2 }, Lcom/ltwoo/estep/view/ViewPagerForScrollView;->setOffscreenPageLimit(I)V
  .line 283
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-result-object v2
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->vpCtrl:Lcom/ltwoo/estep/view/ViewPagerForScrollView;
    invoke-virtual/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;
    move-result-object v0
    new-instance v3, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2$onCharacteristicChanged$1$3;
    invoke-direct { v3, v1, v0 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2$onCharacteristicChanged$1$3;-><init>(Ljava/util/List;Landroidx/fragment/app/FragmentManager;)V
    check-cast v3, Landroidx/viewpager/widget/PagerAdapter;
    invoke-virtual { v2, v3 }, Lcom/ltwoo/estep/view/ViewPagerForScrollView;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V
  .line 292
    sget-object v4, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_0A00()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    const/4 v8, 6
    const/4 v9, 0
    const/4 v7, 0
    invoke-static/range { v4 .. v9 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  .line 293
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 294
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2$$ExternalSyntheticLambda1;
    invoke-direct { v0 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2$$ExternalSyntheticLambda1;-><init>()V
    const-wide/16 v1, 100
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    goto/16 :L32
  :L13
  .line 301
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v13, "27"
    invoke-virtual { v7, v13 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    invoke-static { v2, v7, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    const/16 v13, 22
    if-eqz v7, :L17
  .line 302
    invoke-virtual { v1, v10, v9 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v3, "00"
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    const-string v3, "01"
    if-eqz v2, :L16
  .line 303
    invoke-virtual { v1, v9, v13 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 304
    invoke-static { v1, v3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L14
  .line 306
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;-><init>()V
    check-cast v1, Landroidx/fragment/app/Fragment;
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->setTab3(Landroidx/fragment/app/Fragment;)V
  .line 307
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->tvShifter:Landroid/widget/TextView;
    sget v2, Lcom/ltwoo/estep/R$string;->detail_2501_tab_3:I
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 308
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/ble/BleTool;->setShifterType(Ljava/lang/String;)V
    goto/16 :L32
  :L14
  .line 310
    const-string v2, "02"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L15
  .line 312
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment2;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment2;-><init>()V
    check-cast v1, Landroidx/fragment/app/Fragment;
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->setTab3(Landroidx/fragment/app/Fragment;)V
  .line 313
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->tvShifter:Landroid/widget/TextView;
    sget v3, Lcom/ltwoo/estep/R$string;->detail_2601_tab_2:I
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 314
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/ble/BleTool;->setShifterType(Ljava/lang/String;)V
    goto/16 :L32
  :L15
  .line 318
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;-><init>()V
    check-cast v1, Landroidx/fragment/app/Fragment;
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->setTab3(Landroidx/fragment/app/Fragment;)V
  .line 319
    invoke-static/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2201DeviceDetailBinding;->tvShifter:Landroid/widget/TextView;
    sget v2, Lcom/ltwoo/estep/R$string;->detail_2501_tab_3:I
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 320
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/ble/BleTool;->setShifterType(Ljava/lang/String;)V
    goto/16 :L32
  :L16
  .line 323
    invoke-virtual { v1, v10, v9 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v1, v3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L32
  .line 325
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v1
  .line 326
    invoke-virtual { v1, v4 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCancelable(Z)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v1
  .line 327
    sget v2, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->getColor(I)I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v1
  .line 328
    sget v2, Lcom/ltwoo/estep/R$layout;->dialog_tip_2:I
    new-instance v3, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2$onCharacteristicChanged$1$5;
    invoke-direct { v3, v0, v2 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2$onCharacteristicChanged$1$5;-><init>(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;I)V
    check-cast v3, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v1, v3 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 342
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    goto/16 :L32
  :L17
  .line 348
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v14, "10"
    invoke-virtual { v7, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    invoke-static { v2, v7, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L18
  .line 349
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    new-instance v2, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v2, v8, v1 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L32
  :L18
  .line 353
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v14, "11"
    invoke-virtual { v7, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    invoke-static { v2, v7, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L19
  .line 354
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    new-instance v2, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v2, v8, v1 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L32
  :L19
  .line 358
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v14, "14"
    invoke-virtual { v7, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    invoke-static { v2, v7, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    const/high16 v14, 1
    const/16 v15, 26
    if-eqz v7, :L20
  .line 360
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1, v13, v15 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v2, v3 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v2
  .line 361
    sget-object v3, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1, v10, v13 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v4
    invoke-static { v4, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v3, v4 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v3
    mul-int/2addr v3, v14
    add-int/2addr v2, v3
  .line 362
    invoke-static { v0, v2 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$setBackShiftTimes$p(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;I)V
  .line 363
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    new-instance v2, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v2, v8, v1 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
  .line 365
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
    goto/16 :L32
  :L20
  .line 369
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    const-string v9, "15"
    invoke-virtual { v7, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    check-cast v7, Ljava/lang/CharSequence;
    invoke-static { v2, v7, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L22
  .line 371
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1, v13, v15 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v2, v3 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v2
  .line 372
    sget-object v3, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1, v10, v13 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v4
    invoke-static { v4, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v3, v4 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v3
    mul-int/2addr v3, v14
    add-int/2addr v2, v3
  .line 373
    invoke-static { v0, v2 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$setFrontShiftTimes$p(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;I)V
  .line 374
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object v2
    sget-object v3, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne v2, v3, :L21
  .line 375
    invoke-virtual/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->saveEquipmentData()V
  :L21
  .line 377
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    new-instance v2, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v2, v8, v1 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L32
  :L22
  .line 381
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
    invoke-static { v2, v7, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L25
  .line 382
    const-string v1, "FFFFFF"
    check-cast v1, Ljava/lang/CharSequence;
    invoke-static { v2, v1, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L32
  .line 385
    invoke-virtual/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->getTempPassword()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v2
  :L23
    if-ge v4, v2, :L24
    invoke-virtual { v1, v4 }, Ljava/lang/String;->charAt(I)C
    move-result v3
    const/16 v5, 16
  .line 386
    invoke-static { v5 }, Lkotlin/text/CharsKt;->checkRadix(I)I
    move-result v5
    invoke-static { v3, v5 }, Ljava/lang/Integer;->toString(II)Ljava/lang/String;
    move-result-object v3
    const-string v5, "toString(...)"
    invoke-static { v3, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v12
    add-int/lit8 v4, v4, 1
    goto :L23
  :L24
  .line 388
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->getTempPassword()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/ble/BleTool;->setPassword(Ljava/lang/String;)V
  .line 389
    sget-object v1, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { v1, v12 }, Lcom/ltwoo/estep/ble/InstructChar;->setSEND_PASSWORD(Ljava/lang/String;)V
  .line 390
    move-object v1, v0
    check-cast v1, Landroid/content/Context;
    sget v2, Lcom/ltwoo/estep/R$string;->success:I
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v2, "getString(...)"
    invoke-static { v0, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    goto/16 :L32
  :L25
  .line 395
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
    invoke-static { v2, v7, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L26
  .line 396
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    new-instance v2, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v2, v8, v1 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L32
  :L26
  .line 400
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
    invoke-static { v2, v7, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L27
  .line 401
    const-class v1, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;
    invoke-static { v1 }, Lcom/blankj/utilcode/util/ActivityUtils;->finishActivity(Ljava/lang/Class;)V
  .line 402
    invoke-virtual/range { p1 .. p1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->finish()V
    goto/16 :L32
  :L27
  .line 406
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v7, "1A"
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { v2, v0, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L28
  .line 407
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    new-instance v2, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v2, v8, v1 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto/16 :L32
  :L28
  .line 410
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v7, "1B"
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { v2, v0, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L29
  .line 411
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    new-instance v2, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v2, v8, v1 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto :L32
  :L29
  .line 415
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v7, "20"
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { v2, v0, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L30
  .line 416
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/16 v2, 20
    invoke-virtual { v1, v10, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v11 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
  .line 417
    sget-object v1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { v1, v0 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->setSpeed(I)V
    goto :L32
  :L30
  .line 421
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, "21"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { v2, v0, v4, v5, v6 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L32
  .line 422
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    new-instance v2, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v2, v8, v1 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto :L32
  :L31
  .line 223
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    new-instance v2, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v2, v8, v1 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
  :L32
    return-void
.end method

.method private final static onCharacteristicChanged$lambda$4$lambda$3()V
  .registers 6
  .line 296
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

.method private final static onNotifySuccess$lambda$1(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)V
  .registers 1
  .line 184
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->access$getFirmwareVersion(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)V
    return-void
.end method

.method public onCharacteristicChanged([B)V
  .registers 4
  .line 194
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2;->this$0:Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2$$ExternalSyntheticLambda0;
    invoke-direct { v1, p1, v0 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2$$ExternalSyntheticLambda0;-><init>([BLcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)V
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;->runOnUiThread(Ljava/lang/Runnable;)V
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
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2$$ExternalSyntheticLambda2;
    invoke-direct { v0 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2$$ExternalSyntheticLambda2;-><init>()V
    const-wide/16 v1, 100
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
  .line 183
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2;->this$0:Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2$$ExternalSyntheticLambda3;
    invoke-direct { v1, v0 }, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$initView$2$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;)V
    const-wide/16 v2, 500
    invoke-static { v1, v2, v3 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
.end method
