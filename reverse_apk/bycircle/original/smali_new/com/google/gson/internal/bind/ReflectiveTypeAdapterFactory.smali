.class public final Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;
.super Ljava/lang/Object;
.implements Lcom/google/gson/TypeAdapterFactory;
.source "ReflectiveTypeAdapterFactory.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$RecordAdapter;,
    Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldReflectionAdapter;,
    Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$Adapter;,
    Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;,
    Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;
  }
.end annotation

.field private final constructorConstructor:Lcom/google/gson/internal/ConstructorConstructor;

.field private final excluder:Lcom/google/gson/internal/Excluder;

.field private final fieldNamingPolicy:Lcom/google/gson/FieldNamingStrategy;

.field private final jsonAdapterFactory:Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;

.field private final reflectionFilters:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/gson/ReflectionAccessFilter;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Lcom/google/gson/internal/ConstructorConstructor;Lcom/google/gson/FieldNamingStrategy;Lcom/google/gson/internal/Excluder;Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/internal/ConstructorConstructor;",
      "Lcom/google/gson/FieldNamingStrategy;",
      "Lcom/google/gson/internal/Excluder;",
      "Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;",
      "Ljava/util/List<",
      "Lcom/google/gson/ReflectionAccessFilter;",
      ">;)V"
    }
  .end annotation
  .registers 6
  .line 72
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 73
    iput-object p1, p0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;->constructorConstructor:Lcom/google/gson/internal/ConstructorConstructor;
  .line 74
    iput-object p2, p0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;->fieldNamingPolicy:Lcom/google/gson/FieldNamingStrategy;
  .line 75
    iput-object p3, p0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;->excluder:Lcom/google/gson/internal/Excluder;
  .line 76
    iput-object p4, p0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;->jsonAdapterFactory:Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;
  .line 77
    iput-object p5, p0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;->reflectionFilters:Ljava/util/List;
    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;Ljava/lang/reflect/AccessibleObject;)V
  .registers 2
  .line 60
    invoke-static { p0, p1 }, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;->checkAccessible(Ljava/lang/Object;Ljava/lang/reflect/AccessibleObject;)V
    return-void
.end method

