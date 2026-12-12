.class public abstract Lcom/ltwoo/estep/base/RxSubscriber;
.super Ljava/lang/Object;
.implements Lio/reactivex/rxjava3/core/Observer;
.source "RxSubscriber.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lio/reactivex/rxjava3/core/Observer<",
    "TT;>;"
  }
.end annotation

.field private mContext:Landroid/content/Context;

.field private mLoadDialog:Landroid/app/Dialog;

.field private msg:Ljava/lang/String;

.field private showDialog:Z

.method static bridge synthetic \u002d$$Nest$fgetmContext(Lcom/ltwoo/estep/base/RxSubscriber;)Landroid/content/Context;
  .registers 1
    iget-object p0, p0, Lcom/ltwoo/estep/base/RxSubscriber;->mContext:Landroid/content/Context;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetmLoadDialog(Lcom/ltwoo/estep/base/RxSubscriber;)Landroid/app/Dialog;
  .registers 1
    iget-object p0, p0, Lcom/ltwoo/estep/base/RxSubscriber;->mLoadDialog:Landroid/app/Dialog;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetmsg(Lcom/ltwoo/estep/base/RxSubscriber;)Ljava/lang/String;
  .registers 1
    iget-object p0, p0, Lcom/ltwoo/estep/base/RxSubscriber;->msg:Ljava/lang/String;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fputmLoadDialog(Lcom/ltwoo/estep/base/RxSubscriber;Landroid/app/Dialog;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/base/RxSubscriber;->mLoadDialog:Landroid/app/Dialog;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 4
  .line 56
    sget v0, Lcom/ltwoo/estep/R$string;->please_wait:I
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    const/4 v1, 1
    invoke-direct { p0, p1, v0, v1 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Ljava/lang/String;Z)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "context",
      "msg",
      "showDialog"
    }
  .end annotation
  .registers 4
  .line 49
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 50
    iput-object p1, p0, Lcom/ltwoo/estep/base/RxSubscriber;->mContext:Landroid/content/Context;
  .line 51
    iput-object p2, p0, Lcom/ltwoo/estep/base/RxSubscriber;->msg:Ljava/lang/String;
  .line 52
    iput-boolean p3, p0, Lcom/ltwoo/estep/base/RxSubscriber;->showDialog:Z
  .line 53
    invoke-virtual { p0 }, Lcom/ltwoo/estep/base/RxSubscriber;->onStart()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "showDialog"
    }
  .end annotation
  .registers 4
  .line 59
    sget v0, Lcom/ltwoo/estep/R$string;->please_wait:I
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, p1, v0, p2 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Ljava/lang/String;Z)V
    return-void
.end method

.method protected abstract _onError(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "message"
    }
  .end annotation
.end method

.method protected abstract _onNext(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "t"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
.end method

.method public hideDialog()V
  .registers 2
    const/4 v0, 0
  .line 46
    iput-boolean v0, p0, Lcom/ltwoo/estep/base/RxSubscriber;->showDialog:Z
    return-void
.end method

.method public onComplete()V
  .registers 5
  .line 64
    iget-boolean v0, p0, Lcom/ltwoo/estep/base/RxSubscriber;->showDialog:Z
    if-eqz v0, :L0
  .line 65
    new-instance v0, Landroid/os/Handler;
    invoke-direct { v0 }, Landroid/os/Handler;-><init>()V
    new-instance v1, Lcom/ltwoo/estep/base/RxSubscriber$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/base/RxSubscriber$1;-><init>(Lcom/ltwoo/estep/base/RxSubscriber;)V
    const-wide/16 v2, 500
    invoke-virtual { v0, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L0
    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "e"
    }
  .end annotation
  .registers 4
  .line 98
    iget-boolean v0, p0, Lcom/ltwoo/estep/base/RxSubscriber;->showDialog:Z
    if-eqz v0, :L0
  .line 99
    iget-object v0, p0, Lcom/ltwoo/estep/base/RxSubscriber;->mLoadDialog:Landroid/app/Dialog;
    iget-object v1, p0, Lcom/ltwoo/estep/base/RxSubscriber;->mContext:Landroid/content/Context;
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/DialogUtils;->cancelDialogForLoading(Landroid/app/Dialog;Landroid/content/Context;)V
  :L0
  .line 101
    invoke-virtual { p1 }, Ljava/lang/Throwable;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/base/RxSubscriber;->_onError(Ljava/lang/String;)V
  .line 102
    invoke-virtual { p1 }, Ljava/lang/Throwable;->printStackTrace()V
    return-void
.end method

.method public onNext(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "t"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
  .registers 4
  .line 93
    iget-object v0, p0, Lcom/ltwoo/estep/base/RxSubscriber;->mLoadDialog:Landroid/app/Dialog;
    iget-object v1, p0, Lcom/ltwoo/estep/base/RxSubscriber;->mContext:Landroid/content/Context;
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/DialogUtils;->cancelDialogForLoading(Landroid/app/Dialog;Landroid/content/Context;)V
  .line 94
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/base/RxSubscriber;->_onNext(Ljava/lang/Object;)V
    return-void
.end method

.method public onStart()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  .line 74
    iget-boolean v0, p0, Lcom/ltwoo/estep/base/RxSubscriber;->showDialog:Z
    if-eqz v0, :L3
  :L0
  .line 76
    new-instance v0, Landroid/os/Handler;
    iget-object v1, p0, Lcom/ltwoo/estep/base/RxSubscriber;->mContext:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    new-instance v1, Lcom/ltwoo/estep/base/RxSubscriber$2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/base/RxSubscriber$2;-><init>(Lcom/ltwoo/estep/base/RxSubscriber;)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  :L1
    return-void
  :L2
    move-exception v0
  .line 84
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
  .line 85
    iget-object v0, p0, Lcom/ltwoo/estep/base/RxSubscriber;->mLoadDialog:Landroid/app/Dialog;
    invoke-virtual { v0 }, Landroid/app/Dialog;->cancel()V
  :L3
    return-void
.end method

.method public showDialog()V
  .registers 2
    const/4 v0, 1
  .line 43
    iput-boolean v0, p0, Lcom/ltwoo/estep/base/RxSubscriber;->showDialog:Z
    return-void
.end method
