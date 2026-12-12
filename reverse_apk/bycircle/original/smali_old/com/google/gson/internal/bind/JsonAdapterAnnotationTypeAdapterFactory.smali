.class public final Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;
.super Ljava/lang/Object;
.implements Lcom/google/gson/TypeAdapterFactory;
.source "JsonAdapterAnnotationTypeAdapterFactory.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory$DummyTypeAdapterFactory;
  }
.end annotation

.field private final static TREE_TYPE_CLASS_DUMMY_FACTORY:Lcom/google/gson/TypeAdapterFactory;

.field private final static TREE_TYPE_FIELD_DUMMY_FACTORY:Lcom/google/gson/TypeAdapterFactory;

.field private final adapterFactoryMap:Ljava/util/concurrent/ConcurrentMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/concurrent/ConcurrentMap<",
      "Ljava/lang/Class<",
      "*>;",
      "Lcom/google/gson/TypeAdapterFactory;",
      ">;"
    }
  .end annotation
.end field

.field private final constructorConstructor:Lcom/google/gson/internal/ConstructorConstructor;

.method static constructor <clinit>()V
  .registers 2
  .line 46
    new-instance v0, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory$DummyTypeAdapterFactory;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory$DummyTypeAdapterFactory;-><init>(Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory$1;)V
    sput-object v0, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;->TREE_TYPE_CLASS_DUMMY_FACTORY:Lcom/google/gson/TypeAdapterFactory;
  .line 50
    new-instance v0, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory$DummyTypeAdapterFactory;
    invoke-direct { v0, v1 }, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory$DummyTypeAdapterFactory;-><init>(Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory$1;)V
    sput-object v0, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;->TREE_TYPE_FIELD_DUMMY_FACTORY:Lcom/google/gson/TypeAdapterFactory;
    return-void
.end method

.method public constructor <init>(Lcom/google/gson/internal/ConstructorConstructor;)V
  .registers 2
  .line 64
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 65
    iput-object p1, p0, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;->constructorConstructor:Lcom/google/gson/internal/ConstructorConstructor;
  .line 66
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct { p1 }, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    iput-object p1, p0, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;->adapterFactoryMap:Ljava/util/concurrent/ConcurrentMap;
    return-void
.end method

.method private static createAdapter(Lcom/google/gson/internal/ConstructorConstructor;Ljava/lang/Class;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/internal/ConstructorConstructor;",
      "Ljava/lang/Class<",
      "*>;)",
      "Ljava/lang/Object;"
    }
  .end annotation
  .registers 2
  .line 93
    invoke-static { p1 }, Lcom/google/gson/reflect/TypeToken;->get(Ljava/lang/Class;)Lcom/google/gson/reflect/TypeToken;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/gson/internal/ConstructorConstructor;->get(Lcom/google/gson/reflect/TypeToken;)Lcom/google/gson/internal/ObjectConstructor;
    move-result-object p0
    invoke-interface { p0 }, Lcom/google/gson/internal/ObjectConstructor;->construct()Ljava/lang/Object;
    move-result-object p0
    return-object p0
.end method

.method private static getAnnotation(Ljava/lang/Class;)Lcom/google/gson/annotations/JsonAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;)",
      "Lcom/google/gson/annotations/JsonAdapter;"
    }
  .end annotation
  .registers 2
  .line 71
    const-class v0, Lcom/google/gson/annotations/JsonAdapter;
    invoke-virtual { p0, v0 }, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;
    move-result-object p0
    check-cast p0, Lcom/google/gson/annotations/JsonAdapter;
    return-object p0
.end method