.method private static checkAccessible(Ljava/lang/Object;Ljava/lang/reflect/AccessibleObject;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<M:",
      "Ljava/lang/reflect/AccessibleObject;",
      ":",
      "Ljava/lang/reflect/Member;",
      ">(",
      "Ljava/lang/Object;",
      "TM;)V"
    }
  .end annotation
  .registers 3
  .line 167
    move-object v0, p1
    check-cast v0, Ljava/lang/reflect/Member;
    invoke-interface { v0 }, Ljava/lang/reflect/Member;->getModifiers()I
    move-result v0
    invoke-static { v0 }, Ljava/lang/reflect/Modifier;->isStatic(I)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
  :L0
  .line 166
    invoke-static { p1, p0 }, Lcom/google/gson/internal/ReflectionAccessFilterHelper;->canAccess(Ljava/lang/reflect/AccessibleObject;Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L1
    return-void
  :L1
    const/4 p0, 1
  .line 168
    invoke-static { p1, p0 }, Lcom/google/gson/internal/reflect/ReflectionHelper;->getAccessibleObjectDescription(Ljava/lang/reflect/AccessibleObject;Z)Ljava/lang/String;
    move-result-object p0
  .line 169
    new-instance p1, Lcom/google/gson/JsonIOException;
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v0, " is not accessible and ReflectionAccessFilter does not permit making it accessible. Register a TypeAdapter for the declaring type, adjust the access filter or increase the visibility of the element and its declaring type."
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { p1, p0 }, Lcom/google/gson/JsonIOException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private createBoundField(Lcom/google/gson/Gson;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/String;Lcom/google/gson/reflect/TypeToken;ZZ)Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/Gson;",
      "Ljava/lang/reflect/Field;",
      "Ljava/lang/reflect/Method;",
      "Ljava/lang/String;",
      "Lcom/google/gson/reflect/TypeToken<",
      "*>;ZZ)",
      "Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;"
    }
  .end annotation
  .registers 19
  .line 186
    invoke-virtual/range { p5 .. p5 }, Lcom/google/gson/reflect/TypeToken;->getRawType()Ljava/lang/Class;
    move-result-object v0
    invoke-static { v0 }, Lcom/google/gson/internal/Primitives;->isPrimitive(Ljava/lang/reflect/Type;)Z
    move-result v8
  .line 188
    invoke-virtual { p2 }, Ljava/lang/reflect/Field;->getModifiers()I
    move-result v0
  .line 189
    invoke-static { v0 }, Ljava/lang/reflect/Modifier;->isStatic(I)Z
    move-result v2
    const/4 v9, 1
    const/4 v10, 0
    if-eqz v2, :L0
    invoke-static { v0 }, Ljava/lang/reflect/Modifier;->isFinal(I)Z
    move-result v0
    if-eqz v0, :L0
    move v0, v9
    goto :L1
  :L0
    move v0, v9
    move v9, v10
  :L1
  .line 191
    const-class v2, Lcom/google/gson/annotations/JsonAdapter;
    invoke-virtual { p2, v2 }, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;
    move-result-object v2
    move-object v6, v2
    check-cast v6, Lcom/google/gson/annotations/JsonAdapter;
    if-eqz v6, :L2
  .line 195
    iget-object v2, p0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;->jsonAdapterFactory:Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;
    iget-object v3, p0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;->constructorConstructor:Lcom/google/gson/internal/ConstructorConstructor;
    const/4 v7, 0
    move-object v4, p1
    move-object/from16 v5, p5
  .line 196
    invoke-virtual/range { v2 .. v7 }, Lcom/google/gson/internal/bind/JsonAdapterAnnotationTypeAdapterFactory;->getTypeAdapter(Lcom/google/gson/internal/ConstructorConstructor;Lcom/google/gson/Gson;Lcom/google/gson/reflect/TypeToken;Lcom/google/gson/annotations/JsonAdapter;Z)Lcom/google/gson/TypeAdapter;
    move-result-object v2
    goto :L3
  :L2
    const/4 v2, 0
  :L3
    if-eqz v2, :L4
    move v10, v0
  :L4
    move-object/from16 v5, p5
    if-nez v2, :L5
  .line 201
    invoke-virtual { p1, v5 }, Lcom/google/gson/Gson;->getAdapter(Lcom/google/gson/reflect/TypeToken;)Lcom/google/gson/TypeAdapter;
    move-result-object v2
  :L5
    move-object v7, v2
    if-eqz p6, :L8
    if-eqz v10, :L6
    move-object v0, v7
    goto :L7
  :L6
  .line 211
    new-instance v0, Lcom/google/gson/internal/bind/TypeAdapterRuntimeTypeWrapper;
    invoke-virtual { v5 }, Lcom/google/gson/reflect/TypeToken;->getType()Ljava/lang/reflect/Type;
    move-result-object v2
    invoke-direct { v0, p1, v7, v2 }, Lcom/google/gson/internal/bind/TypeAdapterRuntimeTypeWrapper;-><init>(Lcom/google/gson/Gson;Lcom/google/gson/TypeAdapter;Ljava/lang/reflect/Type;)V
  :L7
    move-object v6, v0
    goto :L9
  :L8
    move-object v6, v7
  :L9
  .line 216
    new-instance v0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$2;
    move-object v1, p0
    move-object v3, p2
    move-object v5, p3
    move-object v2, p4
    move/from16 v4, p7
    invoke-direct/range { v0 .. v9 }, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$2;-><init>(Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;Ljava/lang/String;Ljava/lang/reflect/Field;ZLjava/lang/reflect/Method;Lcom/google/gson/TypeAdapter;Lcom/google/gson/TypeAdapter;ZZ)V
    return-object v0
.end method

