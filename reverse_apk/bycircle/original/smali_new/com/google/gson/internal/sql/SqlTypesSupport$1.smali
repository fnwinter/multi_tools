.class Lcom/google/gson/internal/sql/SqlTypesSupport$1;
.super Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;
.source "SqlTypesSupport.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/internal/sql/SqlTypesSupport;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType<",
    "Ljava/sql/Date;",
    ">;"
  }
.end annotation

.method constructor <init>(Ljava/lang/Class;)V
  .registers 2
  .line 57
    invoke-direct { p0, p1 }, Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;-><init>(Ljava/lang/Class;)V
    return-void
.end method

.method protected deserialize(Ljava/util/Date;)Ljava/sql/Date;
  .registers 5
  .line 60
    new-instance v0, Ljava/sql/Date;
    invoke-virtual { p1 }, Ljava/util/Date;->getTime()J
    move-result-wide v1
    invoke-direct { v0, v1, v2 }, Ljava/sql/Date;-><init>(J)V
    return-object v0
.end method

.method protected bridge synthetic deserialize(Ljava/util/Date;)Ljava/util/Date;
  .registers 2
  .line 57
    invoke-virtual { p0, p1 }, Lcom/google/gson/internal/sql/SqlTypesSupport$1;->deserialize(Ljava/util/Date;)Ljava/sql/Date;
    move-result-object p1
    return-object p1
.end method
