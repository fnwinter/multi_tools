.class public Lcom/baidu/trace/model/BaseRequest;
.super Ljava/lang/Object;

.field private a:Z

.field public serviceId:J

.field public tag:I

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/baidu/trace/model/BaseRequest;->a:Z
    return-void
.end method

.method public constructor <init>(IJ)V
  .registers 5
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/baidu/trace/model/BaseRequest;->a:Z
    iput p1, p0, Lcom/baidu/trace/model/BaseRequest;->tag:I
    iput-wide p2, p0, Lcom/baidu/trace/model/BaseRequest;->serviceId:J
    return-void
.end method

.method public cancel()V
  .registers 2
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/baidu/trace/model/BaseRequest;->a:Z
    return-void
.end method

.method public getServiceId()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/model/BaseRequest;->serviceId:J
    return-wide v0
.end method

.method public getTag()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/model/BaseRequest;->tag:I
    return v0
.end method

.method public isCanceled()Z
  .registers 2
    iget-boolean v0, p0, Lcom/baidu/trace/model/BaseRequest;->a:Z
    return v0
.end method

.method public setServiceId(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/model/BaseRequest;->serviceId:J
    return-void
.end method

.method public setTag(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/model/BaseRequest;->tag:I
    return-void
.end method