.method private putFactoryAndGetCurrent(Ljava/lang/Class;Lcom/google/gson/TypeAdapterFactory;)Lcom/google/gson/TypeAdapterFactory;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;",
      "Lcom/google/gson/TypeAdapterFactory;",
      ")",
      "Lcom/google/gson/TypeAdapterFactory;"
    }
  .end annotation
  .registers 4
  .line 98
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;->adapterFactoryMap:Ljava/util/concurrent/ConcurrentMap;
    invoke-interface { v0, p1, p2 }, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/google/gson/TypeAdapterFactory;
    if-eqz p1, :L0
    move-object p2, p1
  :L0
    return-object p2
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
  .line 78
    invoke-virtual { p2 }, Lcom/google/gson/reflect/TypeToken;->getRawType()Ljava/lang/Class;
    move-result-object v0
  .line 79
    invoke-static { v0 }, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;->getAnnotation(Ljava/lang/Class;)Lcom/google/gson/annotations/JsonAdapter;
    move-result-object v5
    if-nez v5, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 83
    iget-object v2, p0, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;->constructorConstructor:Lcom/google/gson/internal/ConstructorConstructor;
    const/4 v6, 1
    move-object v1, p0
    move-object v3, p1
    move-object v4, p2
  .line 84
    invoke-virtual/range { v1 .. v6 }, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;->getTypeAdapter(Lcom/google/gson/internal/ConstructorConstructor;Lcom/google/gson/Gson;Lcom/google/gson/reflect/TypeToken;Lcom/google/gson/annotations/JsonAdapter;Z)Lcom/google/gson/TypeAdapter;
    move-result-object p1
    return-object p1
.end method

