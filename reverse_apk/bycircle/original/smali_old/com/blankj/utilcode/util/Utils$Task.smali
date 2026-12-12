.class public abstract Lcom/blankj/utilcode/util/Utils$Task;
.super Lcom/blankj/utilcode/util/ThreadUtils$SimpleTask;
.source "Utils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/Utils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "Task"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<Result:",
    "Ljava/lang/Object;",
    ">",
    "Lcom/blankj/utilcode/util/ThreadUtils$SimpleTask<",
    "TResult;>;"
  }
.end annotation

.field private mConsumer:Lcom/blankj/utilcode/util/Utils$Consumer;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/blankj/utilcode/util/Utils$Consumer<",
      "TResult;>;"
    }
  .end annotation
.end field

.method public constructor <init>(Lcom/blankj/utilcode/util/Utils$Consumer;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/blankj/utilcode/util/Utils$Consumer<",
      "TResult;>;)V"
    }
  .end annotation
  .registers 2
  .line 85
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ThreadUtils$SimpleTask;-><init>()V
  .line 86
    iput-object p1, p0, Lcom/blankj/utilcode/util/Utils$Task;->mConsumer:Lcom/blankj/utilcode/util/Utils$Consumer;
    return-void
.end method

.method public onSuccess(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TResult;)V"
    }
  .end annotation
  .registers 3
  .line 91
    iget-object v0, p0, Lcom/blankj/utilcode/util/Utils$Task;->mConsumer:Lcom/blankj/utilcode/util/Utils$Consumer;
    if-eqz v0, :L0
  .line 92
    invoke-interface { v0, p1 }, Lcom/blankj/utilcode/util/Utils$Consumer;->accept(Ljava/lang/Object;)V
  :L0
    return-void
.end method
