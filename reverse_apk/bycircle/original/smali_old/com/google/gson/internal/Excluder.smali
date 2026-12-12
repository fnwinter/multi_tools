.class public final Lcom/google/gson/internal/Excluder;
.super Ljava/lang/Object;
.implements Lcom/google/gson/TypeAdapterFactory;
.implements Ljava/lang/Cloneable;
.source "Excluder.java"

.field public final static DEFAULT:Lcom/google/gson/internal/Excluder;

.field private final static IGNORE_VERSIONS:D = -1.0D

.field private deserializationStrategies:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/gson/ExclusionStrategy;",
      ">;"
    }
  .end annotation
.end field

.field private modifiers:I

.field private requireExpose:Z

.field private serializationStrategies:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/gson/ExclusionStrategy;",
      ">;"
    }
  .end annotation
.end field

.field private serializeInnerClasses:Z

.field private version:D

.method static constructor <clinit>()V
  .registers 1
  .line 51
    new-instance v0, Lcom/google/gson/internal/Excluder;
    invoke-direct { v0 }, Lcom/google/gson/internal/Excluder;-><init>()V
    sput-object v0, Lcom/google/gson/internal/Excluder;->DEFAULT:Lcom/google/gson/internal/Excluder;
    return-void
.end method

.method public constructor <init>()V
  .registers 3
  .line 49
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const-wide/high16 v0, -16400
  .line 53
    iput-wide v0, p0, Lcom/google/gson/internal/Excluder;->version:D
    const/16 v0, 136
  .line 54
    iput v0, p0, Lcom/google/gson/internal/Excluder;->modifiers:I
    const/4 v0, 1
  .line 55
    iput-boolean v0, p0, Lcom/google/gson/internal/Excluder;->serializeInnerClasses:Z
  .line 57
    invoke-static { }, Ljava/util/Collections;->emptyList()Ljava/util/List;
    move-result-object v0
    iput-object v0, p0, Lcom/google/gson/internal/Excluder;->serializationStrategies:Ljava/util/List;
  .line 58
    invoke-static { }, Ljava/util/Collections;->emptyList()Ljava/util/List;
    move-result-object v0
    iput-object v0, p0, Lcom/google/gson/internal/Excluder;->deserializationStrategies:Ljava/util/List;
    return-void
.end method

.method private static isInnerClass(Ljava/lang/Class;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;)Z"
    }
  .end annotation
  .registers 2
  .line 232
    invoke-virtual { p0 }, Ljava/lang/Class;->isMemberClass()Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p0 }, Lcom/google/gson/internal/reflect/ReflectionHelper;->isStatic(Ljava/lang/Class;)Z
    move-result p0
    if-nez p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method private isValidSince(Lcom/google/gson/annotations/Since;)Z
  .registers 7
    const/4 v0, 1
    if-eqz p1, :L1
  .line 241
    invoke-interface { p1 }, Lcom/google/gson/annotations/Since;->value()D
    move-result-wide v1
  .line 242
    iget-wide v3, p0, Lcom/google/gson/internal/Excluder;->version:D
    cmpl-double p1, v3, v1
    if-ltz p1, :L0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private isValidUntil(Lcom/google/gson/annotations/Until;)Z
  .registers 7
    const/4 v0, 1
    if-eqz p1, :L1
  .line 249
    invoke-interface { p1 }, Lcom/google/gson/annotations/Until;->value()D
    move-result-wide v1
  .line 250
    iget-wide v3, p0, Lcom/google/gson/internal/Excluder;->version:D
    cmpg-double p1, v3, v1
    if-gez p1, :L0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private isValidVersion(Lcom/google/gson/annotations/Since;Lcom/google/gson/annotations/Until;)Z
  .registers 3
  .line 236
    invoke-direct { p0, p1 }, Lcom/google/gson/internal/Excluder;->isValidSince(Lcom/google/gson/annotations/Since;)Z
    move-result p1
    if-eqz p1, :L0
    invoke-direct { p0, p2 }, Lcom/google/gson/internal/Excluder;->isValidUntil(Lcom/google/gson/annotations/Until;)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method protected clone()Lcom/google/gson/internal/Excluder;
  .catch Ljava/lang/CloneNotSupportedException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 63
    invoke-super { p0 }, Ljava/lang/Object;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/gson/internal/Excluder;
  :L1
    return-object v0
  :L2
    move-exception v0
  .line 65
    new-instance v1, Ljava/lang/AssertionError;
    invoke-direct { v1, v0 }, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw v1
