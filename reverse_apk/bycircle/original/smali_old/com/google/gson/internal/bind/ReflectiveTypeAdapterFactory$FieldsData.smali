.class Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;
.super Ljava/lang/Object;
.source "ReflectiveTypeAdapterFactory.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "FieldsData"
.end annotation

.field public final static EMPTY:Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;

.field public final deserializedFields:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;",
      ">;"
    }
  .end annotation
.end field

.field public final serializedFields:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 3
  .line 285
    new-instance v0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;
  .line 287
    invoke-static { }, Ljava/util/Collections;->emptyMap()Ljava/util/Map;
    move-result-object v1
    invoke-static { }, Ljava/util/Collections;->emptyList()Ljava/util/List;
    move-result-object v2
    invoke-direct { v0, v1, v2 }, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;-><init>(Ljava/util/Map;Ljava/util/List;)V
    sput-object v0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;->EMPTY:Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;
    return-void
.end method

.method public constructor <init>(Ljava/util/Map;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;",
      ">;",
      "Ljava/util/List<",
      "Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 295
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 296
    iput-object p1, p0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;->deserializedFields:Ljava/util/Map;
  .line 297
    iput-object p2, p0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;->serializedFields:Ljava/util/List;
    return-void
.end method
