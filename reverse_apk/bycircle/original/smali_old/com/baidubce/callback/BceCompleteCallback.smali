.class public interface abstract Lcom/baidubce/callback/BceCompleteCallback;
.super Ljava/lang/Object;
.source "BceCompleteCallback.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.method public abstract onFailure(Lcom/baidubce/BceClientException;Lcom/baidubce/BceServiceException;)V
.end method

.method public abstract onSuccess(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
.end method
