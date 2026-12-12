.class public final Lcom/ltwoo/estep/app/MyApplication$getSysTime$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "MyApplication.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/app/MyApplication;->getSysTime()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/main/SysTimeBean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/app/MyApplication$getSysTime$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/main/SysTimeBean;",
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

.field final synthetic this$0:Lcom/ltwoo/estep/app/MyApplication;

.method constructor <init>(Lcom/ltwoo/estep/app/MyApplication;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/app/MyApplication$getSysTime$1;->this$0:Lcom/ltwoo/estep/app/MyApplication;
  .line 141
    check-cast p1, Landroid/content/Context;
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 4
  .line 143
    invoke-static { }, Lcom/blankj/utilcode/util/NetworkUtils;->isConnected()Z
    move-result p1
    if-nez p1, :L0
  .line 144
    iget-object p1, p0, Lcom/ltwoo/estep/app/MyApplication$getSysTime$1;->this$0:Lcom/ltwoo/estep/app/MyApplication;
    move-object v0, p1
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->net_error_text1:I
    invoke-virtual { p1, v1 }, Lcom/ltwoo/estep/app/MyApplication;->getString(I)Ljava/lang/String;
    move-result-object p1
    const-string v1, "getString(...)"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  :L0
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/main/SysTimeBean;)V
  .registers 8
    if-eqz p1, :L0
  .line 153
    iget-object v0, p0, Lcom/ltwoo/estep/app/MyApplication$getSysTime$1;->this$0:Lcom/ltwoo/estep/app/MyApplication;
  .line 154
    iget v1, p1, Lcom/ltwoo/estep/module/main/SysTimeBean;->code:I
    const/16 v2, 200
    if-ne v1, v2, :L0
  .line 155
    sget-object v1, Lcom/ltwoo/estep/AppConfig;->INSTANCE:Lcom/ltwoo/estep/AppConfig;
    iget-wide v2, p1, Lcom/ltwoo/estep/module/main/SysTimeBean;->data:J
    const/16 p1, 1000
    int-to-long v4, p1
    mul-long/2addr v2, v4
    invoke-virtual { v1, v2, v3 }, Lcom/ltwoo/estep/AppConfig;->setSysTime(J)V
  .line 156
    invoke-static { }, Lcom/ltwoo/estep/app/MyApplication;->access$getTAG$cp()Ljava/lang/String;
    move-result-object p1
    sget-object v1, Lcom/ltwoo/estep/AppConfig;->INSTANCE:Lcom/ltwoo/estep/AppConfig;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/AppConfig;->getSysTime()J
    move-result-wide v1
    new-instance v3, Ljava/lang/StringBuilder;
    const-string/jumbo v4, "\u65f6\u95f4\uff1a"
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v1, v2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { p1, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 157
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication;->countTime()V
  :L0
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 141
    check-cast p1, Lcom/ltwoo/estep/module/main/SysTimeBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/app/MyApplication$getSysTime$1;->_onNext(Lcom/ltwoo/estep/module/main/SysTimeBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
