.class public Lcom/ltwoo/estep/view/TimeOutProgressDialog;
.super Landroid/app/ProgressDialog;
.source "TimeOutProgressDialog.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/view/TimeOutProgressDialog$OnTimeOutListener;
  }
.end annotation

.field public final static TAG:Ljava/lang/String; = "ProgressDialog"

.field private mHandler:Landroid/os/Handler;

.field private mTimeOut:J

.field private mTimeOutListener:Lcom/ltwoo/estep/view/TimeOutProgressDialog$OnTimeOutListener;

.field private mTimer:Ljava/util/Timer;

.method static bridge synthetic \u002d$$Nest$fgetmHandler(Lcom/ltwoo/estep/view/TimeOutProgressDialog;)Landroid/os/Handler;
  .registers 1
    iget-object p0, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog;->mHandler:Landroid/os/Handler;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetmTimeOutListener(Lcom/ltwoo/estep/view/TimeOutProgressDialog;)Lcom/ltwoo/estep/view/TimeOutProgressDialog$OnTimeOutListener;
  .registers 1
    iget-object p0, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog;->mTimeOutListener:Lcom/ltwoo/estep/view/TimeOutProgressDialog$OnTimeOutListener;
    return-object p0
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
  .line 37
    invoke-direct { p0, p1 }, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V
    const-wide/16 v0, 0
  .line 19
    iput-wide v0, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog;->mTimeOut:J
    const/4 p1, 0
  .line 20
    iput-object p1, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog;->mTimeOutListener:Lcom/ltwoo/estep/view/TimeOutProgressDialog$OnTimeOutListener;
  .line 21
    iput-object p1, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog;->mTimer:Ljava/util/Timer;
  .line 25
    new-instance p1, Lcom/ltwoo/estep/view/TimeOutProgressDialog$1;
    invoke-direct { p1, p0 }, Lcom/ltwoo/estep/view/TimeOutProgressDialog$1;-><init>(Lcom/ltwoo/estep/view/TimeOutProgressDialog;)V
    iput-object p1, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog;->mHandler:Landroid/os/Handler;
    return-void
.end method

.method public static createProgressDialog(Landroid/content/Context;JLcom/ltwoo/estep/view/TimeOutProgressDialog$OnTimeOutListener;)Lcom/ltwoo/estep/view/TimeOutProgressDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "context",
      "time",
      "listener"
    }
  .end annotation
  .registers 7
  .line 90
    new-instance v0, Lcom/ltwoo/estep/view/TimeOutProgressDialog;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/view/TimeOutProgressDialog;-><init>(Landroid/content/Context;)V
  .line 91
    sget v1, Lcom/ltwoo/estep/R$string;->loading:I
    invoke-virtual { p0, v1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Lcom/ltwoo/estep/view/TimeOutProgressDialog;->setMessage(Ljava/lang/CharSequence;)V
    const-wide/16 v1, 0
    cmp-long p0, p1, v1
    if-eqz p0, :L0
  .line 93
    invoke-virtual { v0, p1, p2, p3 }, Lcom/ltwoo/estep/view/TimeOutProgressDialog;->setTimeOut(JLcom/ltwoo/estep/view/TimeOutProgressDialog$OnTimeOutListener;)V
  :L0
    return-object v0
.end method

.method public onStart()V
  .registers 5
  .line 66
    invoke-super { p0 }, Landroid/app/ProgressDialog;->onStart()V
  .line 67
    iget-wide v0, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog;->mTimeOut:J
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-lez v0, :L0
  .line 68
    new-instance v0, Ljava/util/Timer;
    invoke-direct { v0 }, Ljava/util/Timer;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog;->mTimer:Ljava/util/Timer;
  .line 69
    new-instance v0, Lcom/ltwoo/estep/view/TimeOutProgressDialog$2;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/view/TimeOutProgressDialog$2;-><init>(Lcom/ltwoo/estep/view/TimeOutProgressDialog;)V
  .line 76
    iget-object v1, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog;->mTimer:Ljava/util/Timer;
    iget-wide v2, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog;->mTimeOut:J
    invoke-virtual { v1, v0, v2, v3 }, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V
  :L0
    return-void
.end method

.method protected onStop()V
  .registers 2
  .line 57
    invoke-super { p0 }, Landroid/app/ProgressDialog;->onStop()V
  .line 58
    iget-object v0, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog;->mTimer:Ljava/util/Timer;
    if-eqz v0, :L0
  .line 59
    invoke-virtual { v0 }, Ljava/util/Timer;->cancel()V
    const/4 v0, 0
  .line 60
    iput-object v0, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog;->mTimer:Ljava/util/Timer;
  :L0
    return-void
.end method

.method public setTimeOut(JLcom/ltwoo/estep/view/TimeOutProgressDialog$OnTimeOutListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "t",
      "timeOutListener"
    }
  .end annotation
  .registers 4
  .line 49
    iput-wide p1, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog;->mTimeOut:J
    if-eqz p3, :L0
  .line 51
    iput-object p3, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog;->mTimeOutListener:Lcom/ltwoo/estep/view/TimeOutProgressDialog$OnTimeOutListener;
  :L0
    return-void
.end method
