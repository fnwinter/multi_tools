.class public final Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$getSoftRollVersion$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "ShifterUpdateInfoActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getSoftRollVersion(Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$getSoftRollVersion$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;",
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
    3,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$getSoftRollVersion$1;->this$0:Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;
  .line 155
    check-cast p1, Landroid/content/Context;
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;)V
  .registers 6
    if-eqz p1, :L2
  .line 165
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$getSoftRollVersion$1;->this$0:Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;
  .line 166
    iget v1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->code:I
    const/16 v2, 200
    if-ne v1, v2, :L2
  .line 167
    iget-object v1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->data:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;
    if-eqz v1, :L0
  .line 168
    iget-object v1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->data:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;
    iget-object v1, v1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;->content:Ljava/lang/String;
    const-string v2, "content"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$setUpdateContent$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Ljava/lang/String;)V
  .line 169
    iget-object v1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->data:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;
    iget-object v1, v1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;->downUrl:Ljava/lang/String;
    const-string v2, "downUrl"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$setDownUrl$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Ljava/lang/String;)V
  .line 170
    iget-object v1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->data:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;
    iget v1, v1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;->updateType:I
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$setUpdateType$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;I)V
  .line 171
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->data:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;->version:Ljava/lang/String;
    const-string/jumbo v1, "version"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$setNewVersion$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Ljava/lang/String;)V
  .line 173
    invoke-static { v0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$getBinding(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvNewVersion:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->latest_version:I
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$getNewVersion$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, ": "
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { p1, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 174
    invoke-static { v0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$getBinding(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvUpdateContent:Landroid/widget/TextView;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$getUpdateContent$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->replaceBr(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { p1, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
  .line 177
    invoke-static { v0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$getUpdateType$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)I
    move-result p1
    if-nez p1, :L1
  .line 178
    invoke-static { v0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$getBinding(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->llContent:Landroid/widget/LinearLayout;
    const/16 v1, 8
    invoke-virtual { p1, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 179
    invoke-static { v0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$getBinding(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvNewVersion:Landroid/widget/TextView;
    invoke-virtual { p1, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 180
    invoke-static { v0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$getBinding(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvUpdate:Landroid/widget/TextView;
    invoke-virtual { p1, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 181
    invoke-static { v0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$getBinding(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvVersionTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->currently_the_latest_version:I
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { p1, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 182
    move-object p1, v0
    check-cast p1, Landroidx/fragment/app/FragmentActivity;
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
  .line 183
    sget v1, Lcom/ltwoo/estep/R$drawable;->newest:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { p1, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
  .line 184
    invoke-static { v0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$getBinding(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->firmwareUpdateIcon:Landroid/widget/ImageView;
    invoke-virtual { p1, v0 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    return-void
  :L1
  .line 186
    invoke-static { v0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$getBinding(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->llContent:Landroid/widget/LinearLayout;
    const/4 v1, 0
    invoke-virtual { p1, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 187
    invoke-static { v0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$getBinding(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvNewVersion:Landroid/widget/TextView;
    invoke-virtual { p1, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 188
    invoke-static { v0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$getBinding(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvUpdate:Landroid/widget/TextView;
    invoke-virtual { p1, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 189
    invoke-static { v0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$getBinding(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvVersionTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->new_version_found:I
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { p1, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 190
    move-object p1, v0
    check-cast p1, Landroidx/fragment/app/FragmentActivity;
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
  .line 191
    sget v1, Lcom/ltwoo/estep/R$drawable;->need_update:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { p1, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
  .line 192
    invoke-static { v0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$getBinding(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->firmwareUpdateIcon:Landroid/widget/ImageView;
    invoke-virtual { p1, v0 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  :L2
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 155
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$getSoftRollVersion$1;->_onNext(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
