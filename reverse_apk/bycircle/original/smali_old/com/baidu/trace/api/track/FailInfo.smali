.class public Lcom/baidu/trace/api/track/FailInfo;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/trace/api/track/FailInfo$ParamError;,
    Lcom/baidu/trace/api/track/FailInfo$InternalError;
  }
.end annotation

.field private a:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/track/FailInfo$ParamError;",
      ">;"
    }
  .end annotation
.end field

.field private b:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/track/FailInfo$InternalError;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Ljava/util/List;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/track/FailInfo$ParamError;",
      ">;",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/track/FailInfo$InternalError;",
      ">;)V"
    }
  .end annotation
  .registers 3
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/track/FailInfo;->a:Ljava/util/List;
    iput-object p2, p0, Lcom/baidu/trace/api/track/FailInfo;->b:Ljava/util/List;
    return-void
.end method

.method public getInternalErrors()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/track/FailInfo$InternalError;",
      ">;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/FailInfo;->b:Ljava/util/List;
    return-object v0
.end method

.method public getParamErrors()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/track/FailInfo$ParamError;",
      ">;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/FailInfo;->a:Ljava/util/List;
    return-object v0
.end method

.method public setInternalErrors(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/track/FailInfo$InternalError;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/FailInfo;->b:Ljava/util/List;
    return-void
.end method

.method public setParamErrors(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/track/FailInfo$ParamError;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/FailInfo;->a:Ljava/util/List;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 4
    new-instance v0, Ljava/lang/StringBuffer;
    const-string v1, "FailInfo{paramErrors="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/baidu/trace/api/track/FailInfo;->a:Ljava/util/List;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;
    const-string v1, ", internalErrors="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/api/track/FailInfo;->b:Ljava/util/List;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;
    const/16 v1, 125
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
