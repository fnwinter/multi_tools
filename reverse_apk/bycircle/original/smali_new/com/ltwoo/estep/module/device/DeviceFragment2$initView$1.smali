.class public final Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$1;
.super Landroidx/activity/OnBackPressedCallback;
.source "DeviceFragment2.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/DeviceFragment2;->initView()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
  }
  d2 = {
    "com/ltwoo/estep/module/device/DeviceFragment2$initView$1",
    "Landroidx/activity/OnBackPressedCallback;",
    "handleOnBackPressed",
    "",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;

.method constructor <init>(Lcom/ltwoo/estep/module/device/DeviceFragment2;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    const/4 p1, 1
  .line 213
    invoke-direct { p0, p1 }, Landroidx/activity/OnBackPressedCallback;-><init>(Z)V
    return-void
.end method

.method public handleOnBackPressed()V
  .registers 5
  .line 215
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$isChoiceMode$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;)Z
    move-result v0
    if-eqz v0, :L0
  .line 216
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getBottomBarPopupView$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;)Lcom/ltwoo/estep/view/DeviceBottomBarPopup;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0 }, Lcom/ltwoo/estep/view/DeviceBottomBarPopup;->dismiss()V
    return-void
  :L0
  .line 218
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-static { v2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getExitTime$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;)J
    move-result-wide v2
    sub-long/2addr v0, v2
    const-wide/16 v2, 2000
    cmp-long v0, v0, v2
    if-lez v0, :L1
  .line 219
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    move-object v1, v0
    check-cast v1, Landroidx/fragment/app/Fragment;
    sget v2, Lcom/ltwoo/estep/R$string;->close_app_hint:I
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v2, "getString(...)"
    invoke-static { v0, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
  .line 220
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$initView$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v1
    invoke-static { v0, v1, v2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$setExitTime$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;J)V
    return-void
  :L1
  .line 222
    invoke-static { }, Lcom/blankj/utilcode/util/AppUtils;->exitApp()V
    return-void
.end method