.end method

.method protected bridge synthetic clone()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/CloneNotSupportedException;
    }
  .end annotation
  .registers 2
  .line 49
    invoke-virtual { p0 }, Lcom/google/gson/internal/Excluder;->clone()Lcom/google/gson/internal/Excluder;
    move-result-object v0
    return-object v0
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
  .registers 11
  .line 112
    invoke-virtual { p2 }, Lcom/google/gson/reflect/TypeToken;->getRawType()Ljava/lang/Class;
    move-result-object v0
    const/4 v1, 1
  .line 114
    invoke-virtual { p0, v0, v1 }, Lcom/google/gson/internal/Excluder;->excludeClass(Ljava/lang/Class;Z)Z
    move-result v5
    const/4 v1, 0
  .line 115
    invoke-virtual { p0, v0, v1 }, Lcom/google/gson/internal/Excluder;->excludeClass(Ljava/lang/Class;Z)Z
    move-result v4
    if-nez v5, :L0
    if-nez v4, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 121
    new-instance v0, Lcom/google/gson/internal/Excluder$1;
    move-object v2, v0
    move-object v3, p0
    move-object v6, p1
    move-object v7, p2
    invoke-direct/range { v2 .. v7 }, Lcom/google/gson/internal/Excluder$1;-><init>(Lcom/google/gson/internal/Excluder;ZZLcom/google/gson/Gson;Lcom/google/gson/reflect/TypeToken;)V
    return-object v0
.end method

.method public disableInnerClassSerialization()Lcom/google/gson/internal/Excluder;
  .registers 3
  .line 85
    invoke-virtual { p0 }, Lcom/google/gson/internal/Excluder;->clone()Lcom/google/gson/internal/Excluder;
    move-result-object v0
    const/4 v1, 0
  .line 86
    iput-boolean v1, v0, Lcom/google/gson/internal/Excluder;->serializeInnerClasses:Z
    return-object v0
.end method

