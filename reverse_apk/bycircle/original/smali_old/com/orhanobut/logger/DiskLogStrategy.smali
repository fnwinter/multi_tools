.class public Lcom/orhanobut/logger/DiskLogStrategy;
.super Ljava/lang/Object;
.implements Lcom/orhanobut/logger/LogStrategy;
.source "DiskLogStrategy.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/orhanobut/logger/DiskLogStrategy$WriteHandler;
  }
.end annotation

.field private final handler:Landroid/os/Handler;

.method public constructor <init>(Landroid/os/Handler;)V
  .registers 2
  .line 19
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 20
    iput-object p1, p0, Lcom/orhanobut/logger/DiskLogStrategy;->handler:Landroid/os/Handler;
    return-void
.end method

.method public log(ILjava/lang/String;Ljava/lang/String;)V
  .registers 4
  .line 25
    iget-object p2, p0, Lcom/orhanobut/logger/DiskLogStrategy;->handler:Landroid/os/Handler;
    invoke-virtual { p2, p1, p3 }, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    move-result-object p1
    invoke-virtual { p2, p1 }, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    return-void
.end method