.method private static createDuplicateFieldException(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;)Ljava/lang/IllegalArgumentException;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;",
      "Ljava/lang/String;",
      "Ljava/lang/reflect/Field;",
      "Ljava/lang/reflect/Field;",
      ")",
      "Ljava/lang/IllegalArgumentException;"
    }
  .end annotation
  .registers 7
  .line 303
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Class "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 305
    invoke-virtual { p0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v1, " declares multiple JSON fields named '"
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "'; conflict is caused by fields "
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
  .line 309
    invoke-static { p2 }, Lcom/google/gson/internal/reflect/ReflectionHelper;->fieldToString(Ljava/lang/reflect/Field;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, " and "
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
  .line 311
    invoke-static { p3 }, Lcom/google/gson/internal/reflect/ReflectionHelper;->fieldToString(Ljava/lang/reflect/Field;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "\nSee "
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "duplicate-fields"
  .line 313
    invoke-static { p1 }, Lcom/google/gson/internal/TroubleshootingGuide;->createUrl(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private getBoundFields(Lcom/google/gson/Gson;Lcom/google/gson/reflect/TypeToken;Ljava/lang/Class;ZZ)Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/Gson;",
      "Lcom/google/gson/reflect/TypeToken<",
      "*>;",
      "Ljava/lang/Class<",
      "*>;ZZ)",
      "Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;"
    }
  .end annotation
  .registers 25
    move-object/from16 v0, p0
    move-object/from16 v8, p3
  .line 318
    invoke-virtual { v8 }, Ljava/lang/Class;->isInterface()Z
    move-result v1
    if-eqz v1, :L0
  .line 319
    sget-object v1, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;->EMPTY:Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;
    return-object v1
  :L0
  .line 322
    new-instance v9, Ljava/util/LinkedHashMap;
    invoke-direct { v9 }, Ljava/util/LinkedHashMap;-><init>()V
  .line 325
    new-instance v10, Ljava/util/LinkedHashMap;
    invoke-direct { v10 }, Ljava/util/LinkedHashMap;-><init>()V
    move-object/from16 v11, p2
    move/from16 v1, p4
    move-object v12, v8
  :L1
  .line 328
    const-class v2, Ljava/lang/Object;
    if-eq v12, v2, :L19
  .line 329
    invoke-virtual { v12 }, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;
    move-result-object v13
    const/4 v14, 1
    const/4 v15, 0
    if-eq v12, v8, :L4
  .line 332
    array-length v2, v13
    if-lez v2, :L4
  .line 333
    iget-object v1, v0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;->reflectionFilters:Ljava/util/List;
  .line 334
    invoke-static { v1, v12 }, Lcom/google/gson/internal/ReflectionAccessFilterHelper;->getFilterResult(Ljava/util/List;Ljava/lang/Class;)Lcom/google/gson/ReflectionAccessFilter$FilterResult;
    move-result-object v1
  .line 335
    sget-object v2, Lcom/google/gson/ReflectionAccessFilter$FilterResult;->BLOCK_ALL:Lcom/google/gson/ReflectionAccessFilter$FilterResult;
    if-eq v1, v2, :L3
  .line 343
    sget-object v2, Lcom/google/gson/ReflectionAccessFilter$FilterResult;->BLOCK_INACCESSIBLE:Lcom/google/gson/ReflectionAccessFilter$FilterResult;
    if-ne v1, v2, :L2
    move v1, v14
    goto :L4
  :L2
    move v1, v15
    goto :L4
  :L3
  .line 336
    new-instance v1, Lcom/google/gson/JsonIOException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "ReflectionAccessFilter does not permit using reflection for "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " (supertype of "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "). Register a TypeAdapter for this type or adjust the access filter."
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v1, v2 }, Lcom/google/gson/JsonIOException;-><init>(Ljava/lang/String;)V
    throw v1
  :L4
    move v7, v1
  .line 346
    array-length v1, v13
    move v2, v15
  :L5
    if-ge v2, v1, :L18
    move v3, v2
    aget-object v2, v13, v3
  .line 347
    invoke-direct { v0, v2, v14 }, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;->includeField(Ljava/lang/reflect/Field;Z)Z
    move-result v6
  .line 348
    invoke-direct { v0, v2, v15 }, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;->includeField(Ljava/lang/reflect/Field;Z)Z
    move-result v4
    if-nez v6, :L6
    if-nez v4, :L6
    move/from16 v17, v1
    move/from16 v18, v3
    move-object/from16 v16, v11
    move v11, v15
    goto/16 :L17
  :L6
    const/4 v5, 0
    if-eqz p5, :L10
  .line 362
    invoke-virtual { v2 }, Ljava/lang/reflect/Field;->getModifiers()I
    move-result v16
    invoke-static/range { v16 .. v16 }, Ljava/lang/reflect/Modifier;->isStatic(I)Z
    move-result v16
    if-eqz v16, :L7
    move v14, v15
    goto :L11
  :L7
  .line 365
    invoke-static { v12, v2 }, Lcom/google/gson/internal/reflect/ReflectionHelper;->getAccessor(Ljava/lang/Class;Ljava/lang/reflect/Field;)Ljava/lang/reflect/Method;
    move-result-object v5
    if-nez v7, :L8
  .line 368
    invoke-static { v5 }, Lcom/google/gson/internal/reflect/ReflectionHelper;->makeAccessible(Ljava/lang/reflect/AccessibleObject;)V
  :L8
  .line 375
    const-class v14, Lcom/google/gson/annotations/SerializedName;
    invoke-virtual { v5, v14 }, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;
    move-result-object v14
    if-eqz v14, :L10
    const-class v14, Lcom/google/gson/annotations/SerializedName;
  .line 376
    invoke-virtual { v2, v14 }, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;
    move-result-object v14
    if-eqz v14, :L9
    goto :L10
  :L9
  .line 378
    invoke-static { v5, v15 }, Lcom/google/gson/internal/reflect/ReflectionHelper;->getAccessibleObjectDescription(Ljava/lang/reflect/AccessibleObject;Z)Ljava/lang/String;
    move-result-object v1
  .line 379
    new-instance v2, Lcom/google/gson/JsonIOException;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "@SerializedName on "
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, " is not supported"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v2, v1 }, Lcom/google/gson/JsonIOException;-><init>(Ljava/lang/String;)V
    throw v2
  :L10
    move v14, v4
  :L11
    if-nez v7, :L12
    if-nez v5, :L12
  .line 388
    invoke-static { v2 }, Lcom/google/gson/internal/reflect/ReflectionHelper;->makeAccessible(Ljava/lang/reflect/AccessibleObject;)V
  :L12
  .line 391
    invoke-virtual { v11 }, Lcom/google/gson/reflect/TypeToken;->getType()Ljava/lang/reflect/Type;
    move-result-object v4
    invoke-virtual { v2 }, Ljava/lang/reflect/Field;->getGenericType()Ljava/lang/reflect/Type;
    move-result-object v15
    invoke-static { v4, v12, v15 }, Lcom/google/gson/internal/$Gson$Types;->resolve(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/reflect/Type;)Ljava/lang/reflect/Type;
    move-result-object v4
  .line 392
    invoke-direct { v0, v2 }, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;->getFieldNames(Ljava/lang/reflect/Field;)Ljava/util/List;
    move-result-object v15
    move-object/from16 v16, v11
    const/4 v11, 0
  .line 393
    invoke-interface { v15, v11 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v17
    check-cast v17, Ljava/lang/String;
  .line 400
    invoke-static { v4 }, Lcom/google/gson/reflect/TypeToken;->get(Ljava/lang/reflect/Type;)Lcom/google/gson/reflect/TypeToken;
    move-result-object v4
    move/from16 v18, v3
    move-object v3, v5
    move-object v5, v4
    move-object/from16 v4, v17
    move/from16 v17, v1
    move-object/from16 v1, p1
  .line 395
    invoke-direct/range { v0 .. v7 }, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;->createBoundField(Lcom/google/gson/Gson;Ljava/lang/reflect/Field;Ljava/lang/reflect/Method;Ljava/lang/String;Lcom/google/gson/reflect/TypeToken;ZZ)Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;
    move-result-object v3
    if-eqz v14, :L15
  .line 405
    invoke-interface { v15 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L13
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L15
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
  .line 406
    invoke-interface { v9, v1, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;
    if-nez v5, :L14
    goto :L13
  :L14
  .line 409
    iget-object v0, v5, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;->field:Ljava/lang/reflect/Field;
    invoke-static { v8, v1, v0, v2 }, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;->createDuplicateFieldException(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;)Ljava/lang/IllegalArgumentException;
    move-result-object v0
    throw v0
  :L15
    if-eqz v6, :L17
  .line 415
    invoke-interface { v10, v4, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;
    if-nez v0, :L16
    goto :L17
  :L16
  .line 417
    iget-object v0, v0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;->field:Ljava/lang/reflect/Field;
    invoke-static { v8, v4, v0, v2 }, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;->createDuplicateFieldException(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;)Ljava/lang/IllegalArgumentException;
    move-result-object v0
    throw v0
  :L17
    add-int/lit8 v2, v18, 1
    move-object/from16 v0, p0
    move v15, v11
    move-object/from16 v11, v16
    move/from16 v1, v17
    const/4 v14, 1
    goto/16 :L5
  :L18
    move-object/from16 v16, v11
  .line 421
    invoke-virtual/range { v16 .. v16 }, Lcom/google/gson/reflect/TypeToken;->getType()Ljava/lang/reflect/Type;
    move-result-object v0
    invoke-virtual { v12 }, Ljava/lang/Class;->getGenericSuperclass()Ljava/lang/reflect/Type;
    move-result-object v1
    invoke-static { v0, v12, v1 }, Lcom/google/gson/internal/$Gson$Types;->resolve(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/reflect/Type;)Ljava/lang/reflect/Type;
    move-result-object v0
    invoke-static { v0 }, Lcom/google/gson/reflect/TypeToken;->get(Ljava/lang/reflect/Type;)Lcom/google/gson/reflect/TypeToken;
    move-result-object v11
  .line 422
    invoke-virtual { v11 }, Lcom/google/gson/reflect/TypeToken;->getRawType()Ljava/lang/Class;
    move-result-object v12
    move-object/from16 v0, p0
    move v1, v7
    goto/16 :L1
  :L19
  .line 424
    new-instance v0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;
    new-instance v1, Ljava/util/ArrayList;
    invoke-interface { v10 }, Ljava/util/Map;->values()Ljava/util/Collection;
    move-result-object v2
    invoke-direct { v1, v2 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-direct { v0, v9, v1 }, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;-><init>(Ljava/util/Map;Ljava/util/List;)V
    return-object v0
.end method

.method private getFieldNames(Ljava/lang/reflect/Field;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/reflect/Field;",
      ")",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 5
  .line 87
    const-class v0, Lcom/google/gson/annotations/SerializedName;
    invoke-virtual { p1, v0 }, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;
    move-result-object v0
    check-cast v0, Lcom/google/gson/annotations/SerializedName;
    if-nez v0, :L0
  .line 89
    iget-object v0, p0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;->fieldNamingPolicy:Lcom/google/gson/FieldNamingStrategy;
    invoke-interface { v0, p1 }, Lcom/google/gson/FieldNamingStrategy;->translateName(Ljava/lang/reflect/Field;)Ljava/lang/String;
    move-result-object p1
  .line 90
    invoke-static { p1 }, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;
    move-result-object p1
    return-object p1
  :L0
  .line 93
    invoke-interface { v0 }, Lcom/google/gson/annotations/SerializedName;->value()Ljava/lang/String;
    move-result-object p1
  .line 94
    invoke-interface { v0 }, Lcom/google/gson/annotations/SerializedName;->alternate()[Ljava/lang/String;
    move-result-object v0
  .line 95
    array-length v1, v0
    if-nez v1, :L1
  .line 96
    invoke-static { p1 }, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;
    move-result-object p1
    return-object p1
  :L1
  .line 99
    new-instance v1, Ljava/util/ArrayList;
    array-length v2, v0
    add-int/lit8 v2, v2, 1
    invoke-direct { v1, v2 }, Ljava/util/ArrayList;-><init>(I)V
  .line 100
    invoke-interface { v1, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 101
    invoke-static { v1, v0 }, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z
    return-object v1
.end method

.method private includeField(Ljava/lang/reflect/Field;Z)Z
  .registers 4
  .line 81
    iget-object v0, p0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;->excluder:Lcom/google/gson/internal/Excluder;
    invoke-virtual { v0, p1, p2 }, Lcom/google/gson/internal/Excluder;->excludeField(Ljava/lang/reflect/Field;Z)Z
    move-result p1
    xor-int/lit8 p1, p1, 1
    return p1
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
  .line 107
    invoke-virtual { p2 }, Lcom/google/gson/reflect/TypeToken;->getRawType()Ljava/lang/Class;
    move-result-object v3
  .line 109
    const-class v0, Ljava/lang/Object;
    invoke-virtual { v0, v3 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 115
    invoke-static { v3 }, Lcom/google/gson/internal/reflect/ReflectionHelper;->isAnonymousOrNonStaticLocal(Ljava/lang/Class;)Z
    move-result v0
    if-eqz v0, :L1
  .line 119
    new-instance p1, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$1;
    invoke-direct { p1, p0 }, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$1;-><init>(Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;)V
    return-object p1
  :L1
  .line 138
    iget-object v0, p0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;->reflectionFilters:Ljava/util/List;
  .line 139
    invoke-static { v0, v3 }, Lcom/google/gson/internal/ReflectionAccessFilterHelper;->getFilterResult(Ljava/util/List;Ljava/lang/Class;)Lcom/google/gson/ReflectionAccessFilter$FilterResult;
    move-result-object v0
  .line 140
    sget-object v1, Lcom/google/gson/ReflectionAccessFilter$FilterResult;->BLOCK_ALL:Lcom/google/gson/ReflectionAccessFilter$FilterResult;
    if-eq v0, v1, :L5
  .line 146
    sget-object v1, Lcom/google/gson/ReflectionAccessFilter$FilterResult;->BLOCK_INACCESSIBLE:Lcom/google/gson/ReflectionAccessFilter$FilterResult;
    if-ne v0, v1, :L2
    const/4 v0, 1
    goto :L3
  :L2
    const/4 v0, 0
  :L3
    move v4, v0
  .line 150
    invoke-static { v3 }, Lcom/google/gson/internal/reflect/ReflectionHelper;->isRecord(Ljava/lang/Class;)Z
    move-result v0
    if-eqz v0, :L4
  .line 152
    new-instance v6, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$RecordAdapter;
    const/4 v5, 1
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
  .line 155
    invoke-direct/range { v0 .. v5 }, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;->getBoundFields(Lcom/google/gson/Gson;Lcom/google/gson/reflect/TypeToken;Ljava/lang/Class;ZZ)Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;
    move-result-object p1
    invoke-direct { v6, v3, p1, v4 }, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$RecordAdapter;-><init>(Ljava/lang/Class;Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;Z)V
    return-object v6
  :L4
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
  .line 159
    iget-object p1, v0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;->constructorConstructor:Lcom/google/gson/internal/ConstructorConstructor;
    invoke-virtual { p1, v2 }, Lcom/google/gson/internal/ConstructorConstructor;->get(Lcom/google/gson/reflect/TypeToken;)Lcom/google/gson/internal/ObjectConstructor;
    move-result-object p1
  .line 160
    new-instance p2, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldReflectionAdapter;
    const/4 v5, 0
  .line 161
    invoke-direct/range { v0 .. v5 }, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;->getBoundFields(Lcom/google/gson/Gson;Lcom/google/gson/reflect/TypeToken;Ljava/lang/Class;ZZ)Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;
    move-result-object v1
    invoke-direct { p2, p1, v1 }, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldReflectionAdapter;-><init>(Lcom/google/gson/internal/ObjectConstructor;Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;)V
    return-object p2
  :L5
  .line 141
    new-instance p1, Lcom/google/gson/JsonIOException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string v0, "ReflectionAccessFilter does not permit using reflection for "
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v0, ". Register a TypeAdapter for this type or adjust the access filter."
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Lcom/google/gson/JsonIOException;-><init>(Ljava/lang/String;)V
    throw p1
.end method
