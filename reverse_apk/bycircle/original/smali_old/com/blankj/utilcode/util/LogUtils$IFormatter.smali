.class public abstract Lcom/blankj/utilcode/util/LogUtils$IFormatter;
.super Ljava/lang/Object;
.source "LogUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/LogUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "IFormatter"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 887
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public abstract format(Ljava/lang/Object;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)",
      "Ljava/lang/String;"
    }
  .end annotation
.end method
