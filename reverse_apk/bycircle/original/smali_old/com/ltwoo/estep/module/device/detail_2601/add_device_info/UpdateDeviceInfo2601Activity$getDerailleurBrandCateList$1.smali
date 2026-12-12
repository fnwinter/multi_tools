.class public final Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "UpdateDeviceInfo2601Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getDerailleurBrandCateList(Landroid/widget/TextView;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandCateBean;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nUpdateDeviceInfo2601Activity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 UpdateDeviceInfo2601Activity.kt\ncom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,378:1\n1863#2,2:379\n*S KotlinDebug\n*F\n+ 1 UpdateDeviceInfo2601Activity.kt\ncom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1\n*L\n185#1:379,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandCateBean;",
    "_onError",
    "",
    "message",
    "",
    "onSubscribe",
    "d",
    "Lio/reactivex/rxjava3/disposables/Disposable;",
    "_onNext",
    "t",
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

.field final synthetic $tv:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Landroid/widget/TextView;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1;->$tv:Landroid/widget/TextView;
  .line 171
    check-cast p1, Landroid/content/Context;
    const/4 p2, 0
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandCateBean;)V
  .registers 11
    if-eqz p1, :L3
  .line 181
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;
    iget-object v6, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1;->$tv:Landroid/widget/TextView;
  .line 182
    iget v0, p1, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandCateBean;->code:I
    const/16 v1, 200
    if-ne v0, v1, :L3
  .line 183
    iget-object v0, p1, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandCateBean;->data:Ljava/util/List;
    const-string v1, "data"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Ljava/util/Collection;
    invoke-interface { v0 }, Ljava/util/Collection;->isEmpty()Z
    move-result v0
    if-nez v0, :L2
  .line 184
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
  .line 185
    iget-object v0, p1, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandCateBean;->data:Ljava/util/List;
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Ljava/lang/Iterable;
  .line 379
    invoke-interface { v0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandCateBean$DataBean;
  .line 186
    iget-object v1, v1, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandCateBean$DataBean;->name:Ljava/lang/String;
    invoke-virtual { v3, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 189
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 190
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { v2, v1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v7
  .line 192
    sget v5, Lcom/ltwoo/estep/R$layout;->dialog_menu:I
  .line 191
    new-instance v8, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1$_onNext$1$2;
    move-object v0, v8
    move-object v1, v3
    move-object v3, v6
    move-object v4, p1
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1$_onNext$1$2;-><init>(Ljava/util/ArrayList;Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Landroid/widget/TextView;Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandCateBean;I)V
    check-cast v8, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v7, v8 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 218
    check-cast v6, Landroid/view/View;
    const/16 v0, 80
    invoke-virtual { p1, v6, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setAlignBaseViewGravity(Landroid/view/View;I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
    const/high16 v0, 16672
  .line 219
    invoke-static { v0 }, Lcom/blankj/utilcode/util/AdaptScreenUtils;->pt2Px(F)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setBaseViewMarginTop(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 220
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    goto :L3
  :L2
  .line 222
    move-object p1, v2
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->currently_no_data:I
    invoke-virtual { v2, v0 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "getString(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  :L3
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 171
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandCateBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getDerailleurBrandCateList$1;->_onNext(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/DerailleurBrandCateBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
