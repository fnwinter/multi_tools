.class public Lcom/baidu/trace/api/entity/LocRequest;
.super Lcom/baidu/trace/model/BaseRequest;

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/model/BaseRequest;-><init>()V
    return-void
.end method

.method public constructor <init>(IJ)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    return-void
.end method

.method public constructor <init>(J)V
  .registers 3
    invoke-direct { p0 }, Lcom/baidu/trace/model/BaseRequest;-><init>()V
    iput-wide p1, p0, Lcom/baidu/trace/api/entity/LocRequest;->serviceId:J
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 5
    new-instance v0, Ljava/lang/StringBuffer;
    const-string v1, "LocRequest{tag="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/baidu/trace/api/entity/LocRequest;->tag:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    const-string v1, "serviceId="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-wide v2, p0, Lcom/baidu/trace/api/entity/LocRequest;->serviceId:J
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;
    const/16 v1, 125
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
