.class public final Lcom/baidu/trace/api/entity/DistrictSearchResponse;
.super Lcom/baidu/trace/api/entity/CommonResponse;

.field private d:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/api/entity/CommonResponse;-><init>()V
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/api/entity/CommonResponse;-><init>(IILjava/lang/String;)V
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;IILjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II",
      "Ljava/lang/String;",
      "II",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/entity/EntityInfo;",
      ">;)V"
    }
  .end annotation
  .registers 7
    invoke-direct/range { p0 .. p6 }, Lcom/baidu/trace/api/entity/CommonResponse;-><init>(IILjava/lang/String;IILjava/util/List;)V
    return-void
.end method

.method public final getDistrictList()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/entity/DistrictSearchResponse;->d:Ljava/util/List;
    return-object v0
.end method

.method public final setDistrictList(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/entity/DistrictSearchResponse;->d:Ljava/util/List;
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 4
    new-instance v0, Ljava/lang/StringBuffer;
    const-string v1, "DistrictSearchResponse{tag="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/baidu/trace/api/entity/DistrictSearchResponse;->tag:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    const-string v1, ", status="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget v2, p0, Lcom/baidu/trace/api/entity/DistrictSearchResponse;->status:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    const-string v1, ", message='"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/api/entity/DistrictSearchResponse;->message:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    const-string v2, "', total="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget v1, p0, Lcom/baidu/trace/api/entity/DistrictSearchResponse;->a:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    const-string v1, ", size="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget v2, p0, Lcom/baidu/trace/api/entity/DistrictSearchResponse;->b:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    const-string v1, ", entities="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/api/entity/DistrictSearchResponse;->c:Ljava/util/List;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;
    const-string v1, ", districtList="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/api/entity/DistrictSearchResponse;->d:Ljava/util/List;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;
    const/16 v1, 125
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
