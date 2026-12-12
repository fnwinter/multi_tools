.class public Lcom/baidu/trace/api/track/AddPointsResponse;
.super Lcom/baidu/trace/model/BaseResponse;

.field private a:I

.field private b:Lcom/baidu/trace/api/track/FailInfo;

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/model/BaseResponse;-><init>()V
    return-void
.end method

.method public constructor <init>(I)V
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/trace/model/BaseResponse;-><init>()V
    iput p1, p0, Lcom/baidu/trace/api/track/AddPointsResponse;->tag:I
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseResponse;-><init>(IILjava/lang/String;)V
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;ILcom/baidu/trace/api/track/FailInfo;)V
  .registers 6
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseResponse;-><init>(IILjava/lang/String;)V
    iput p4, p0, Lcom/baidu/trace/api/track/AddPointsResponse;->a:I
    iput-object p5, p0, Lcom/baidu/trace/api/track/AddPointsResponse;->b:Lcom/baidu/trace/api/track/FailInfo;
    return-void
.end method

.method public getFailInfo()Lcom/baidu/trace/api/track/FailInfo;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/AddPointsResponse;->b:Lcom/baidu/trace/api/track/FailInfo;
    return-object v0
.end method

.method public getSuccessNum()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/track/AddPointsResponse;->a:I
    return v0
.end method

.method public setFailInfo(Lcom/baidu/trace/api/track/FailInfo;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/AddPointsResponse;->b:Lcom/baidu/trace/api/track/FailInfo;
    return-void
.end method

.method public setSuccessNum(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/track/AddPointsResponse;->a:I
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 4
    new-instance v0, Ljava/lang/StringBuffer;
    const-string v1, "AddPointsResponse{tag="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/baidu/trace/api/track/AddPointsResponse;->tag:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    const-string v1, ", status="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget v2, p0, Lcom/baidu/trace/api/track/AddPointsResponse;->status:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    const-string v1, ", message="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/api/track/AddPointsResponse;->message:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    const-string v2, "', successNum="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget v1, p0, Lcom/baidu/trace/api/track/AddPointsResponse;->a:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    const-string v1, ", failInfo="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/api/track/AddPointsResponse;->b:Lcom/baidu/trace/api/track/FailInfo;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;
    const/16 v1, 125
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
