.class public Lcom/baidu/trace/api/track/FailInfo$InternalError;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/api/track/FailInfo;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1
  name = "InternalError"
.end annotation

.field a:Ljava/lang/String;

.field b:Lcom/baidu/trace/api/track/TrackPoint;

.method public constructor <init>(Lcom/baidu/trace/api/track/FailInfo;)V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Lcom/baidu/trace/api/track/FailInfo;Ljava/lang/String;Lcom/baidu/trace/api/track/TrackPoint;)V
  .registers 4
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p2, p0, Lcom/baidu/trace/api/track/FailInfo$InternalError;->a:Ljava/lang/String;
    iput-object p3, p0, Lcom/baidu/trace/api/track/FailInfo$InternalError;->b:Lcom/baidu/trace/api/track/TrackPoint;
    return-void
.end method

.method public getEntityName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/FailInfo$InternalError;->a:Ljava/lang/String;
    return-object v0
.end method

.method public getTrackPoint()Lcom/baidu/trace/api/track/TrackPoint;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/FailInfo$InternalError;->b:Lcom/baidu/trace/api/track/TrackPoint;
    return-object v0
.end method

.method public setEntityName(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/FailInfo$InternalError;->a:Ljava/lang/String;
    return-void
.end method

.method public setTrackPoint(Lcom/baidu/trace/api/track/TrackPoint;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/FailInfo$InternalError;->b:Lcom/baidu/trace/api/track/TrackPoint;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 4
    new-instance v0, Ljava/lang/StringBuffer;
    const-string v1, "InternalError{entityName='"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/baidu/trace/api/track/FailInfo$InternalError;->a:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    const-string v2, "', trackPoint="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-object v1, p0, Lcom/baidu/trace/api/track/FailInfo$InternalError;->b:Lcom/baidu/trace/api/track/TrackPoint;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;
    const/16 v1, 125
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
