.class Lcom/blankj/utilcode/util/ThreadUtils$UtilsThreadFactory$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Thread$UncaughtExceptionHandler;
.source "ThreadUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/blankj/utilcode/util/ThreadUtils$UtilsThreadFactory;->newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/blankj/utilcode/util/ThreadUtils$UtilsThreadFactory;

.method constructor <init>(Lcom/blankj/utilcode/util/ThreadUtils$UtilsThreadFactory;)V
  .registers 2
  .line 1143
    iput-object p1, p0, Lcom/blankj/utilcode/util/ThreadUtils$UtilsThreadFactory$2;->this$0:Lcom/blankj/utilcode/util/ThreadUtils$UtilsThreadFactory;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
  .registers 3
  .line 1146
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;
    invoke-virtual { p1, p2 }, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V
    return-void
.end method
