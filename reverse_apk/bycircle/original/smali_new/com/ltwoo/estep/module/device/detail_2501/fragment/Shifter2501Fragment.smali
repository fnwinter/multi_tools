.class public final Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;
.super Lcom/ltwoo/estep/base/BaseBindingFragment;
.source "Shifter2501Fragment.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingFragment<",
    "Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0010\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0007J\u0008\u0010\u000b\u001a\u00020\u0008H\u0016J\u0008\u0010\u000c\u001a\u00020\u0008H\u0016J\u0008\u0010\r\u001a\u00020\u0008H\u0016J\u001a\u0010\u000e\u001a\u00020\u00022\u0006\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0012H\u0014J\u0008\u0010\u0013\u001a\u00020\u0008H\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;",
    "Lcom/ltwoo/estep/base/BaseBindingFragment;",
    "Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;",
    "<init>",
    "()V",
    "isLR",
    "",
    "onEvent",
    "",
    "event",
    "Lcom/ltwoo/estep/ble/BleAnswerEvent;",
    "initView",
    "onDestroy",
    "lazyLoad",
    "onCreateViewBinding",
    "inflater",
    "Landroid/view/LayoutInflater;",
    "parent",
    "Landroid/view/ViewGroup;",
    "initListener",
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

.field private isLR:Z

.method public static synthetic $r8$lambda$YZEG8NWnql4pw95N\u002deRzlbpSQUU(Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 22
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;-><init>()V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;Landroid/view/View;)V
  .registers 8
  .line 92
    iget-boolean p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->isLR:Z
    if-eqz p1, :L0
  .line 94
    const-string p1, "00"
    goto :L1
  :L0
  .line 97
    const-string p1, "01"
  :L1
  .line 99
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_0D01()Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  .line 100
    move-object p1, p0
    check-cast p1, Landroidx/fragment/app/Fragment;
    sget v0, Lcom/ltwoo/estep/R$string;->setting_success:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getString(I)Ljava/lang/String;
    move-result-object p0
    const-string v0, "getString(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
    return-void
.end method

.method public initListener()V
  .registers 5
  .line 91
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivExchange:Landroid/widget/ImageView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;)V
    const-wide/16 v2, 500
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 2
  .line 70
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V
    return-void
.end method

.method public lazyLoad()V
  .registers 7
  .line 80
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_1000()Ljava/lang/String;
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

.method public bridge synthetic onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroidx/viewbinding/ViewBinding;
  .registers 3
  .line 22
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    move-result-object p1
    check-cast p1, Landroidx/viewbinding/ViewBinding;
    return-object p1
.end method

.method protected onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
  .registers 4
    const-string v0, "inflater"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 87
    invoke-static { p1, p2, v0 }, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    move-result-object p1
    const-string p2, "inflate(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
.end method

.method public onDestroy()V
  .registers 2
  .line 74
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V
  .line 75
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;->onDestroy()V
    return-void
.end method

.method public final onEvent(Lcom/ltwoo/estep/ble/BleAnswerEvent;)V
  .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
  .end annotation
  .registers 7
    const-string v0, "event"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 28
    iget-object v0, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->title:Ljava/lang/String;
    const-string v1, "notify"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
  .line 29
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    iget-object v1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 30
    iget-object p1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
  .line 31
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    const/16 v0, 14
    const/16 v1, 16
    invoke-virtual { p1, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    const-string v1, "substring(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v2, "10"
    invoke-static { v0, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
    const/16 v0, 18
    const/16 v2, 20
  .line 32
    invoke-virtual { p1, v0, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "01"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p1
    iput-boolean p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->isLR:Z
    const/16 v0, 103
  .line 33
    const-string v1, "null cannot be cast to non-null type android.graphics.drawable.AnimationDrawable"
    const/16 v2, 8
    const/4 v3, 0
    if-eqz p1, :L1
  .line 34
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivLeft2501:Landroid/widget/ImageView;
    invoke-virtual { p1, v3 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 35
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivLeft2501:Landroid/widget/ImageView;
    sget v4, Lcom/ltwoo/estep/R$drawable;->shifter_back_anim_1:I
    invoke-virtual { p1, v4 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
  .line 36
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivLeft2501:Landroid/widget/ImageView;
    invoke-virtual { p1 }, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Landroid/graphics/drawable/AnimationDrawable;
    invoke-virtual { p1 }, Landroid/graphics/drawable/AnimationDrawable;->start()V
  .line 38
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p1
    sget-object v4, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2201:Lcom/ltwoo/estep/ble/DeviceType;
    if-ne p1, v4, :L0
    sget-object p1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getFirmware_version()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
    if-lt p1, v0, :L0
  .line 39
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivRight2501:Landroid/widget/ImageView;
    invoke-virtual { p1, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 40
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivLeft2:Landroid/widget/ImageView;
    invoke-virtual { p1, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 41
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivRight2:Landroid/widget/ImageView;
    invoke-virtual { p1, v3 }, Landroid/widget/ImageView;->setVisibility(I)V
    return-void
  :L0
  .line 43
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivRight2:Landroid/widget/ImageView;
    invoke-virtual { p1, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 44
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivRight2501:Landroid/widget/ImageView;
    invoke-virtual { p1, v3 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 45
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivRight2501:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->shifter_front_anim_1:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
  .line 46
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivRight2501:Landroid/widget/ImageView;
    invoke-virtual { p1 }, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Landroid/graphics/drawable/AnimationDrawable;
    invoke-virtual { p1 }, Landroid/graphics/drawable/AnimationDrawable;->start()V
    return-void
  :L1
  .line 50
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivRight2501:Landroid/widget/ImageView;
    invoke-virtual { p1, v3 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 51
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivRight2501:Landroid/widget/ImageView;
    sget v4, Lcom/ltwoo/estep/R$drawable;->shifter_back_anim_2:I
    invoke-virtual { p1, v4 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
  .line 52
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivRight2501:Landroid/widget/ImageView;
    invoke-virtual { p1 }, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Landroid/graphics/drawable/AnimationDrawable;
    invoke-virtual { p1 }, Landroid/graphics/drawable/AnimationDrawable;->start()V
  .line 53
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p1
    sget-object v4, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2201:Lcom/ltwoo/estep/ble/DeviceType;
    if-ne p1, v4, :L2
    sget-object p1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getFirmware_version()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
    if-lt p1, v0, :L2
  .line 54
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivLeft2:Landroid/widget/ImageView;
    invoke-virtual { p1, v3 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 55
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivLeft2501:Landroid/widget/ImageView;
    invoke-virtual { p1, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 56
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivRight2:Landroid/widget/ImageView;
    invoke-virtual { p1, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
    return-void
  :L2
  .line 59
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivLeft2:Landroid/widget/ImageView;
    invoke-virtual { p1, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 60
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivLeft2501:Landroid/widget/ImageView;
    invoke-virtual { p1, v3 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 61
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivLeft2501:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->shifter_front_anim_2:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
  .line 62
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/Shifter2501Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2501ShifterBinding;->ivLeft2501:Landroid/widget/ImageView;
    invoke-virtual { p1 }, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Landroid/graphics/drawable/AnimationDrawable;
    invoke-virtual { p1 }, Landroid/graphics/drawable/AnimationDrawable;->start()V
  :L3
    return-void
.end method
