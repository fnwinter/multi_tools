.class public final Lcom/baidu/trace/api/analysis/StayPointRequest;
.super Lcom/baidu/trace/model/BaseRequest;

.field private a:Ljava/lang/String;

.field private b:J

.field private c:J

.field private d:I

.field private e:I

.field private f:Lcom/baidu/trace/model/ProcessOption;

.field private g:Lcom/baidu/trace/model/CoordType;

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/trace/model/BaseRequest;-><init>()V
    const/16 v0, 600
    iput v0, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->d:I
    const/16 v0, 20
    iput v0, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->e:I
    sget-object v0, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    iput-object v0, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->g:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public constructor <init>(IJ)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    const/16 p1, 600
    iput p1, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->d:I
    const/16 p1, 20
    iput p1, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->e:I
    sget-object p1, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->g:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;)V
  .registers 5
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    const/16 p1, 600
    iput p1, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->d:I
    const/16 p1, 20
    iput p1, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->e:I
    sget-object p1, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->g:Lcom/baidu/trace/model/CoordType;
    iput-object p4, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->a:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;JJIILcom/baidu/trace/model/ProcessOption;Lcom/baidu/trace/model/CoordType;)V
  .registers 13
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    const/16 p1, 600
    iput p1, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->d:I
    const/16 p1, 20
    iput p1, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->e:I
    sget-object p1, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    iput-object p4, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->a:Ljava/lang/String;
    iput-wide p5, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->b:J
    iput-wide p7, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->c:J
    iput p9, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->d:I
    iput p10, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->e:I
    iput-object p11, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->f:Lcom/baidu/trace/model/ProcessOption;
    iput-object p12, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->g:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;JJILcom/baidu/trace/model/ProcessOption;Lcom/baidu/trace/model/CoordType;)V
  .registers 12
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    const/16 p1, 600
    iput p1, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->d:I
    const/16 p1, 20
    iput p1, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->e:I
    sget-object p1, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    iput-object p4, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->a:Ljava/lang/String;
    iput-wide p5, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->b:J
    iput-wide p7, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->c:J
    iput p9, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->d:I
    iput-object p10, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->f:Lcom/baidu/trace/model/ProcessOption;
    iput-object p11, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->g:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public final getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->g:Lcom/baidu/trace/model/CoordType;
    return-object v0
.end method

.method public final getEndTime()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->c:J
    return-wide v0
.end method

.method public final getEntityName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->a:Ljava/lang/String;
    return-object v0
.end method

.method public final getProcessOption()Lcom/baidu/trace/model/ProcessOption;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->f:Lcom/baidu/trace/model/ProcessOption;
    return-object v0
.end method

.method public final getStartTime()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->b:J
    return-wide v0
.end method

.method public final getStayRadius()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->e:I
    return v0
.end method

.method public final getStayTime()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->d:I
    return v0
.end method

.method public final setCoordTypeOutput(Lcom/baidu/trace/model/CoordType;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->g:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public final setEndTime(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->c:J
    return-void
.end method

.method public final setEntityName(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->a:Ljava/lang/String;
    return-void
.end method

.method public final setProcessOption(Lcom/baidu/trace/model/ProcessOption;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->f:Lcom/baidu/trace/model/ProcessOption;
    return-void
.end method

.method public final setStartTime(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->b:J
    return-void
.end method

.method public final setStayRadius(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->e:I
    return-void
.end method

.method public final setStayTime(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->d:I
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 5
    new-instance v0, Ljava/lang/StringBuffer;
    const-string v1, "StayPointRequest{tag="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->tag:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    const-string v1, ", serviceId="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-wide v2, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->serviceId:J
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;
    const-string v1, ", entityName='"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->a:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    const-string v2, "', startTime="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-wide v1, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->b:J
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;
    const-string v1, ", endTime="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-wide v2, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->c:J
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;
    const-string v1, ", stayTime="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget v2, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->d:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    const-string v1, ", stayRadius="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget v2, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->e:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    const-string v1, ", processOption="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->f:Lcom/baidu/trace/model/ProcessOption;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;
    const-string v1, ", coordTypeOutput="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;->g:Lcom/baidu/trace/model/CoordType;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;
    const/16 v1, 125
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
