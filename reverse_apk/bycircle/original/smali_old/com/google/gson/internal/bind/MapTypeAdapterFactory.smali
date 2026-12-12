.class public final Lcom/google/gson/internal/bind/MapTypeAdapterFactory;
.super Ljava/lang/Object;
.implements Lcom/google/gson/TypeAdapterFactory;
.source "MapTypeAdapterFactory.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/gson/internal/bind/MapTypeAdapterFactory$Adapter;
  }
.end annotation

.field final complexMapKeySerialization:Z

.field private final constructorConstructor:Lcom/google/gson/internal/ConstructorConstructor;

.method public constructor <init>(Lcom/google/gson/internal/ConstructorConstructor;Z)V
  .registers 3
  .line 120
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 121
    iput-object p1, p0, Lcom/google/gson/internal/bind/MapTypeAdapterFactory;->constructorConstructor:Lcom/google/gson/internal/ConstructorConstructor;
  .line 122
    iput-boolean p2, p0, Lcom/google/gson/internal/bind/MapTypeAdapterFactory;->complexMapKeySerialization:Z
    return-void
.end method

.method private getKeyAdapter(Lcom/google/gson/Gson;Ljava/lang/reflect/Type;)Lcom/google/gson/TypeAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/Gson;",
      "Ljava/lang/reflect/Type;",
      ")",
      "Lcom/google/gson/TypeAdapter<",
      "*>;"
    }
  .end annotation
  .registers 4
  .line 149
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    if-eq p2, v0, :L1
    const-class v0, Ljava/lang/Boolean;
    if-ne p2, v0, :L0
    goto :L1
  :L0
  .line 151
    invoke-static { p2 }, Lcom/google/gson/reflect/TypeToken;->get(Ljava/lang/reflect/Type;)Lcom/google/gson/reflect/TypeToken;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/google/gson/Gson;->getAdapter(Lcom/google/gson/reflect/TypeToken;)Lcom/google/gson/TypeAdapter;
    move-result-object p1
    goto :L2
  :L1
  .line 150
    sget-object p1, Lcom/google/gson/internal/bind/TypeAdapters;->BOOLEAN_AS_STRING:Lcom/google/gson/TypeAdapter;
  :L2
    return-object p1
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
  .registers 14
  .line 127
    invoke-virtual { p2 }, Lcom/google/gson/reflect/TypeToken;->getType()Ljava/lang/reflect/Type;
    move-result-object v0
  .line 129
    invoke-virtual { p2 }, Lcom/google/gson/reflect/TypeToken;->getRawType()Ljava/lang/Class;
    move-result-object v1
  .line 130
    const-class v2, Ljava/util/Map;
    invoke-virtual { v2, v1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v2
    if-nez v2, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 134
    invoke-static { v0, v1 }, Lcom/google/gson/internal/$Gson$Types;->getMapKeyAndValueTypes(Ljava/lang/reflect/Type;Ljava/lang/Class;)[Ljava/lang/reflect/Type;
    move-result-object v0
    const/4 v1, 0
  .line 135
    aget-object v2, v0, v1
    invoke-direct { p0, p1, v2 }, Lcom/google/gson/internal/bind/MapTypeAdapterFactory;->getKeyAdapter(Lcom/google/gson/Gson;Ljava/lang/reflect/Type;)Lcom/google/gson/TypeAdapter;
    move-result-object v7
    const/4 v2, 1
  .line 136
    aget-object v3, v0, v2
    invoke-static { v3 }, Lcom/google/gson/reflect/TypeToken;->get(Ljava/lang/reflect/Type;)Lcom/google/gson/reflect/TypeToken;
    move-result-object v3
    invoke-virtual { p1, v3 }, Lcom/google/gson/Gson;->getAdapter(Lcom/google/gson/reflect/TypeToken;)Lcom/google/gson/TypeAdapter;
    move-result-object v9
  .line 137
    iget-object v3, p0, Lcom/google/gson/internal/bind/MapTypeAdapterFactory;->constructorConstructor:Lcom/google/gson/internal/ConstructorConstructor;
    invoke-virtual { v3, p2 }, Lcom/google/gson/internal/ConstructorConstructor;->get(Lcom/google/gson/reflect/TypeToken;)Lcom/google/gson/internal/ObjectConstructor;
    move-result-object v10
  .line 141
    new-instance p2, Lcom/google/gson/internal/bind/MapTypeAdapterFactory$Adapter;
    aget-object v6, v0, v1
    aget-object v8, v0, v2
    move-object v3, p2
    move-object v4, p0
    move-object v5, p1
    invoke-direct/range { v3 .. v10 }, Lcom/google/gson/internal/bind/MapTypeAdapterFactory$Adapter;-><init>(Lcom/google/gson/internal/bind/MapTypeAdapterFactory;Lcom/google/gson/Gson;Ljava/lang/reflect/Type;Lcom/google/gson/TypeAdapter;Ljava/lang/reflect/Type;Lcom/google/gson/TypeAdapter;Lcom/google/gson/internal/ObjectConstructor;)V
    return-object p2
.end method
