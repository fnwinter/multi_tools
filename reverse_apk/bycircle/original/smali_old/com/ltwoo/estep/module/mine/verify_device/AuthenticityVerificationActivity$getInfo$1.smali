.class public final Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$getInfo$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "AuthenticityVerificationActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->getInfo(Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$getInfo$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean;",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;

.method public static synthetic $r8$lambda$RShg5WSGnwR2cNjyxhteeVc_QFk(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$getInfo$1;->_onNext$lambda$1$lambda$0(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;Landroid/view/View;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$getInfo$1;->this$0:Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;
  .line 56
    check-cast p1, Landroid/content/Context;
    const/4 v0, 1
    invoke-direct { p0, p1, v0 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method private final static _onNext$lambda$1$lambda$0(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;Landroid/view/View;)V
  .registers 4
  .line 75
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 76
    sget v0, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 77
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_activate:I
    new-instance v1, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$getInfo$1$_onNext$1$1$1;
    invoke-direct { v1, p0, v0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$getInfo$1$_onNext$1$1$1;-><init>(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;I)V
    check-cast v1, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p1, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 92
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean;)V
  .registers 8
    if-eqz p1, :L3
  .line 66
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$getInfo$1;->this$0:Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;
  .line 67
    iget v1, p1, Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean;->code:I
    const/16 v2, 200
    if-ne v1, v2, :L2
  .line 68
    iget-object v1, p1, Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean;->data:Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean$DataBean;
    if-eqz v1, :L3
  .line 69
    iget-object v1, p1, Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean;->data:Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean$DataBean;
    iget v1, v1, Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean$DataBean;->activateState:I
    const/16 v2, 8
    if-nez v1, :L0
  .line 70
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->llTime:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 71
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->llLocation:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 72
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->tvActivateStatus:Landroid/widget/TextView;
    sget v2, Lcom/ltwoo/estep/R$string;->not_activated:I
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 73
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->llActivate:Landroid/widget/LinearLayout;
    new-instance v2, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$getInfo$1$$ExternalSyntheticLambda0;
    invoke-direct { v2, v0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$getInfo$1$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)V
    invoke-virtual { v1, v2 }, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :L1
  :L0
  .line 95
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->llTime:Landroid/widget/LinearLayout;
    const/4 v3, 0
    invoke-virtual { v1, v3 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 96
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->llLocation:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v3 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 97
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->tvActivateStatus:Landroid/widget/TextView;
    sget v4, Lcom/ltwoo/estep/R$string;->activated:I
    invoke-virtual { v0, v4 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->getString(I)Ljava/lang/String;
    move-result-object v4
    check-cast v4, Ljava/lang/CharSequence;
    invoke-virtual { v1, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 98
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->llActivate:Landroid/widget/LinearLayout;
    invoke-virtual { v1, v3 }, Landroid/widget/LinearLayout;->setEnabled(Z)V
  .line 99
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->ivArrow:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  :L1
  .line 101
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->tvTime:Landroid/widget/TextView;
    iget-object v2, p1, Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean;->data:Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean$DataBean;
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget v2, v2, Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean$DataBean;->activateTime:I
    int-to-long v2, v2
    const/16 v4, 1000
    int-to-long v4, v4
    mul-long/2addr v2, v4
    const-string/jumbo v4, "yyyy-MM-dd HH:mm"
    invoke-static { v2, v3, v4 }, Lcom/blankj/utilcode/util/TimeUtils;->millis2String(JLjava/lang/String;)Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 102
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->tvLocation:Landroid/widget/TextView;
    iget-object v2, p1, Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean;->data:Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean$DataBean;
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v2, v2, Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean$DataBean;->region:Ljava/lang/String;
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 103
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->tvSn:Landroid/widget/TextView;
    iget-object v2, p1, Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean;->data:Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean$DataBean;
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v2, v2, Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean$DataBean;->snNumber:Ljava/lang/String;
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 104
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->tvSerialNum:Landroid/widget/TextView;
    iget-object v2, p1, Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean;->data:Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean$DataBean;
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v2, v2, Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean$DataBean;->serialNumber:Ljava/lang/String;
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 105
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->tvSellChannel:Landroid/widget/TextView;
    iget-object v2, p1, Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean;->data:Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean$DataBean;
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v2, v2, Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean$DataBean;->sellChannelName:Ljava/lang/String;
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 106
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->tvSellType:Landroid/widget/TextView;
    iget-object p1, p1, Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean;->data:Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean$DataBean;
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object p1, p1, Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean$DataBean;->sellType:Ljava/lang/String;
    check-cast p1, Ljava/lang/CharSequence;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L3
  :L2
  .line 109
    move-object v1, v0
    check-cast v1, Landroid/content/Context;
    iget-object p1, p1, Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean;->msg:Ljava/lang/String;
    const-string v2, "msg"
    invoke-static { p1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v1, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 110
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->finish()V
  :L3
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 56
    check-cast p1, Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$getInfo$1;->_onNext(Lcom/ltwoo/estep/module/mine/verify_device/AntiCounterfeitInfoBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
