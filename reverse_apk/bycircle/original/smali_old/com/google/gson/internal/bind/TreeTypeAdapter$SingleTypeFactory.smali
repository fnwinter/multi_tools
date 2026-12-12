.class final Lcom/google/gson/internal/bind/TreeTypeAdapter$SingleTypeFactory;
.super Ljava/lang/Object;
.implements Lcom/google/gson/TypeAdapterFactory;
.source "TreeTypeAdapter.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/internal/bind/TreeTypeAdapter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "SingleTypeFactory"
.end annotation

.field private final deserializer:Lcom/google/gson/JsonDeserializer;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/gson/JsonDeserializer<",
      "*>;"
    }
  .end annotation
.end field

.field private final exactType:Lcom/google/gson/reflect/TypeToken;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/gson/reflect/TypeToken<",
      "*>;"
    }
  .end annotation
.end field

.field private final hierarchyType:Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
.end field

.field private final matchRawType:Z

.field private final serializer:Lcom/google/gson/JsonSerializer;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/gson/JsonSerializer<",
      "*>;"
    }
  .end annotation
.end field

.method constructor <init>(Ljava/lang/Object;Lcom/google/gson/reflect/TypeToken;ZLjava/lang/Class;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Object;",
      "Lcom/google/gson/reflect/TypeToken<",
      "*>;Z",
      "Ljava/lang/Class<",
      "*>;)V"
    }
  .end annotation
  .registers 8
  .line 160
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 161
    instance-of v0, p1, Lcom/google/gson/JsonSerializer;
    const/4 v1, 0
    if-eqz v0, :L0
    move-object v0, p1
    check-cast v0, Lcom/google/gson/JsonSerializer;
    goto :L1
  :L0
    move-object v0, v1
  :L1
    iput-object v0, p0, Lcom/google/gson/internal/bind/TreeTypeAdapter$SingleTypeFactory;->serializer:Lcom/google/gson/JsonSerializer;
  .line 163
    instance-of v2, p1, Lcom/google/gson/JsonDeserializer;
    if-eqz v2, :L2
    move-object v1, p1
    check-cast v1, Lcom/google/gson/JsonDeserializer;
  :L2
    iput-object v1, p0, Lcom/google/gson/internal/bind/TreeTypeAdapter$SingleTypeFactory;->deserializer:Lcom/google/gson/JsonDeserializer;
    if-nez v0, :L4
    if-eqz v1, :L3
    goto :L4
  :L3
    const/4 p1, 0
    goto :L5
  :L4
    const/4 p1, 1
  :L5
  .line 164
    invoke-static { p1 }, Lcom/google/gson/internal/$Gson$Preconditions;->checkArgument(Z)V
  .line 165
    iput-object p2, p0, Lcom/google/gson/internal/bind/TreeTypeAdapter$SingleTypeFactory;->exactType:Lcom/google/gson/reflect/TypeToken;
  .line 166
    iput-boolean p3, p0, Lcom/google/gson/internal/bind/TreeTypeAdapter$SingleTypeFactory;->matchRawType:Z
  .line 167
    iput-object p4, p0, Lcom/google/gson/internal/bind/TreeTypeAdapter$SingleTypeFactory;->hierarchyType:Ljava/lang/Class;
    return-void
.end method

.method public create(Lcom/google/gson/Gson;Lcom/google/gson/reflect/TypeToken;)Lcom/google/gson/TypeAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/google/gson/Gson;",
      "Lcom/google/gson/reflect/TypeToken<",
      "TT;>;)",
      "Lcom/google/gson/TypeAdapter<",
      "TT;>;"
    }
  .end annotation
  .registers 10
  .line 174
    iget-object v0, p0, Lcom/google/gson/internal/bind/TreeTypeAdapter$SingleTypeFactory;->exactType:Lcom/google/gson/reflect/TypeToken;
    if-eqz v0, :L2
  .line 175
    invoke-virtual { v0, p2 }, Lcom/google/gson/reflect/TypeToken;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
    iget-boolean v0, p0, Lcom/google/gson/internal/bind/TreeTypeAdapter$SingleTypeFactory;->matchRawType:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/gson/internal/bind/TreeTypeAdapter$SingleTypeFactory;->exactType:Lcom/google/gson/reflect/TypeToken;
    invoke-virtual { v0 }, Lcom/google/gson/reflect/TypeToken;->getType()Ljava/lang/reflect/Type;
    move-result-object v0
    invoke-virtual { p2 }, Lcom/google/gson/reflect/TypeToken;->getRawType()Ljava/lang/Class;
    move-result-object v1
    if-ne v0, v1, :L0
    goto :L1
  :L0
    const/4 v0, 0
    goto :L3
  :L1
    const/4 v0, 1
    goto :L3
  :L2
  .line 176
    iget-object v0, p0, Lcom/google/gson/internal/bind/TreeTypeAdapter$SingleTypeFactory;->hierarchyType:Ljava/lang/Class;
    invoke-virtual { p2 }, Lcom/google/gson/reflect/TypeToken;->getRawType()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v0
  :L3
    if-eqz v0, :L4
  .line 178
    new-instance v0, Lcom/google/gson/internal/bind/TreeTypeAdapter;
    iget-object v2, p0, Lcom/google/gson/internal/bind/TreeTypeAdapter$SingleTypeFactory;->serializer:Lcom/google/gson/JsonSerializer;
    iget-object v3, p0, Lcom/google/gson/internal/bind/TreeTypeAdapter$SingleTypeFactory;->deserializer:Lcom/google/gson/JsonDeserializer;
    move-object v1, v0
    move-object v4, p1
    move-object v5, p2
    move-object v6, p0
    invoke-direct/range { v1 .. v6 }, Lcom/google/gson/internal/bind/TreeTypeAdapter;-><init>(Lcom/google/gson/JsonSerializer;Lcom/google/gson/JsonDeserializer;Lcom/google/gson/Gson;Lcom/google/gson/reflect/TypeToken;Lcom/google/gson/TypeAdapterFactory;)V
    goto :L5
  :L4
    const/4 v0, 0
  :L5
    return-object v0
.end method
