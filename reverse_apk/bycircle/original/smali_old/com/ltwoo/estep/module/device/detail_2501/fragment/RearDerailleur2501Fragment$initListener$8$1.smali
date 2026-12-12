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
    1,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;

.method public static synthetic $r8$lambda$WUYYaqLhGXZ2lRNA5sMp_wkDu7Q(Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$8$1;->onBind$lambda$2$lambda$0(Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$ka61gRoY7jUcdyaVvhPUcPKffuE(Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$8$1;->onBind$lambda$2$lambda$1(Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;I)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$8$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;
  .line 251
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(I)V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$0(Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 9
  .line 303
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p2
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;->linearLayout3:Landroid/widget/LinearLayout;
    const/4 v0, 4
    invoke-virtual { p2, v0 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 305
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p2
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;->gearUp:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->up_gear_grey:I
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 306
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p2
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;->gearUp:Landroid/widget/ImageView;
    const/4 v0, 0
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setEnabled(Z)V
  .line 307
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p2
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;->gearDown:Landroid/widget/ImageView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->down_gear_grey:I
    invoke-virtual { p2, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 308
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p2
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;->gearDown:Landroid/widget/ImageView;
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setEnabled(Z)V
  .line 309
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p0, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;->gvBack:Lcom/ltwoo/estep/view/GearView;
    sget p2, Lcom/ltwoo/estep/R$drawable;->gear_view_select_grey_bg:I
    invoke-virtual { p0, p2 }, Lcom/ltwoo/estep/view/GearView;->setSelectImg(I)V
  .line 311
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p0
    sget-object p2, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { p2 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_210101()Ljava/lang/String;
    move-result-object p2
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  .line 312
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method private final static onBind$lambda$2$lambda$1(Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 4
  .line 316
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p0, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Frag2501RearBinding;->dslFineTuning:Lcom/angcyo/tablayout/DslTabLayout;
    const/4 p2, 0
    const/4 v0, 1
    invoke-virtual { p0, p2, v0, v0 }, Lcom/angcyo/tablayout/DslTabLayout;->setCurrentItem(IZZ)V
  .line 317
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .registers 7
  .line 253
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$8$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;
  .line 254
    sget v1, Lcom/ltwoo/estep/R$id;->dialog_tip:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
  .line 255
    sget v2, Lcom/ltwoo/estep/R$id;->dialog_img:I
    invoke-virtual { p2, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/ImageView;
  .line 256
    sget-object v3, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { v3 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getSpeed()I
    move-result v3
    packed-switch v3, :L8
    goto/16 :L7
  :L0
  .line 258
    sget v3, Lcom/ltwoo/estep/R$string;->eighth_calibration_hint:I
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getString(I)Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 259
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 260
    sget v3, Lcom/ltwoo/estep/R$drawable;->gear_calibration_7:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 261
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    goto/16 :L7
  :L1
  .line 264
    sget v3, Lcom/ltwoo/estep/R$string;->seventh_calibration_hint:I
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getString(I)Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 265
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 266
    sget v3, Lcom/ltwoo/estep/R$drawable;->gear_calibration_1:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 267
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    goto/16 :L7
  :L2
  .line 270
    sget v3, Lcom/ltwoo/estep/R$string;->sixth_calibration_hint:I
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getString(I)Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 271
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 272
    sget v3, Lcom/ltwoo/estep/R$drawable;->gear_calibration_2:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 273
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    goto/16 :L7
  :L3
  .line 276
    sget v3, Lcom/ltwoo/estep/R$string;->fifth_calibration_hint:I
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getString(I)Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 277
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 278
    sget v3, Lcom/ltwoo/estep/R$drawable;->gear_calibration_3:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 279
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    goto :L7
  :L4
  .line 282
    sget v3, Lcom/ltwoo/estep/R$string;->fourth_calibration_hint:I
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getString(I)Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 283
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 284
    sget v3, Lcom/ltwoo/estep/R$drawable;->gear_calibration_4:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 285
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    goto :L7
  :L5
  .line 288
    sget v3, Lcom/ltwoo/estep/R$string;->third_calibration_hint:I
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getString(I)Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 289
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 290
    sget v3, Lcom/ltwoo/estep/R$drawable;->gear_calibration_5:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 291
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    goto :L7
  :L6
  .line 294
    sget v3, Lcom/ltwoo/estep/R$string;->second_calibration_hint:I
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->getString(I)Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 295
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 296
    sget v3, Lcom/ltwoo/estep/R$drawable;->gear_calibration_6:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v1, v3 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 297
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  :L7
  .line 301
    sget v1, Lcom/ltwoo/estep/R$id;->tv_ok:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
  .line 302
    new-instance v2, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$8$1$$ExternalSyntheticLambda0;
    invoke-direct { v2, v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$8$1$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 314
    sget v1, Lcom/ltwoo/estep/R$id;->tv_cancel:I
    invoke-virtual { p2, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
  .line 315
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$8$1$$ExternalSyntheticLambda1;
    invoke-direct { v1, v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$8$1$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
    invoke-virtual { p2, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
  :L8
  .packed-switch 7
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
  .line 251
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/RearDerailleur2501Fragment$initListener$8$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
