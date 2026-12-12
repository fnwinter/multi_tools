.class public Lcom/aigestudio/wheelpicker/model/Province;
.super Ljava/lang/Object;
.implements Ljava/io/Serializable;
.source "Province.java"

.field public city:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/aigestudio/wheelpicker/model/City;",
      ">;"
    }
  .end annotation
.end field

.field public name:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getCity()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/aigestudio/wheelpicker/model/City;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 23
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/model/Province;->city:Ljava/util/List;
    return-object v0
.end method

.method public getName()Ljava/lang/String;
  .registers 2
  .line 15
    iget-object v0, p0, Lcom/aigestudio/wheelpicker/model/Province;->name:Ljava/lang/String;
    return-object v0
.end method

.method public setCity(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/aigestudio/wheelpicker/model/City;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 27
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/model/Province;->city:Ljava/util/List;
    return-void
.end method

.method public setName(Ljava/lang/String;)V
  .registers 2
  .line 19
    iput-object p1, p0, Lcom/aigestudio/wheelpicker/model/Province;->name:Ljava/lang/String;
    return-void
.end method