.method getTypeAdapter(Lcom/google/gson/internal/ConstructorConstructor;Lcom/google/gson/Gson;Lcom/google/gson/reflect/TypeToken;Lcom/google/gson/annotations/JsonAdapter;Z)Lcom/google/gson/TypeAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/internal/ConstructorConstructor;",
      "Lcom/google/gson/Gson;",
      "Lcom/google/gson/reflect/TypeToken<",
      "*>;",
      "Lcom/google/gson/annotations/JsonAdapter;",
      "Z)",
      "Lcom/google/gson/TypeAdapter<",
      "*>;"
    }
  .end annotation
  .registers 13
  .line 108
    invoke-interface { p4 }, Lcom/google/gson/annotations/JsonAdapter;->value()Ljava/lang/Class;
    move-result-object v0
    invoke-static { p1, v0 }, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;->createAdapter(Lcom/google/gson/internal/ConstructorConstructor;Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object p1
  .line 111
    invoke-interface { p4 }, Lcom/google/gson/annotations/JsonAdapter;->nullSafe()Z
    move-result v6
  .line 112
    instance-of p4, p1, Lcom/google/gson/TypeAdapter;
    if-eqz p4, :L0
  .line 113
    check-cast p1, Lcom/google/gson/TypeAdapter;
    goto/16 :L11
  :L0
  .line 114
    instance-of p4, p1, Lcom/google/gson/TypeAdapterFactory;
    if-eqz p4, :L2
  .line 115
    check-cast p1, Lcom/google/gson/TypeAdapterFactory;
    if-eqz p5, :L1
  .line 118
    invoke-virtual { p3 }, Lcom/google/gson/reflect/TypeToken;->getRawType()Ljava/lang/Class;
    move-result-object p4
    invoke-direct { p0, p4, p1 }, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;->putFactoryAndGetCurrent(Ljava/lang/Class;Lcom/google/gson/TypeAdapterFactory;)Lcom/google/gson/TypeAdapterFactory;
    move-result-object p1
  :L1
  .line 121
    invoke-interface { p1, p2, p3 }, Lcom/google/gson/TypeAdapterFactory;->create(Lcom/google/gson/Gson;Lcom/google/gson/reflect/TypeToken;)Lcom/google/gson/TypeAdapter;
    move-result-object p1
    goto :L11
  :L2
  .line 122
    instance-of p4, p1, Lcom/google/gson/JsonSerializer;
    if-nez p4, :L4
    instance-of v0, p1, Lcom/google/gson/JsonDeserializer;
    if-eqz v0, :L3
    goto :L4
  :L3
  .line 145
    new-instance p2, Ljava/lang/IllegalArgumentException;
    new-instance p4, Ljava/lang/StringBuilder;
    const-string p5, "Invalid attempt to bind an instance of "
    invoke-direct { p4, p5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 147
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p4, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p4, " as a @JsonAdapter for "
    invoke-virtual { p1, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
  .line 149
    invoke-virtual { p3 }, Lcom/google/gson/reflect/TypeToken;->toString()Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p1, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p3, ". @JsonAdapter value must be a TypeAdapter, TypeAdapterFactory, JsonSerializer or JsonDeserializer."
    invoke-virtual { p1, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p2
  :L4
    const/4 v0, 0
    if-eqz p4, :L5
  .line 124
    move-object p4, p1
    check-cast p4, Lcom/google/gson/JsonSerializer;
    move-object v1, p4
    goto :L6
  :L5
    move-object v1, v0
  :L6
  .line 126
    instance-of p4, p1, Lcom/google/gson/JsonDeserializer;
    if-eqz p4, :L7
    check-cast p1, Lcom/google/gson/JsonDeserializer;
    move-object v2, p1
    goto :L8
  :L7
    move-object v2, v0
  :L8
    if-eqz p5, :L9
  .line 133
    sget-object p1, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;->TREE_TYPE_CLASS_DUMMY_FACTORY:Lcom/google/gson/TypeAdapterFactory;
    goto :L10
  :L9
  .line 135
    sget-object p1, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;->TREE_TYPE_FIELD_DUMMY_FACTORY:Lcom/google/gson/TypeAdapterFactory;
  :L10
    move-object v5, p1
  .line 138
    new-instance p1, Lcom/google/gson/internal/bind/TreeTypeAdapter;
    move-object v0, p1
    move-object v3, p2
    move-object v4, p3
    invoke-direct/range { v0 .. v6 }, Lcom/google/gson/internal/bind/TreeTypeAdapter;-><init>(Lcom/google/gson/JsonSerializer;Lcom/google/gson/JsonDeserializer;Lcom/google/gson/Gson;Lcom/google/gson/reflect/TypeToken;Lcom/google/gson/TypeAdapterFactory;Z)V
    const/4 v6, 0
  :L11
    if-eqz p1, :L12
    if-eqz v6, :L12
  .line 155
    invoke-virtual { p1 }, Lcom/google/gson/TypeAdapter;->nullSafe()Lcom/google/gson/TypeAdapter;
    move-result-object p1
  :L12
    return-object p1
.end method

.method public isClassJsonAdapterFactory(Lcom/google/gson/reflect/TypeToken;Lcom/google/gson/TypeAdapterFactory;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/reflect/TypeToken<",
      "*>;",
      "Lcom/google/gson/TypeAdapterFactory;",
      ")Z"
    }
  .end annotation
  .registers 7
  .line 166
    invoke-static { p1 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
  .line 167
    invoke-static { p2 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
  .line 169
    sget-object v0, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;->TREE_TYPE_CLASS_DUMMY_FACTORY:Lcom/google/gson/TypeAdapterFactory;
    const/4 v1, 1
    if-ne p2, v0, :L0
    return v1
  :L0
  .line 174
    invoke-virtual { p1 }, Lcom/google/gson/reflect/TypeToken;->getRawType()Ljava/lang/Class;
    move-result-object p1
  .line 176
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;->adapterFactoryMap:Ljava/util/concurrent/ConcurrentMap;
    invoke-interface { v0, p1 }, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/gson/TypeAdapterFactory;
    const/4 v2, 0
    if-eqz v0, :L3
    if-ne v0, p2, :L1
    goto :L2
  :L1
    move v1, v2
  :L2
    return v1
  :L3
  .line 186
    invoke-static { p1 }, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;->getAnnotation(Ljava/lang/Class;)Lcom/google/gson/annotations/JsonAdapter;
    move-result-object v0
    if-nez v0, :L4
    return v2
  :L4
  .line 191
    invoke-interface { v0 }, Lcom/google/gson/annotations/JsonAdapter;->value()Ljava/lang/Class;
    move-result-object v0
  .line 192
    const-class v3, Lcom/google/gson/TypeAdapterFactory;
    invoke-virtual { v3, v0 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v3
    if-nez v3, :L5
    return v2
  :L5
  .line 196
    iget-object v3, p0, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;->constructorConstructor:Lcom/google/gson/internal/ConstructorConstructor;
    invoke-static { v3, v0 }, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;->createAdapter(Lcom/google/gson/internal/ConstructorConstructor;Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object v0
  .line 197
    check-cast v0, Lcom/google/gson/TypeAdapterFactory;
  .line 199
    invoke-direct { p0, p1, v0 }, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;->putFactoryAndGetCurrent(Ljava/lang/Class;Lcom/google/gson/TypeAdapterFactory;)Lcom/google/gson/TypeAdapterFactory;
    move-result-object p1
    if-ne p1, p2, :L6
    goto :L7
  :L6
    move v1, v2
  :L7
    return v1
.end method
