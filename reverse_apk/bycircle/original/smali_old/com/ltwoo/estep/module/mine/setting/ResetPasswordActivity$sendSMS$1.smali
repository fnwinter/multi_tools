.class public final Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$sendSMS$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "ResetPasswordActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->sendSMS(Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/mine/setting/SentObtainBean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/mine/setting/ResetPasswordActivity$sendSMS$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/mine/setting/SentObtainBean;",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;

.method public static synthetic $r8$lambda$5MyHLOAbM5pKX\u002dVtKWi05mjANUc(Lkotlin/jvm/internal/Ref$IntRef;Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$sendSMS$1;->_onNext$lambda$1$lambda$0(Lkotlin/jvm/internal/Ref$IntRef;Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$sendSMS$1;->this$0:Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;
  .line 176
    check-cast p1, Landroid/content/Context;
    const/4 v0, 1
    invoke-direct { p0, p1, v0 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method private final static _onNext$lambda$1$lambda$0(Lkotlin/jvm/internal/Ref$IntRef;Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;)V
  .registers 6
  .line 193
    iget v0, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I
    const/4 v1, 1
    sub-int/2addr v0, v1
    iput v0, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I
  .line 194
    invoke-static { p1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;)Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->btnSendCode:Landroid/widget/TextView;
    const/4 v2, 0
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 195
    invoke-static { p1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;)Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->btnSendCode:Landroid/widget/TextView;
    iget v2, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "s"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 196
    iget p0, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I
    if-nez p0, :L0
  .line 197
    invoke-static { p1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;)Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->btnSendCode:Landroid/widget/TextView;
    invoke-virtual { p0, v1 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 198
    invoke-static { p1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->access$getBinding(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;)Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActResetpasswordBinding;->btnSendCode:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->get_verification_code:I
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 199
    invoke-static { }, Lcom/ltwoo/estep/utils/RxTimerUtil;->cancel()V
  :L0
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/mine/setting/SentObtainBean;)V
  .registers 6
    if-eqz p1, :L1
  .line 186
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$sendSMS$1;->this$0:Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;
  .line 187
    iget v1, p1, Lcom/ltwoo/estep/module/mine/setting/SentObtainBean;->code:I
    const/16 v2, 200
    const-string v3, "getString(...)"
    if-ne v1, v2, :L0
  .line 188
    move-object v1, v0
    check-cast v1, Landroid/content/Context;
    sget v2, Lcom/ltwoo/estep/R$string;->send_success:I
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v1, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 189
    iget-object p1, p1, Lcom/ltwoo/estep/module/mine/setting/SentObtainBean;->data:Lcom/ltwoo/estep/module/mine/setting/SentObtainBean$DataBean;
    iget p1, p1, Lcom/ltwoo/estep/module/mine/setting/SentObtainBean$DataBean;->vid:I
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->access$setVid$p(Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;Ljava/lang/String;)V
  .line 191
    new-instance p1, Lkotlin/jvm/internal/Ref$IntRef;
    invoke-direct { p1 }, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V
    const/16 v1, 60
    iput v1, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I
  .line 192
    new-instance v1, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$sendSMS$1$$ExternalSyntheticLambda0;
    invoke-direct { v1, p1, v0 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$sendSMS$1$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/internal/Ref$IntRef;Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;)V
    const-wide/16 v2, 1000
    invoke-static { v2, v3, v1 }, Lcom/ltwoo/estep/utils/RxTimerUtil;->interval(JLcom/ltwoo/estep/utils/RxTimerUtil$IRxNext;)V
    goto :L1
  :L0
  .line 203
    move-object p1, v0
    check-cast p1, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->fail:I
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  :L1
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 176
    check-cast p1, Lcom/ltwoo/estep/module/mine/setting/SentObtainBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/mine/setting/ResetPasswordActivity$sendSMS$1;->_onNext(Lcom/ltwoo/estep/module/mine/setting/SentObtainBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
