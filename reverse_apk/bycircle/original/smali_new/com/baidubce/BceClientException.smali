.class public Lcom/baidubce/BceClientException;
.super Ljava/lang/RuntimeException;
.source "BceClientException.java"

.field private final static serialVersionUID:J = -9085416005820812953L

.method public constructor <init>(Ljava/lang/String;)V
  .registers 2
  .line 36
    invoke-direct { p0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
  .registers 3
  .line 46
    invoke-direct { p0, p1, p2 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    return-void
.end method