.method public excludeClass(Ljava/lang/Class;Z)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;Z)Z"
    }
  .end annotation
  .registers 7
  .line 195
    iget-wide v0, p0, Lcom/google/gson/internal/Excluder;->version:D
    const-wide/high16 v2, -16400
    cmpl-double v0, v0, v2
    const/4 v1, 1
    if-eqz v0, :L0
    const-class v0, Lcom/google/gson/annotations/Since;
  .line 196
    invoke-virtual { p1, v0 }, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;
    move-result-object v0
    check-cast v0, Lcom/google/gson/annotations/Since;
    const-class v2, Lcom/google/gson/annotations/Until;
    invoke-virtual { p1, v2 }, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;
    move-result-object v2
    check-cast v2, Lcom/google/gson/annotations/Until;
    invoke-direct { p0, v0, v2 }, Lcom/google/gson/internal/Excluder;->isValidVersion(Lcom/google/gson/annotations/Since;Lcom/google/gson/annotations/Until;)Z
    move-result v0
    if-nez v0, :L0
    return v1
  :L0
  .line 200
    iget-boolean v0, p0, Lcom/google/gson/internal/Excluder;->serializeInnerClasses:Z
    if-nez v0, :L1
    invoke-static { p1 }, Lcom/google/gson/internal/Excluder;->isInnerClass(Ljava/lang/Class;)Z
    move-result v0
    if-eqz v0, :L1
    return v1
  :L1
    if-nez p2, :L2
  .line 216
    const-class v0, Ljava/lang/Enum;
  .line 217
    invoke-virtual { v0, p1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v0
    if-nez v0, :L2
  .line 218
    invoke-static { p1 }, Lcom/google/gson/internal/reflect/ReflectionHelper;->isAnonymousOrNonStaticLocal(Ljava/lang/Class;)Z
    move-result v0
    if-eqz v0, :L2
    return v1
  :L2
    if-eqz p2, :L3
  .line 222
    iget-object p2, p0, Lcom/google/gson/internal/Excluder;->serializationStrategies:Ljava/util/List;
    goto :L4
  :L3
    iget-object p2, p0, Lcom/google/gson/internal/Excluder;->deserializationStrategies:Ljava/util/List;
  :L4
  .line 223
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L5
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L6
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/gson/ExclusionStrategy;
  .line 224
    invoke-interface { v0, p1 }, Lcom/google/gson/ExclusionStrategy;->shouldSkipClass(Ljava/lang/Class;)Z
    move-result v0
    if-eqz v0, :L5
    return v1
  :L6
    const/4 p1, 0
    return p1
.end method

.method public excludeField(Ljava/lang/reflect/Field;Z)Z
  .registers 9
  .line 156
    iget v0, p0, Lcom/google/gson/internal/Excluder;->modifiers:I
    invoke-virtual { p1 }, Ljava/lang/reflect/Field;->getModifiers()I
    move-result v1
    and-int/2addr v0, v1
    const/4 v1, 1
    if-eqz v0, :L0
    return v1
  :L0
  .line 160
    iget-wide v2, p0, Lcom/google/gson/internal/Excluder;->version:D
    const-wide/high16 v4, -16400
    cmpl-double v0, v2, v4
    if-eqz v0, :L1
    const-class v0, Lcom/google/gson/annotations/Since;
  .line 161
    invoke-virtual { p1, v0 }, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;
    move-result-object v0
    check-cast v0, Lcom/google/gson/annotations/Since;
    const-class v2, Lcom/google/gson/annotations/Until;
    invoke-virtual { p1, v2 }, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;
    move-result-object v2
    check-cast v2, Lcom/google/gson/annotations/Until;
    invoke-direct { p0, v0, v2 }, Lcom/google/gson/internal/Excluder;->isValidVersion(Lcom/google/gson/annotations/Since;Lcom/google/gson/annotations/Until;)Z
    move-result v0
    if-nez v0, :L1
    return v1
  :L1
  .line 165
    invoke-virtual { p1 }, Ljava/lang/reflect/Field;->isSynthetic()Z
    move-result v0
    if-eqz v0, :L2
    return v1
  :L2
  .line 169
    iget-boolean v0, p0, Lcom/google/gson/internal/Excluder;->requireExpose:Z
    if-eqz v0, :L5
  .line 170
    const-class v0, Lcom/google/gson/annotations/Expose;
    invoke-virtual { p1, v0 }, Ljava/lang/reflect/Field;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;
    move-result-object v0
    check-cast v0, Lcom/google/gson/annotations/Expose;
    if-eqz v0, :L4
    if-eqz p2, :L3
  .line 171
    invoke-interface { v0 }, Lcom/google/gson/annotations/Expose;->serialize()Z
    move-result v0
    if-nez v0, :L5
    goto :L4
  :L3
    invoke-interface { v0 }, Lcom/google/gson/annotations/Expose;->deserialize()Z
    move-result v0
    if-nez v0, :L5
  :L4
    return v1
  :L5
  .line 176
    invoke-virtual { p1 }, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { p0, v0, p2 }, Lcom/google/gson/internal/Excluder;->excludeClass(Ljava/lang/Class;Z)Z
    move-result v0
    if-eqz v0, :L6
    return v1
  :L6
    if-eqz p2, :L7
  .line 180
    iget-object p2, p0, Lcom/google/gson/internal/Excluder;->serializationStrategies:Ljava/util/List;
    goto :L8
  :L7
    iget-object p2, p0, Lcom/google/gson/internal/Excluder;->deserializationStrategies:Ljava/util/List;
  :L8
  .line 181
    invoke-interface { p2 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :L10
  .line 182
    new-instance v0, Lcom/google/gson/FieldAttributes;
    invoke-direct { v0, p1 }, Lcom/google/gson/FieldAttributes;-><init>(Ljava/lang/reflect/Field;)V
  .line 183
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L9
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result p2
    if-eqz p2, :L10
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Lcom/google/gson/ExclusionStrategy;
  .line 184
    invoke-interface { p2, v0 }, Lcom/google/gson/ExclusionStrategy;->shouldSkipField(Lcom/google/gson/FieldAttributes;)Z
    move-result p2
    if-eqz p2, :L9
    return v1
  :L10
    const/4 p1, 0
    return p1
.end method

.method public excludeFieldsWithoutExposeAnnotation()Lcom/google/gson/internal/Excluder;
  .registers 3
  .line 91
    invoke-virtual { p0 }, Lcom/google/gson/internal/Excluder;->clone()Lcom/google/gson/internal/Excluder;
    move-result-object v0
    const/4 v1, 1
  .line 92
    iput-boolean v1, v0, Lcom/google/gson/internal/Excluder;->requireExpose:Z
    return-object v0
.end method

.method public withExclusionStrategy(Lcom/google/gson/ExclusionStrategy;ZZ)Lcom/google/gson/internal/Excluder;
  .registers 6
  .line 98
    invoke-virtual { p0 }, Lcom/google/gson/internal/Excluder;->clone()Lcom/google/gson/internal/Excluder;
    move-result-object v0
    if-eqz p2, :L0
  .line 100
    new-instance p2, Ljava/util/ArrayList;
    iget-object v1, p0, Lcom/google/gson/internal/Excluder;->serializationStrategies:Ljava/util/List;
    invoke-direct { p2, v1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    iput-object p2, v0, Lcom/google/gson/internal/Excluder;->serializationStrategies:Ljava/util/List;
  .line 101
    invoke-interface { p2, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L0
    if-eqz p3, :L1
  .line 104
    new-instance p2, Ljava/util/ArrayList;
    iget-object p3, p0, Lcom/google/gson/internal/Excluder;->deserializationStrategies:Ljava/util/List;
    invoke-direct { p2, p3 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    iput-object p2, v0, Lcom/google/gson/internal/Excluder;->deserializationStrategies:Ljava/util/List;
  .line 105
    invoke-interface { p2, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L1
    return-object v0
.end method

.method public varargs withModifiers([I)Lcom/google/gson/internal/Excluder;
  .registers 7
  .line 76
    invoke-virtual { p0 }, Lcom/google/gson/internal/Excluder;->clone()Lcom/google/gson/internal/Excluder;
    move-result-object v0
    const/4 v1, 0
  .line 77
    iput v1, v0, Lcom/google/gson/internal/Excluder;->modifiers:I
  .line 78
    array-length v2, p1
  :L0
    if-ge v1, v2, :L1
    aget v3, p1, v1
  .line 79
    iget v4, v0, Lcom/google/gson/internal/Excluder;->modifiers:I
    or-int/2addr v3, v4
    iput v3, v0, Lcom/google/gson/internal/Excluder;->modifiers:I
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-object v0
.end method

.method public withVersion(D)Lcom/google/gson/internal/Excluder;
  .registers 4
  .line 70
    invoke-virtual { p0 }, Lcom/google/gson/internal/Excluder;->clone()Lcom/google/gson/internal/Excluder;
    move-result-object v0
  .line 71
    iput-wide p1, v0, Lcom/google/gson/internal/Excluder;->version:D
    return-object v0
.end method
