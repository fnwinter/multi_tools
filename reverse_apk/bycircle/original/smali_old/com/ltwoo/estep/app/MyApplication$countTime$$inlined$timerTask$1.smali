.class public final Lcom/ltwoo/estep/app/MyApplication$countTime$$inlined$timerTask$1;
.super Ljava/util/TimerTask;
.source "Timer.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/app/MyApplication;->countTime()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nTimer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Timer.kt\nkotlin/concurrent/TimersKt$timerTask$1\n+ 2 MyApplication.kt\ncom/ltwoo/estep/app/MyApplication\n*L\n1#1,147:1\n126#2,2:148\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004\u00b8\u0006\u0000"
  }
  d2 = {
    "kotlin/concurrent/TimersKt$timerTask$1",
    "Ljava/util/TimerTask;",
    "run",
    "",
    "kotlin-stdlib"
  }
  k = 1
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 146
    invoke-direct { p0 }, Ljava/util/TimerTask;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .line 147
    move-object v0, p0
    check-cast v0, Ljava/util/TimerTask;
  .line 148
    sget-object v0, Lcom/ltwoo/estep/AppConfig;->INSTANCE:Lcom/ltwoo/estep/AppConfig;
    sget-object v1, Lcom/ltwoo/estep/AppConfig;->INSTANCE:Lcom/ltwoo/estep/AppConfig;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/AppConfig;->getSysTime()J
    move-result-wide v1
    const/16 v3, 1000
    int-to-long v3, v3
    add-long/2addr v1, v3
    invoke-virtual { v0, v1, v2 }, Lcom/ltwoo/estep/AppConfig;->setSysTime(J)V
    return-void
.end method
