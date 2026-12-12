.class final Lcom/google/gson/internal/bind/TypeAdapters$EnumTypeAdapter;
.super Lcom/google/gson/TypeAdapter;
.source "TypeAdapters.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/internal/bind/TypeAdapters;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "EnumTypeAdapter"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Enum<",
    "TT;>;>",
    "Lcom/google/gson/TypeAdapter<",
    "TT;>;"
  }
.end annotation

.field private final constantToName:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "TT;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private final nameToConstant:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "TT;>;"
    }
  .end annotation
.end field

.field private final stringToConstant:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "TT;>;"
    }
  .end annotation
.end field

.method public constructor <init>(Ljava/lang/Class;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "TT;>;)V"
    }
  .end annotation
  .catch Ljava/lang/IllegalAccessException; { :L0 .. :L4 } :L6
  .registers 13
  .line 961
    invoke-direct { p0 }, Lcom/google/gson/TypeAdapter;-><init>()V
  .line 957
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/google/gson/internal/bind/TypeAdapters$EnumTypeAdapter;->nameToConstant:Ljava/util/Map;
  .line 958
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/google/gson/internal/bind/TypeAdapters$EnumTypeAdapter;->stringToConstant:Ljava/util/Map;
  .line 959
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/google/gson/internal/bind/TypeAdapters$EnumTypeAdapter;->constantToName:Ljava/util/Map;
  :L0
  .line 968
    new-instance v0, Lcom/google/gson/internal/bind/TypeAdapters$EnumTypeAdapter$1;
    invoke-direct { v0, p0, p1 }, Lcom/google/gson/internal/bind/TypeAdapters$EnumTypeAdapter$1;-><init>(Lcom/google/gson/internal/bind/TypeAdapters$EnumTypeAdapter;Ljava/lang/Class;)V
  .line 969
    invoke-static { v0 }, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, [Ljava/lang/reflect/Field;
  .line 986
    array-length v0, p1
    const/4 v1, 0
    move v2, v1
  :L1
    if-ge v2, v0, :L5
    aget-object v3, p1, v2
    const/4 v4, 0
  .line 988
    invoke-virtual { v3, v4 }, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/Enum;
  .line 989
    invoke-virtual { v4 }, Ljava/lang/Enum;->name()Ljava/lang/String;
    move-result-object v5
  .line 990
    invoke-virtual { v4 }, Ljava/lang/Enum;->toString()Ljava/lang/String;
    move-result-object v6
  .line 992
    const-class v7, Lcom/google/gson/annotations/SerializedName;
    invoke-virtual { v3, v7 }, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;
    move-result-object v3
    check-cast v3, Lcom/google/gson/annotations/SerializedName;
    if-eqz v3, :L3
  .line 994
    invoke-interface { v3 }, Lcom/google/gson/annotations/SerializedName;->value()Ljava/lang/String;
    move-result-object v5
  .line 995
    invoke-interface { v3 }, Lcom/google/gson/annotations/SerializedName;->alternate()[Ljava/lang/String;
    move-result-object v3
    array-length v7, v3
    move v8, v1
  :L2
    if-ge v8, v7, :L3
    aget-object v9, v3, v8
  .line 996
    iget-object v10, p0, Lcom/google/gson/internal/bind/TypeAdapters$EnumTypeAdapter;->nameToConstant:Ljava/util/Map;
    invoke-interface { v10, v9, v4 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    add-int/lit8 v8, v8, 1
    goto :L2
  :L3
  .line 999
    iget-object v3, p0, Lcom/google/gson/internal/bind/TypeAdapters$EnumTypeAdapter;->nameToConstant:Ljava/util/Map;
    invoke-interface { v3, v5, v4 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 1000
    iget-object v3, p0, Lcom/google/gson/internal/bind/TypeAdapters$EnumTypeAdapter;->stringToConstant:Ljava/util/Map;
    invoke-interface { v3, v6, v4 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 1001
    iget-object v3, p0, Lcom/google/gson/internal/bind/TypeAdapters$EnumTypeAdapter;->constantToName:Ljava/util/Map;
    invoke-interface { v3, v4, v5 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L4
    add-int/lit8 v2, v2, 1
    goto :L1
  :L5
    return-void
  :L6
    move-exception p1
  .line 1004
    new-instance v0, Ljava/lang/AssertionError;
    invoke-direct { v0, p1 }, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw v0
.end method

.method public read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Enum;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/stream/JsonReader;",
      ")TT;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 1010
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v0
    sget-object v1, Lcom/google/gson/stream/JsonToken;->NULL:Lcom/google/gson/stream/JsonToken;
    if-ne v0, v1, :L0
  .line 1011
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextNull()V
    const/4 p1, 0
    return-object p1
  :L0
  .line 1014
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;
    move-result-object p1
  .line 1015
    iget-object v0, p0, Lcom/google/gson/internal/bind/TypeAdapters$EnumTypeAdapter;->nameToConstant:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Enum;
    if-nez v0, :L1
  .line 1016
    iget-object v0, p0, Lcom/google/gson/internal/bind/TypeAdapters$EnumTypeAdapter;->stringToConstant:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    move-object v0, p1
    check-cast v0, Ljava/lang/Enum;
  :L1
    return-object v0
.end method

.method public bridge synthetic read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 956
    invoke-virtual { p0, p1 }, Lcom/google/gson/internal/bind/TypeAdapters$EnumTypeAdapter;->read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Enum;
    move-result-object p1
    return-object p1
.end method

.method public write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Enum;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/stream/JsonWriter;",
      "TT;)V"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
    if-nez p2, :L0
    const/4 p2, 0
    goto :L1
  :L0
  .line 1021
    iget-object v0, p0, Lcom/google/gson/internal/bind/TypeAdapters$EnumTypeAdapter;->constantToName:Ljava/util/Map;
    invoke-interface { v0, p2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Ljava/lang/String;
  :L1
    invoke-virtual { p1, p2 }, Lcom/google/gson/stream/JsonWriter;->value(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;
    return-void
.end method

.method public bridge synthetic write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 956
    check-cast p2, Ljava/lang/Enum;
    invoke-virtual { p0, p1, p2 }, Lcom/google/gson/internal/bind/TypeAdapters$EnumTypeAdapter;->write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Enum;)V
    return-void
.end method
