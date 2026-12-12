.class public Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
.super Ljava/lang/Exception;
.source "NTLMEngineImpl.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidubce/auth/NTLMEngineImpl;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "NTLMEngineException"
.end annotation

.method public constructor <init>(Ljava/lang/String;)V
  .registers 2
  .line 67
    invoke-direct { p0, p1 }, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
  .registers 3
  .line 71
    invoke-direct { p0, p1, p2 }, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    return-void
.end method
