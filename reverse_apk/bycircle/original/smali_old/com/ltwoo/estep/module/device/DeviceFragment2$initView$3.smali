.class public final Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$3;
.super Ljava/lang/Object;
.implements Lcom/lxj/xpopup/interfaces/XPopupCallback;
.source "DeviceFragment2.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/DeviceFragment2;->initView()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nDeviceFragment2.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DeviceFragment2.kt\ncom/ltwoo/estep/module/device/DeviceFragment2$initView$3\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1071:1\n1863#2,2:1072\n*S KotlinDebug\n*F\n+ 1 DeviceFragment2.kt\ncom/ltwoo/estep/module/device/DeviceFragment2$initView$3\n*L\n364#1:1072,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00001\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0012\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\u0006\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\u0007\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\u0008\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\t\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\n\u001a\u00020\u000b2\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u001a\u0010\u000c\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\r\u001a\u00020\u000eH\u0016J*\u0010\u000f\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0010\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u000bH\u0016J\u0012\u0010\u0014\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016\u00a8\u0006\u0015"
  }
  d2 = {
    "com/ltwoo/estep/module/device/DeviceFragment2$initView$3",
    "Lcom/lxj/xpopup/interfaces/XPopupCallback;",
    "onCreated",
    "",
    "popupView",
    "Lcom/lxj/xpopup/core/BasePopupView;",
    "beforeShow",
    "onShow",
    "onDismiss",
    "beforeDismiss",
    "onBackPressed",
    "",
    "onKeyBoardStateChanged",
    "height",
    "",
    "onDrag",
    "value",
    "percent",
    "",
    "upOrLeft",
    "onClickOutside",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;

.method public static synthetic $r8$lambda$baaD1Ls6XuLOWfRPKF60IKn3ZpE(Landroidx/constraintlayout/widget/ConstraintLayout;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$3;->beforeDismiss$lambda$3$lambda$2(Landroidx/constraintlayout/widget/ConstraintLayout;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/DeviceFragment2;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$3;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
  .line 330
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private final static beforeDismiss$lambda$3$lambda$2(Landroidx/constraintlayout/widget/ConstraintLayout;)V
  .registers 2
    const/16 v0, 8
  .line 377
    invoke-virtual { p0, v0 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setVisibility(I)V
    return-void
.end method

.method public beforeDismiss(Lcom/lxj/xpopup/core/BasePopupView;)V
  .registers 6
  .line 360
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$3;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/FragDeviceNewBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/FragDeviceNewBinding;->refreshLayout:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setEnableRefresh(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .line 363
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$3;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    const/4 v1, 0
    invoke-static { p1, v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$setChoiceMode$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;Z)V
  .line 364
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$3;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->getEquipmentAdapter()Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;->getItems()Ljava/util/List;
    move-result-object p1
    check-cast p1, Ljava/lang/Iterable;
  .line 1072
    invoke-interface { p1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
  .line 365
    invoke-static { v1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v3
    iput-object v3, v2, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->isCheck:Ljava/lang/Boolean;
    goto :L0
  :L1
  .line 367
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$3;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->getEquipmentAdapter()Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$DeviceAdapter;->notifyDataSetChanged()V
  .line 368
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$3;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->getParentFragment()Landroidx/fragment/app/Fragment;
    move-result-object p1
    const-string v1, "null cannot be cast to non-null type com.ltwoo.estep.module.main.MainFragment"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Lcom/ltwoo/estep/module/main/MainFragment;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/main/MainFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/FragMainBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/FragMainBinding;->llUnLogin:Landroid/widget/LinearLayout;
    invoke-virtual { p1, v0 }, Landroid/widget/LinearLayout;->setEnabled(Z)V
  .line 370
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$3;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->requireActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object p1
    check-cast p1, Landroid/app/Activity;
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$3;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->requireContext()Landroid/content/Context;
    move-result-object v0
    sget v2, Lcom/ltwoo/estep/R$color;->colorTransparent:I
    invoke-static { v0, v2 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v0
    invoke-static { p1, v0 }, Lcom/blankj/utilcode/util/BarUtils;->setStatusBarColor(Landroid/app/Activity;I)Landroid/view/View;
  .line 371
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$3;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->getParentFragment()Landroidx/fragment/app/Fragment;
    move-result-object p1
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Lcom/ltwoo/estep/module/main/MainFragment;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/main/MainFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/FragMainBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/FragMainBinding;->clChoiceBar:Landroidx/constraintlayout/widget/ConstraintLayout;
    const/4 v0, 0
  .line 372
    invoke-virtual { p1, v0 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setTranslationY(F)V
  .line 373
    invoke-virtual { p1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 374
    invoke-virtual { p1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->getHeight()I
    move-result v1
    int-to-float v1, v1
    neg-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 375
    invoke-static { }, Lcom/lxj/xpopup/XPopup;->getAnimationDuration()I
    move-result v1
    int-to-long v1, v1
    invoke-virtual { v0, v1, v2 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 376
    new-instance v1, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$3$$ExternalSyntheticLambda0;
    invoke-direct { v1, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$3$$ExternalSyntheticLambda0;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;)V
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
  .line 379
    invoke-virtual { p1 }, Landroid/view/ViewPropertyAnimator;->start()V
    return-void
.end method

.method public beforeShow(Lcom/lxj/xpopup/core/BasePopupView;)V
  .registers 6
  .line 335
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$3;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->getParentFragment()Landroidx/fragment/app/Fragment;
    move-result-object p1
    const-string v0, "null cannot be cast to non-null type com.ltwoo.estep.module.main.MainFragment"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Lcom/ltwoo/estep/module/main/MainFragment;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/main/MainFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/FragMainBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/FragMainBinding;->llUnLogin:Landroid/widget/LinearLayout;
    const/4 v1, 0
    invoke-virtual { p1, v1 }, Landroid/widget/LinearLayout;->setEnabled(Z)V
  .line 336
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$3;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/FragDeviceNewBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/FragDeviceNewBinding;->refreshLayout:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-virtual { p1, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setEnableRefresh(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .line 339
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$3;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->requireActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object p1
    check-cast p1, Landroid/app/Activity;
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$3;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->requireContext()Landroid/content/Context;
    move-result-object v2
    sget v3, Lcom/ltwoo/estep/R$color;->color27:I
    invoke-static { v2, v3 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v2
    invoke-static { p1, v2 }, Lcom/blankj/utilcode/util/BarUtils;->setStatusBarColor(Landroid/app/Activity;I)Landroid/view/View;
  .line 342
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$3;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->getParentFragment()Landroidx/fragment/app/Fragment;
    move-result-object p1
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Lcom/ltwoo/estep/module/main/MainFragment;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/main/MainFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/FragMainBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/FragMainBinding;->clChoiceBar:Landroidx/constraintlayout/widget/ConstraintLayout;
  .line 343
    invoke-virtual { p1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->getHeight()I
    move-result v0
    int-to-float v0, v0
    neg-float v0, v0
    invoke-virtual { p1, v0 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setTranslationY(F)V
  .line 344
    invoke-virtual { p1, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setVisibility(I)V
  .line 345
    invoke-virtual { p1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    const/4 v0, 0
  .line 346
    invoke-virtual { p1, v0 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
  .line 347
    invoke-static { }, Lcom/lxj/xpopup/XPopup;->getAnimationDuration()I
    move-result v0
    int-to-long v0, v0
    invoke-virtual { p1, v0, v1 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
  .line 348
    invoke-virtual { p1 }, Landroid/view/ViewPropertyAnimator;->start()V
    return-void
.end method

.method public onBackPressed(Lcom/lxj/xpopup/core/BasePopupView;)Z
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public onClickOutside(Lcom/lxj/xpopup/core/BasePopupView;)V
  .registers 2
    return-void
.end method

.method public onCreated(Lcom/lxj/xpopup/core/BasePopupView;)V
  .registers 2
    return-void
.end method

.method public onDismiss(Lcom/lxj/xpopup/core/BasePopupView;)V
  .registers 2
    return-void
.end method

.method public onDrag(Lcom/lxj/xpopup/core/BasePopupView;IFZ)V
  .registers 5
    return-void
.end method

.method public onKeyBoardStateChanged(Lcom/lxj/xpopup/core/BasePopupView;I)V
  .registers 3
    return-void
.end method

.method public onShow(Lcom/lxj/xpopup/core/BasePopupView;)V
  .registers 2
    return-void
.end method
