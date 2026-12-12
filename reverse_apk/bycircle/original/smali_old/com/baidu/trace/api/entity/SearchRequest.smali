.class public final Lcom/baidu/trace/api/entity/SearchRequest;
.super Lcom/baidu/trace/api/entity/CommonRequest;

.field private f:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/api/entity/CommonRequest;-><init>()V
    return-void
.end method

.method public constructor <init>(IJ)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/api/entity/CommonRequest;-><init>(IJ)V
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;Lcom/baidu/trace/api/entity/FilterCondition;Lcom/baidu/trace/api/entity/SortBy;Lcom/baidu/trace/model/CoordType;II)V
  .registers 19
    move-object v0, p0
    move v1, p1
    move-wide v2, p2
    move-object v4, p5
    move-object v5, p6
    move-object/from16 v6, p7
    move/from16 v7, p8
    move/from16 v8, p9
    invoke-direct/range { v0 .. v8 }, Lcom/baidu/trace/api/entity/CommonRequest;-><init>(IJLcom/baidu/trace/api/entity/FilterCondition;Lcom/baidu/trace/api/entity/SortBy;Lcom/baidu/trace/model/CoordType;II)V
    move-object v1, p4
    iput-object v1, v0, Lcom/baidu/trace/api/entity/SearchRequest;->f:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;Lcom/baidu/trace/api/entity/FilterCondition;Lcom/baidu/trace/model/CoordType;II)V
  .registers 17
    move-object v0, p0
    move v1, p1
    move-wide v2, p2
    move-object v4, p5
    move-object v5, p6
    move v6, p7
    move/from16 v7, p8
    invoke-direct/range { v0 .. v7 }, Lcom/baidu/trace/api/entity/CommonRequest;-><init>(IJLcom/baidu/trace/api/entity/FilterCondition;Lcom/baidu/trace/model/CoordType;II)V
    move-object v1, p4
    iput-object v1, v0, Lcom/baidu/trace/api/entity/SearchRequest;->f:Ljava/lang/String;
    return-void
.end method

.method public final getKeyword()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/entity/SearchRequest;->f:Ljava/lang/String;
    return-object v0
.end method

.method public final setKeyword(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/entity/SearchRequest;->f:Ljava/lang/String;
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 5
    new-instance v0, Ljava/lang/StringBuffer;
    const-string v1, "SearchRequest{tag='"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/baidu/trace/api/entity/SearchRequest;->tag:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    const-string v1, ", serviceId='"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-wide v2, p0, Lcom/baidu/trace/api/entity/SearchRequest;->serviceId:J
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;
    const-string v1, ", keyword='"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/api/entity/SearchRequest;->f:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    const-string v2, "', filterCondition="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-object v1, p0, Lcom/baidu/trace/api/entity/SearchRequest;->a:Lcom/baidu/trace/api/entity/FilterCondition;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;
    const-string v1, ", sortBy="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/api/entity/SearchRequest;->b:Lcom/baidu/trace/api/entity/SortBy;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;
    const-string v1, ", coordTypeOutput="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/api/entity/SearchRequest;->c:Lcom/baidu/trace/model/CoordType;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;
    const-string v1, ", pageIndex="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget v2, p0, Lcom/baidu/trace/api/entity/SearchRequest;->d:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    const-string v1, ", pageSize="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget v2, p0, Lcom/baidu/trace/api/entity/SearchRequest;->e:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    const/16 v1, 125
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
