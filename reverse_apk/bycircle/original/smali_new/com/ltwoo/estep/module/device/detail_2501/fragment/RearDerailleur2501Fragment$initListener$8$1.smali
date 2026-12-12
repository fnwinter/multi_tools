.class public final Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$8$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "RearDerailleur2501Fragment.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->initListener()V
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
    "com/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$8$1",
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
    3,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;

.method public static synthetic $r8$lambda$_6MAf82Byy7r7R\u002d\u002dIfYDIDVOX14(Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$8$1;->onBind$lambda$0$0(Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$ioRY3YM9Ffsp68fL1LiEDbX38XA(Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$8$1;->onBind$lambda$0$1(Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;I)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$8$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;
  .line 270
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$0$0(Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 11
  .line 328
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p2
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;->linearLayout3:Landroid/widget/LinearLayout;
    const/4 v0, 4
    invoke-virtual { p2, v0 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 330
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p2
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;->gearUp:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->up_gear_grey:I
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 331
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p2
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;->gearUp:Landroid/widget/ImageView;
    const/4 v0, 0
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setEnabled(Z)V
  .line 332
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p2
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;->gearDown:Landroid/widget/ImageView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->down_gear_grey:I
    invoke-virtual { p2, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 333
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p2
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;->gearDown:Landroid/widget/ImageView;
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setEnabled(Z)V
  .line 334
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p2
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;->gvBack:Lcom/ltwoo/estep/view/GearView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->gear_view_select_grey_bg:I
    invoke-virtual { p2, v1 }, Lcom/ltwoo/estep/view/GearView;->setSelectImg(I)V
  .line 336
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p2
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_210101()Ljava/lang/String;
    move-result-object v1
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    const/4 v6, 6
    const/4 v7, 0
    const/4 v4, 0
    const/4 v5, 0
    invoke-static/range { v2 .. v7 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  .line 338
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;->calibrationOk:Landroid/widget/TextView;
    invoke-virtual { p0, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 340
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$0$1(Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 5
  .line 344
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p2
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;->dslFineTuning:Lcom/angcyo/tablayout/DslTabLayout;
    const/4 v0, 0
    const/4 v1, 1
    invoke-virtual { p2, v0, v1, v1 }, Lcom/angcyo/tablayout/DslTabLayout;->setCurrentItem(IZZ)V
  .line 345
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;->calibrationOk:Landroid/widget/TextView;
    const/16 p2, 8
    invoke-virtual { p0, p2 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 346
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 7
  .line 272
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$8$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;
  .line 273
    sget v1, Lcom/ltwoo/estep/R$id;->dialog_tip:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
  .line 274
    sget v2, Lcom/ltwoo/estep/R$id;->dialog_img:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/ImageView;
  .line 275
    sget-object v3, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { v3 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getSpeed()I
    move-result v3
    packed-switch v3, :L9
    goto/16 :L8
  :L0
  .line 277
    sget v3, Lcom/ltwoo/estep/R$string;->ninth_calibration_hint:I
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getString(I)Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 278
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 279
    sget v3, Lcom/ltwoo/estep/R$drawable;->gear_calibration_8:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 280
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    goto/16 :L8
  :L1
  .line 283
    sget v3, Lcom/ltwoo/estep/R$string;->eighth_calibration_hint:I
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getString(I)Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 284
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 285
    sget v3, Lcom/ltwoo/estep/R$drawable;->gear_calibration_7:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 286
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    goto/16 :L8
  :L2
  .line 289
    sget v3, Lcom/ltwoo/estep/R$string;->seventh_calibration_hint:I
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getString(I)Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 290
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 291
    sget v3, Lcom/ltwoo/estep/R$drawable;->gear_calibration_1:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 292
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    goto/16 :L8
  :L3
  .line 295
    sget v3, Lcom/ltwoo/estep/R$string;->sixth_calibration_hint:I
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getString(I)Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 296
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 297
    sget v3, Lcom/ltwoo/estep/R$drawable;->gear_calibration_2:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 298
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    goto/16 :L8
  :L4
  .line 301
    sget v3, Lcom/ltwoo/estep/R$string;->fifth_calibration_hint:I
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getString(I)Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 302
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 303
    sget v3, Lcom/ltwoo/estep/R$drawable;->gear_calibration_3:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 304
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    goto :L8
  :L5
  .line 307
    sget v3, Lcom/ltwoo/estep/R$string;->fourth_calibration_hint:I
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getString(I)Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 308
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 309
    sget v3, Lcom/ltwoo/estep/R$drawable;->gear_calibration_4:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 310
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    goto :L8
  :L6
  .line 313
    sget v3, Lcom/ltwoo/estep/R$string;->third_calibration_hint:I
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getString(I)Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 314
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 315
    sget v3, Lcom/ltwoo/estep/R$drawable;->gear_calibration_5:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 316
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    goto :L8
  :L7
  .line 319
    sget v3, Lcom/ltwoo/estep/R$string;->second_calibration_hint:I
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getString(I)Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 320
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 321
    sget v3, Lcom/ltwoo/estep/R$drawable;->gear_calibration_6:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 322
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  :L8
  .line 326
    sget v1, Lcom/ltwoo/estep/R$id;->tv_ok:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
  .line 327
    new-instance v2, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$8$1$$ExternalSyntheticLambda0;
    invoke-direct { v2, v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$8$1$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 342
    sget v1, Lcom/ltwoo/estep/R$id;->tv_cancel:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
  .line 343
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$8$1$$ExternalSyntheticLambda1;
    invoke-direct { v1, v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$8$1$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { p2, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
  :L9
  .packed-switch 7
    :L7
    :L6
    :L5
    :L4
    :L3
    :L2
    :L1
    :L0
  .end packed-switch
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .registers 3
  .line 270
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$8$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
