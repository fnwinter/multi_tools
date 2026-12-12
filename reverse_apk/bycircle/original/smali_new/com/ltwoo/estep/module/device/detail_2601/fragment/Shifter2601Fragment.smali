.class public final Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;
.super Lcom/ltwoo/estep/base/BaseBindingFragment;
.source "Shifter2601Fragment.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingFragment<",
    "Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0010\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0007J\u0008\u0010\u000b\u001a\u00020\u0008H\u0016J\u0008\u0010\u000c\u001a\u00020\u0008H\u0016J\u0008\u0010\r\u001a\u00020\u0008H\u0016J\u001a\u0010\u000e\u001a\u00020\u00022\u0006\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0012H\u0014J\u0008\u0010\u0013\u001a\u00020\u0008H\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;",
    "Lcom/ltwoo/estep/base/BaseBindingFragment;",
    "Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;",
    "<init>",
    "()V",
    "isReverse",
    "",
    "onGetMessage",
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

.field private isReverse:Z

.method public static synthetic $r8$lambda$DP1PTitN7RxcaOX3DBatFo_e8\u002dM(Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->onGetMessage$lambda$1(Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;)V
    return-void
.end method

.method public static synthetic $r8$lambda$agU9riXLnOaXpiYO\u002dpbA095s35Y(Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->onGetMessage$lambda$0(Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;)V
    return-void
.end method

.method public static synthetic $r8$lambda$cOl7xA7tNpUNyldvOTzcnoG7fEo(Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 26
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;-><init>()V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;Landroid/view/View;)V
  .registers 8
  .line 119
    iget-boolean p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->isReverse:Z
    xor-int/lit8 v0, p1, 1
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->isReverse:Z
    if-nez p1, :L0
  .line 120
    const-string p0, "46"
    goto :L1
  :L0
    const-string p0, "5A"
  :L1
  .line 121
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD()Ljava/lang/String;
    move-result-object p1
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2601;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2601;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2601;->getC_534B01()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "D281"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method private final static onGetMessage$lambda$0(Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;)V
  .registers 5
  .line 55
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterUp:Landroid/widget/ImageView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->shifter_2601_up_h:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 56
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterUp:Landroid/widget/ImageView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 57
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterUp:Landroid/widget/ImageView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->requireContext()Landroid/content/Context;
    move-result-object v2
    sget v3, Lcom/ltwoo/estep/R$anim;->img_bottom_to_top_show:I
    invoke-static { v2, v3 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setAnimation(Landroid/view/animation/Animation;)V
  .line 59
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterDown:Landroid/widget/ImageView;
    sget v2, Lcom/ltwoo/estep/R$drawable;->shifter_2601_down:I
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 60
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterDown:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 61
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterDown:Landroid/widget/ImageView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->requireContext()Landroid/content/Context;
    move-result-object p0
    sget v1, Lcom/ltwoo/estep/R$anim;->img_top_to_bottom_show:I
    invoke-static { p0, v1 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p0
    invoke-virtual { v0, p0 }, Landroid/widget/ImageView;->setAnimation(Landroid/view/animation/Animation;)V
    return-void
.end method

.method private final static onGetMessage$lambda$1(Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;)V
  .registers 5
  .line 70
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterUp:Landroid/widget/ImageView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->shifter_2601_up:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 71
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterUp:Landroid/widget/ImageView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 72
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterUp:Landroid/widget/ImageView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->requireContext()Landroid/content/Context;
    move-result-object v2
    sget v3, Lcom/ltwoo/estep/R$anim;->img_bottom_to_top_show:I
    invoke-static { v2, v3 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setAnimation(Landroid/view/animation/Animation;)V
  .line 74
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterDown:Landroid/widget/ImageView;
    sget v2, Lcom/ltwoo/estep/R$drawable;->shifter_2601_down_h:I
    invoke-virtual { v0, v2 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 75
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterDown:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 76
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterDown:Landroid/widget/ImageView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->requireContext()Landroid/content/Context;
    move-result-object p0
    sget v1, Lcom/ltwoo/estep/R$anim;->img_top_to_bottom_show:I
    invoke-static { p0, v1 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p0
    invoke-virtual { v0, p0 }, Landroid/widget/ImageView;->setAnimation(Landroid/view/animation/Animation;)V
    return-void
.end method

.method public initListener()V
  .registers 5
  .line 118
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->ivExchange:Landroid/widget/ImageView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;)V
    const-wide/16 v2, 500
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 3
  .line 95
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V
  .line 96
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601Anim:Landroid/widget/ImageView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->shifter_2601_anim:I
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
  .line 97
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601Anim:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    const-string v1, "null cannot be cast to non-null type android.graphics.drawable.AnimationDrawable"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/AnimationDrawable;->start()V
    return-void
.end method

.method public lazyLoad()V
  .registers 7
  .line 107
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2601;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2601;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2601;->getC_474B0040BF()Ljava/lang/String;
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
  .line 26
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    move-result-object p1
    check-cast p1, Landroidx/viewbinding/ViewBinding;
    return-object p1
.end method

.method protected onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
  .registers 4
    const-string v0, "inflater"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 114
    invoke-static { p1, p2, v0 }, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    move-result-object p1
    const-string p2, "inflate(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
.end method

.method public onDestroy()V
  .registers 2
  .line 101
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V
  .line 102
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;->onDestroy()V
    return-void
.end method

.method public final onGetMessage(Lcom/ltwoo/estep/ble/BleAnswerEvent;)V
  .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
  .end annotation
  .registers 10
    const-string v0, "event"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 31
    iget-object v0, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->title:Ljava/lang/String;
    const-string v1, "notify"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L6
  .line 32
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    iget-object v1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 33
    iget-object p1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
  .line 36
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "474B01"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0
    const/4 v2, 2
    const/4 v3, 0
    invoke-static { p1, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    const-string v4, "substring(...)"
    if-eqz v0, :L3
  .line 37
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    add-int/lit8 v0, v0, -6
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v2
    add-int/lit8 v2, v2, -4
    invoke-virtual { p1, v0, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 38
    const-string v0, "46"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 v1, 1
    goto :L1
  :L0
  .line 41
    const-string v0, "5A"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
  :L1
  .line 37
    iput-boolean v1, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->isReverse:Z
    const-wide/16 v2, 300
    const/16 p1, 8
    if-nez v1, :L2
  .line 50
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterUp:Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 51
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterUp:Landroid/widget/ImageView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    sget v4, Lcom/ltwoo/estep/R$anim;->img_top_to_bottom_hide:I
    invoke-static { v1, v4 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setAnimation(Landroid/view/animation/Animation;)V
  .line 52
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterDown:Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 53
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterDown:Landroid/widget/ImageView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$anim;->img_bottom_to_top_hide:I
    invoke-static { v0, v1 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setAnimation(Landroid/view/animation/Animation;)V
  .line 54
    new-instance p1, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment$$ExternalSyntheticLambda1;
    invoke-direct { p1, p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;)V
    invoke-static { p1, v2, v3 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
  :L2
  .line 65
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterUp:Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 66
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterUp:Landroid/widget/ImageView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    sget v4, Lcom/ltwoo/estep/R$anim;->img_top_to_bottom_hide:I
    invoke-static { v1, v4 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setAnimation(Landroid/view/animation/Animation;)V
  .line 67
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterDown:Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 68
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p1, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Frag2601ShifterBinding;->iv2601ShifterDown:Landroid/widget/ImageView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$anim;->img_bottom_to_top_hide:I
    invoke-static { v0, v1 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setAnimation(Landroid/view/animation/Animation;)V
  .line 69
    new-instance p1, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment$$ExternalSyntheticLambda2;
    invoke-direct { p1, p0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;)V
    invoke-static { p1, v2, v3 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
  :L3
  .line 80
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v5, "534B04"
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p1, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L6
  .line 81
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    add-int/lit8 v0, v0, -12
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v1
    add-int/lit8 v1, v1, -10
    invoke-virtual { p1, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 82
    const-string v0, "00"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    const-string v1, "getString(...)"
    if-eqz v0, :L4
  .line 83
    move-object p1, p0
    check-cast p1, Landroidx/fragment/app/Fragment;
    sget v0, Lcom/ltwoo/estep/R$string;->setting_success:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
    goto :L5
  :L4
  .line 85
    const-string v0, "01"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L5
  .line 86
    move-object p1, p0
    check-cast p1, Landroidx/fragment/app/Fragment;
    sget v0, Lcom/ltwoo/estep/R$string;->save_failed:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/Shifter2601Fragment;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
  :L5
  .line 89
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD()Ljava/lang/String;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/ble/Command_2601;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2601;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/Command_2601;->getC_474B0040BF()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    const/4 v6, 6
    const/4 v7, 0
    const/4 v4, 0
    const/4 v5, 0
    invoke-static/range { v2 .. v7 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  :L6
    return-void
.end method
