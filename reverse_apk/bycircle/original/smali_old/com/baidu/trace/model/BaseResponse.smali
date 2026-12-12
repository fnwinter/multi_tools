.class public Lcom/baidu/trace/model/BaseResponse;
.super Ljava/lang/Object;

.field public message:Ljava/lang/String;

.field public status:I

.field public tag:I

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
  .registers 4
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput p1, p0, Lcom/baidu/trace/model/BaseResponse;->tag:I
    iput p2, p0, Lcom/baidu/trace/model/BaseResponse;->status:I
    iput-object p3, p0, Lcom/baidu/trace/model/BaseResponse;->message:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
  .registers 3
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput p1, p0, Lcom/baidu/trace/model/BaseResponse;->status:I
    iput-object p2, p0, Lcom/baidu/trace/model/BaseResponse;->message:Ljava/lang/String;
    return-void
.end method

.method public getMessage()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/model/BaseResponse;->message:Ljava/lang/String;
    return-object v0
.end method

.method public getStatus()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/model/BaseResponse;->status:I
    return v0
.end method

.method public getTag()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/model/BaseResponse;->tag:I
    return v0
.end method

.method public setMessage(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/model/BaseResponse;->message:Ljava/lang/String;
    return-void
.end method

.method public setStatus(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/model/BaseResponse;->status:I
    return-void
.end method

.method public setTag(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/model/BaseResponse;->tag:I
    return-void
.end method
