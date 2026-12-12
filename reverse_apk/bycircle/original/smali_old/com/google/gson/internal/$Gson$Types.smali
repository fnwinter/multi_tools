.class public final Lcom/google/gson/internal/$Gson$Types;
.super Ljava/lang/Object;
.source "$Gson$Types.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/gson/internal/$Gson$Types$WildcardTypeImpl;,
    Lcom/google/gson/internal/$Gson$Types$GenericArrayTypeImpl;,
    Lcom/google/gson/internal/$Gson$Types$ParameterizedTypeImpl;
  }
.end annotation

.field final static synthetic $assertionsDisabled:Z

.field final static EMPTY_TYPE_ARRAY:[Ljava/lang/reflect/Type;

.method static constructor <clinit>()V
  .registers 1
    const/4 v0, 0
  .line 46
    new-array v0, v0, [Ljava/lang/reflect/Type;
    sput-object v0, Lcom/google/gson/internal/$Gson$Types;->EMPTY_TYPE_ARRAY:[Ljava/lang/reflect/Type;
    return-void
.end method

.method private constructor <init>()V
  .registers 2
  .line 48
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 49
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    invoke-direct { v0 }, Ljava/lang/UnsupportedOperationException;-><init>()V
    throw v0
.end method

.method public static arrayOf(Ljava/lang/reflect/Type;)Ljava/lang/reflect/GenericArrayType;
  .registers 2
  .line 69
    new-instance v0, Lcom/google/gson/internal/$Gson$Types$GenericArrayTypeImpl;
    invoke-direct { v0, p0 }, Lcom/google/gson/internal/$Gson$Types$GenericArrayTypeImpl;-><init>(Ljava/lang/reflect/Type;)V
    return-object v0
.end method

.method public static canonicalize(Ljava/lang/reflect/Type;)Ljava/lang/reflect/Type;
  .registers 4
  .line 107
    instance-of v0, p0, Ljava/lang/Class;
    if-eqz v0, :L1
  .line 108
    check-cast p0, Ljava/lang/Class;
  .line 109
    invoke-virtual { p0 }, Ljava/lang/Class;->isArray()Z
    move-result v0
    if-eqz v0, :L0
    new-instance v0, Lcom/google/gson/internal/$Gson$Types$GenericArrayTypeImpl;
    invoke-virtual { p0 }, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;
    move-result-object p0
    invoke-static { p0 }, Lcom/google/gson/internal/$Gson$Types;->canonicalize(Ljava/lang/reflect/Type;)Ljava/lang/reflect/Type;
    move-result-object p0
    invoke-direct { v0, p0 }, Lcom/google/gson/internal/$Gson$Types$GenericArrayTypeImpl;-><init>(Ljava/lang/reflect/Type;)V
    move-object p0, v0
  :L0
    check-cast p0, Ljava/lang/reflect/Type;
    return-object p0
  :L1
  .line 111
    instance-of v0, p0, Ljava/lang/reflect/ParameterizedType;
    if-eqz v0, :L2
  .line 112
    check-cast p0, Ljava/lang/reflect/ParameterizedType;
  .line 113
    new-instance v0, Lcom/google/gson/internal/$Gson$Types$ParameterizedTypeImpl;
  .line 114
    invoke-interface { p0 }, Ljava/lang/reflect/ParameterizedType;->getOwnerType()Ljava/lang/reflect/Type;
    move-result-object v1
    invoke-interface { p0 }, Ljava/lang/reflect/ParameterizedType;->getRawType()Ljava/lang/reflect/Type;
    move-result-object v2
    invoke-interface { p0 }, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;
    move-result-object p0
    invoke-direct { v0, v1, v2, p0 }, Lcom/google/gson/internal/$Gson$Types$ParameterizedTypeImpl;-><init>(Ljava/lang/reflect/Type;Ljava/lang/reflect/Type;[Ljava/lang/reflect/Type;)V
    return-object v0
  :L2
  .line 116
    instance-of v0, p0, Ljava/lang/reflect/GenericArrayType;
    if-eqz v0, :L3
  .line 117
    check-cast p0, Ljava/lang/reflect/GenericArrayType;
  .line 118
    new-instance v0, Lcom/google/gson/internal/$Gson$Types$GenericArrayTypeImpl;
    invoke-interface { p0 }, Ljava/lang/reflect/GenericArrayType;->getGenericComponentType()Ljava/lang/reflect/Type;
    move-result-object p0
    invoke-direct { v0, p0 }, Lcom/google/gson/internal/$Gson$Types$GenericArrayTypeImpl;-><init>(Ljava/lang/reflect/Type;)V
    return-object v0
  :L3
  .line 120
    instance-of v0, p0, Ljava/lang/reflect/WildcardType;
    if-eqz v0, :L4
  .line 121
    check-cast p0, Ljava/lang/reflect/WildcardType;
  .line 122
    new-instance v0, Lcom/google/gson/internal/$Gson$Types$WildcardTypeImpl;
    invoke-interface { p0 }, Ljava/lang/reflect/WildcardType;->getUpperBounds()[Ljava/lang/reflect/Type;
    move-result-object v1
    invoke-interface { p0 }, Ljava/lang/reflect/WildcardType;->getLowerBounds()[Ljava/lang/reflect/Type;
    move-result-object p0
    invoke-direct { v0, v1, p0 }, Lcom/google/gson/internal/$Gson$Types$WildcardTypeImpl;-><init>([Ljava/lang/reflect/Type;[Ljava/lang/reflect/Type;)V
    return-object v0
  :L4
    return-object p0
.end method

.method static checkNotPrimitive(Ljava/lang/reflect/Type;)V
  .registers 2
  .line 487
    instance-of v0, p0, Ljava/lang/Class;
    if-eqz v0, :L1
    check-cast p0, Ljava/lang/Class;
    invoke-virtual { p0 }, Ljava/lang/Class;->isPrimitive()Z
    move-result p0
    if-nez p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    invoke-static { p0 }, Lcom/google/gson/internal/$Gson$Preconditions;->checkArgument(Z)V
    return-void
.end method

.method private static declaringClassOf(Ljava/lang/reflect/TypeVariable;)Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/reflect/TypeVariable<",
      "*>;)",
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
  .registers 2
  .line 482
    invoke-interface { p0 }, Ljava/lang/reflect/TypeVariable;->getGenericDeclaration()Ljava/lang/reflect/GenericDeclaration;
    move-result-object p0
  .line 483
    instance-of v0, p0, Ljava/lang/Class;
    if-eqz v0, :L0
    check-cast p0, Ljava/lang/Class;
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return-object p0
.end method

.method private static equal(Ljava/lang/Object;Ljava/lang/Object;)Z
  .registers 2
  .line 170
    invoke-static { p0, p1 }, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p0
    return p0
.end method

.method public static equals(Ljava/lang/reflect/Type;Ljava/lang/reflect/Type;)Z
  .registers 6
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
  .line 179
    instance-of v1, p0, Ljava/lang/Class;
    if-eqz v1, :L1
  .line 181
    invoke-virtual { p0, p1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p0
    return p0
  :L1
  .line 183
    instance-of v1, p0, Ljava/lang/reflect/ParameterizedType;
    const/4 v2, 0
    if-eqz v1, :L5
  .line 184
    instance-of v1, p1, Ljava/lang/reflect/ParameterizedType;
    if-nez v1, :L2
    return v2
  :L2
  .line 189
    check-cast p0, Ljava/lang/reflect/ParameterizedType;
  .line 190
    check-cast p1, Ljava/lang/reflect/ParameterizedType;
  .line 191
    invoke-interface { p0 }, Ljava/lang/reflect/ParameterizedType;->getOwnerType()Ljava/lang/reflect/Type;
    move-result-object v1
    invoke-interface { p1 }, Ljava/lang/reflect/ParameterizedType;->getOwnerType()Ljava/lang/reflect/Type;
    move-result-object v3
    invoke-static { v1, v3 }, Lcom/google/gson/internal/$Gson$Types;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
  .line 192
    invoke-interface { p0 }, Ljava/lang/reflect/ParameterizedType;->getRawType()Ljava/lang/reflect/Type;
    move-result-object v1
    invoke-interface { p1 }, Ljava/lang/reflect/ParameterizedType;->getRawType()Ljava/lang/reflect/Type;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
  .line 193
    invoke-interface { p0 }, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;
    move-result-object p0
    invoke-interface { p1 }, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;
    move-result-object p1
    invoke-static { p0, p1 }, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L3
    goto :L4
  :L3
    move v0, v2
  :L4
    return v0
  :L5
  .line 195
    instance-of v1, p0, Ljava/lang/reflect/GenericArrayType;
    if-eqz v1, :L7
  .line 196
    instance-of v0, p1, Ljava/lang/reflect/GenericArrayType;
    if-nez v0, :L6
    return v2
  :L6
  .line 200
    check-cast p0, Ljava/lang/reflect/GenericArrayType;
  .line 201
    check-cast p1, Ljava/lang/reflect/GenericArrayType;
  .line 202
    invoke-interface { p0 }, Ljava/lang/reflect/GenericArrayType;->getGenericComponentType()Ljava/lang/reflect/Type;
    move-result-object p0
    invoke-interface { p1 }, Ljava/lang/reflect/GenericArrayType;->getGenericComponentType()Ljava/lang/reflect/Type;
    move-result-object p1
    invoke-static { p0, p1 }, Lcom/google/gson/internal/$Gson$Types;->equals(Ljava/lang/reflect/Type;Ljava/lang/reflect/Type;)Z
    move-result p0
    return p0
  :L7
  .line 204
    instance-of v1, p0, Ljava/lang/reflect/WildcardType;
    if-eqz v1, :L11
  .line 205
    instance-of v1, p1, Ljava/lang/reflect/WildcardType;
    if-nez v1, :L8
    return v2
  :L8
  .line 209
    check-cast p0, Ljava/lang/reflect/WildcardType;
  .line 210
    check-cast p1, Ljava/lang/reflect/WildcardType;
  .line 211
    invoke-interface { p0 }, Ljava/lang/reflect/WildcardType;->getUpperBounds()[Ljava/lang/reflect/Type;
    move-result-object v1
    invoke-interface { p1 }, Ljava/lang/reflect/WildcardType;->getUpperBounds()[Ljava/lang/reflect/Type;
    move-result-object v3
    invoke-static { v1, v3 }, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L9
  .line 212
    invoke-interface { p0 }, Ljava/lang/reflect/WildcardType;->getLowerBounds()[Ljava/lang/reflect/Type;
    move-result-object p0
    invoke-interface { p1 }, Ljava/lang/reflect/WildcardType;->getLowerBounds()[Ljava/lang/reflect/Type;
    move-result-object p1
    invoke-static { p0, p1 }, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L9
    goto :L10
  :L9
    move v0, v2
  :L10
    return v0
  :L11
  .line 214
    instance-of v1, p0, Ljava/lang/reflect/TypeVariable;
    if-eqz v1, :L15
  .line 215
    instance-of v1, p1, Ljava/lang/reflect/TypeVariable;
    if-nez v1, :L12
    return v2
  :L12
  .line 218
    check-cast p0, Ljava/lang/reflect/TypeVariable;
  .line 219
    check-cast p1, Ljava/lang/reflect/TypeVariable;
  .line 220
    invoke-interface { p0 }, Ljava/lang/reflect/TypeVariable;->getGenericDeclaration()Ljava/lang/reflect/GenericDeclaration;
    move-result-object v1
    invoke-interface { p1 }, Ljava/lang/reflect/TypeVariable;->getGenericDeclaration()Ljava/lang/reflect/GenericDeclaration;
    move-result-object v3
    invoke-static { v1, v3 }, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L13
  .line 221
    invoke-interface { p0 }, Ljava/lang/reflect/TypeVariable;->getName()Ljava/lang/String;
    move-result-object p0
    invoke-interface { p1 }, Ljava/lang/reflect/TypeVariable;->getName()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L13
    goto :L14
  :L13
    move v0, v2
  :L14
    return v0
  :L15
    return v2
.end method

.method public static getArrayComponentType(Ljava/lang/reflect/Type;)Ljava/lang/reflect/Type;
  .registers 2
  .line 301
    instance-of v0, p0, Ljava/lang/reflect/GenericArrayType;
    if-eqz v0, :L0
  .line 302
    check-cast p0, Ljava/lang/reflect/GenericArrayType;
    invoke-interface { p0 }, Ljava/lang/reflect/GenericArrayType;->getGenericComponentType()Ljava/lang/reflect/Type;
    move-result-object p0
    goto :L1
  :L0
  .line 303
    check-cast p0, Ljava/lang/Class;
    invoke-virtual { p0 }, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;
    move-result-object p0
  :L1
    return-object p0
.end method

.method public static getCollectionElementType(Ljava/lang/reflect/Type;Ljava/lang/Class;)Ljava/lang/reflect/Type;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/reflect/Type;",
      "Ljava/lang/Class<",
      "*>;)",
      "Ljava/lang/reflect/Type;"
    }
  .end annotation
  .registers 3
  .line 312
    const-class v0, Ljava/util/Collection;
    invoke-static { p0, p1, v0 }, Lcom/google/gson/internal/$Gson$Types;->getSupertype(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/reflect/Type;
    move-result-object p0
  .line 314
    instance-of p1, p0, Ljava/lang/reflect/ParameterizedType;
    if-eqz p1, :L0
  .line 315
    check-cast p0, Ljava/lang/reflect/ParameterizedType;
    invoke-interface { p0 }, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;
    move-result-object p0
    const/4 p1, 0
    aget-object p0, p0, p1
    return-object p0
  :L0
  .line 317
    const-class p0, Ljava/lang/Object;
    return-object p0
.end method

.method private static getGenericSupertype(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/reflect/Type;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/reflect/Type;",
      "Ljava/lang/Class<",
      "*>;",
      "Ljava/lang/Class<",
      "*>;)",
      "Ljava/lang/reflect/Type;"
    }
  .end annotation
  .registers 6
    if-ne p2, p1, :L0
    return-object p0
  :L0
  .line 244
    invoke-virtual { p2 }, Ljava/lang/Class;->isInterface()Z
    move-result p0
    if-eqz p0, :L4
  .line 245
    invoke-virtual { p1 }, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;
    move-result-object p0
  .line 246
    array-length v0, p0
    const/4 v1, 0
  :L1
    if-ge v1, v0, :L4
  .line 247
    aget-object v2, p0, v1
    if-ne v2, p2, :L2
  .line 248
    invoke-virtual { p1 }, Ljava/lang/Class;->getGenericInterfaces()[Ljava/lang/reflect/Type;
    move-result-object p0
    aget-object p0, p0, v1
    return-object p0
  :L2
  .line 249
    invoke-virtual { p2, v2 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v2
    if-eqz v2, :L3
  .line 250
    invoke-virtual { p1 }, Ljava/lang/Class;->getGenericInterfaces()[Ljava/lang/reflect/Type;
    move-result-object p1
    aget-object p1, p1, v1
    aget-object p0, p0, v1
    invoke-static { p1, p0, p2 }, Lcom/google/gson/internal/$Gson$Types;->getGenericSupertype(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/reflect/Type;
    move-result-object p0
    return-object p0
  :L3
    add-int/lit8 v1, v1, 1
    goto :L1
  :L4
  .line 256
    invoke-virtual { p1 }, Ljava/lang/Class;->isInterface()Z
    move-result p0
    if-nez p0, :L8
  :L5
  .line 257
    const-class p0, Ljava/lang/Object;
    if-eq p1, p0, :L8
  .line 258
    invoke-virtual { p1 }, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;
    move-result-object p0
    if-ne p0, p2, :L6
  .line 260
    invoke-virtual { p1 }, Ljava/lang/Class;->getGenericSuperclass()Ljava/lang/reflect/Type;
    move-result-object p0
    return-object p0
  :L6
  .line 261
    invoke-virtual { p2, p0 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v0
    if-eqz v0, :L7
  .line 262
    invoke-virtual { p1 }, Ljava/lang/Class;->getGenericSuperclass()Ljava/lang/reflect/Type;
    move-result-object p1
    invoke-static { p1, p0, p2 }, Lcom/google/gson/internal/$Gson$Types;->getGenericSupertype(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/reflect/Type;
    move-result-object p0
    return-object p0
  :L7
    move-object p1, p0
    goto :L5
  :L8
    return-object p2
.end method

.method public static getMapKeyAndValueTypes(Ljava/lang/reflect/Type;Ljava/lang/Class;)[Ljava/lang/reflect/Type;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/reflect/Type;",
      "Ljava/lang/Class<",
      "*>;)[",
      "Ljava/lang/reflect/Type;"
    }
  .end annotation
  .registers 6
  .line 330
    const-class v0, Ljava/util/Properties;
    const/4 v1, 1
    const/4 v2, 0
    const/4 v3, 2
    if-ne p0, v0, :L0
  .line 331
    new-array p0, v3, [Ljava/lang/reflect/Type;
    const-class p1, Ljava/lang/String;
    aput-object p1, p0, v2
    const-class p1, Ljava/lang/String;
    aput-object p1, p0, v1
    return-object p0
  :L0
  .line 334
    const-class v0, Ljava/util/Map;
    invoke-static { p0, p1, v0 }, Lcom/google/gson/internal/$Gson$Types;->getSupertype(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/reflect/Type;
    move-result-object p0
  .line 336
    instance-of p1, p0, Ljava/lang/reflect/ParameterizedType;
    if-eqz p1, :L1
  .line 337
    check-cast p0, Ljava/lang/reflect/ParameterizedType;
  .line 338
    invoke-interface { p0 }, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;
    move-result-object p0
    return-object p0
  :L1
  .line 340
    new-array p0, v3, [Ljava/lang/reflect/Type;
    const-class p1, Ljava/lang/Object;
    aput-object p1, p0, v2
    const-class p1, Ljava/lang/Object;
    aput-object p1, p0, v1
    return-object p0
.end method

.method public static getRawType(Ljava/lang/reflect/Type;)Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/reflect/Type;",
      ")",
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
  .registers 5
  .line 131
    instance-of v0, p0, Ljava/lang/Class;
    if-eqz v0, :L0
  .line 133
    check-cast p0, Ljava/lang/Class;
    return-object p0
  :L0
  .line 135
    instance-of v0, p0, Ljava/lang/reflect/ParameterizedType;
    if-eqz v0, :L1
  .line 136
    check-cast p0, Ljava/lang/reflect/ParameterizedType;
  .line 140
    invoke-interface { p0 }, Ljava/lang/reflect/ParameterizedType;->getRawType()Ljava/lang/reflect/Type;
    move-result-object p0
  .line 141
    instance-of v0, p0, Ljava/lang/Class;
    invoke-static { v0 }, Lcom/google/gson/internal/$Gson$Preconditions;->checkArgument(Z)V
  .line 142
    check-cast p0, Ljava/lang/Class;
    return-object p0
  :L1
  .line 144
    instance-of v0, p0, Ljava/lang/reflect/GenericArrayType;
    const/4 v1, 0
    if-eqz v0, :L2
  .line 145
    check-cast p0, Ljava/lang/reflect/GenericArrayType;
    invoke-interface { p0 }, Ljava/lang/reflect/GenericArrayType;->getGenericComponentType()Ljava/lang/reflect/Type;
    move-result-object p0
  .line 146
    invoke-static { p0 }, Lcom/google/gson/internal/$Gson$Types;->getRawType(Ljava/lang/reflect/Type;)Ljava/lang/Class;
    move-result-object p0
    invoke-static { p0, v1 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object p0
    return-object p0
  :L2
  .line 148
    instance-of v0, p0, Ljava/lang/reflect/TypeVariable;
    if-eqz v0, :L3
  .line 151
    const-class p0, Ljava/lang/Object;
    return-object p0
  :L3
  .line 153
    instance-of v0, p0, Ljava/lang/reflect/WildcardType;
    if-eqz v0, :L4
  .line 154
    check-cast p0, Ljava/lang/reflect/WildcardType;
    invoke-interface { p0 }, Ljava/lang/reflect/WildcardType;->getUpperBounds()[Ljava/lang/reflect/Type;
    move-result-object p0
  .line 157
    aget-object p0, p0, v1
    invoke-static { p0 }, Lcom/google/gson/internal/$Gson$Types;->getRawType(Ljava/lang/reflect/Type;)Ljava/lang/Class;
    move-result-object p0
    return-object p0
  :L4
    if-nez p0, :L5
  .line 160
    const-string v0, "null"
    goto :L6
  :L5
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
  :L6
  .line 161
    new-instance v1, Ljava/lang/IllegalArgumentException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Expected a Class, ParameterizedType, or GenericArrayType, but <"
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v2, "> is of type "
    invoke-virtual { p0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v1, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method private static getSupertype(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/reflect/Type;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/reflect/Type;",
      "Ljava/lang/Class<",
      "*>;",
      "Ljava/lang/Class<",
      "*>;)",
      "Ljava/lang/reflect/Type;"
    }
  .end annotation
  .registers 4
  .line 280
    instance-of v0, p0, Ljava/lang/reflect/WildcardType;
    if-eqz v0, :L0
  .line 283
    check-cast p0, Ljava/lang/reflect/WildcardType;
    invoke-interface { p0 }, Ljava/lang/reflect/WildcardType;->getUpperBounds()[Ljava/lang/reflect/Type;
    move-result-object p0
    const/4 v0, 0
  .line 286
    aget-object p0, p0, v0
  :L0
  .line 288
    invoke-virtual { p2, p1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v0
    invoke-static { v0 }, Lcom/google/gson/internal/$Gson$Preconditions;->checkArgument(Z)V
  .line 292
    invoke-static { p0, p1, p2 }, Lcom/google/gson/internal/$Gson$Types;->getGenericSupertype(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/reflect/Type;
    move-result-object p2
  .line 289
    invoke-static { p0, p1, p2 }, Lcom/google/gson/internal/$Gson$Types;->resolve(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/reflect/Type;)Ljava/lang/reflect/Type;
    move-result-object p0
    return-object p0
.end method

.method private static indexOf([Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 5
  .line 469
    array-length v0, p0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L2
  .line 470
    aget-object v2, p0, v1
    invoke-virtual { p1, v2 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L1
    return v1
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
  .line 474
    new-instance p0, Ljava/util/NoSuchElementException;
    invoke-direct { p0 }, Ljava/util/NoSuchElementException;-><init>()V
    throw p0
.end method

.method public static varargs newParameterizedTypeWithOwner(Ljava/lang/reflect/Type;Ljava/lang/reflect/Type;[Ljava/lang/reflect/Type;)Ljava/lang/reflect/ParameterizedType;
  .registers 4
  .line 60
    new-instance v0, Lcom/google/gson/internal/$Gson$Types$ParameterizedTypeImpl;
    invoke-direct { v0, p0, p1, p2 }, Lcom/google/gson/internal/$Gson$Types$ParameterizedTypeImpl;-><init>(Ljava/lang/reflect/Type;Ljava/lang/reflect/Type;[Ljava/lang/reflect/Type;)V
    return-object v0
.end method

.method public static requiresOwnerType(Ljava/lang/reflect/Type;)Z
  .registers 3
  .line 498
    instance-of v0, p0, Ljava/lang/Class;
    const/4 v1, 0
    if-eqz v0, :L0
  .line 499
    check-cast p0, Ljava/lang/Class;
  .line 500
    invoke-virtual { p0 }, Ljava/lang/Class;->getModifiers()I
    move-result v0
    invoke-static { v0 }, Ljava/lang/reflect/Modifier;->isStatic(I)Z
    move-result v0
    if-nez v0, :L0
  .line 501
    invoke-virtual { p0 }, Ljava/lang/Class;->getDeclaringClass()Ljava/lang/Class;
    move-result-object p0
    if-eqz p0, :L0
    const/4 v1, 1
  :L0
    return v1
.end method

.method public static resolve(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/reflect/Type;)Ljava/lang/reflect/Type;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/reflect/Type;",
      "Ljava/lang/Class<",
      "*>;",
      "Ljava/lang/reflect/Type;",
      ")",
      "Ljava/lang/reflect/Type;"
    }
  .end annotation
  .registers 4
  .line 345
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    invoke-static { p0, p1, p2, v0 }, Lcom/google/gson/internal/$Gson$Types;->resolve(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/reflect/Type;Ljava/util/Map;)Ljava/lang/reflect/Type;
    move-result-object p0
    return-object p0
.end method

.method private static resolve(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/reflect/Type;Ljava/util/Map;)Ljava/lang/reflect/Type;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/reflect/Type;",
      "Ljava/lang/Class<",
      "*>;",
      "Ljava/lang/reflect/Type;",
      "Ljava/util/Map<",
      "Ljava/lang/reflect/TypeVariable<",
      "*>;",
      "Ljava/lang/reflect/Type;",
      ">;)",
      "Ljava/lang/reflect/Type;"
    }
  .end annotation
  .registers 13
    const/4 v0, 0
  :L0
  .line 356
    instance-of v1, p2, Ljava/lang/reflect/TypeVariable;
    if-eqz v1, :L5
  .line 357
    move-object v1, p2
    check-cast v1, Ljava/lang/reflect/TypeVariable;
  .line 358
    invoke-interface { p3, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/reflect/Type;
    if-eqz v2, :L3
  .line 361
    sget-object p0, Ljava/lang/Void;->TYPE:Ljava/lang/Class;
    if-ne v2, p0, :L1
    goto :L2
  :L1
    move-object p2, v2
  :L2
    return-object p2
  :L3
  .line 365
    sget-object p2, Ljava/lang/Void;->TYPE:Ljava/lang/Class;
    invoke-interface { p3, v1, p2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    if-nez v0, :L4
    move-object v0, v1
  :L4
  .line 370
    invoke-static { p0, p1, v1 }, Lcom/google/gson/internal/$Gson$Types;->resolveTypeVariable(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/reflect/TypeVariable;)Ljava/lang/reflect/Type;
    move-result-object p2
    if-ne p2, v1, :L0
    goto/16 :L17
  :L5
  .line 375
    instance-of v1, p2, Ljava/lang/Class;
    if-eqz v1, :L8
    move-object v1, p2
    check-cast v1, Ljava/lang/Class;
    invoke-virtual { v1 }, Ljava/lang/Class;->isArray()Z
    move-result v2
    if-eqz v2, :L8
  .line 377
    invoke-virtual { v1 }, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;
    move-result-object p2
  .line 379
    invoke-static { p0, p1, p2, p3 }, Lcom/google/gson/internal/$Gson$Types;->resolve(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/reflect/Type;Ljava/util/Map;)Ljava/lang/reflect/Type;
    move-result-object p0
  .line 380
    invoke-static { p2, p0 }, Lcom/google/gson/internal/$Gson$Types;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L6
    move-object p2, v1
    goto/16 :L17
  :L6
    invoke-static { p0 }, Lcom/google/gson/internal/$Gson$Types;->arrayOf(Ljava/lang/reflect/Type;)Ljava/lang/reflect/GenericArrayType;
    move-result-object p0
  :L7
    move-object p2, p0
    goto/16 :L17
  :L8
  .line 383
    instance-of v1, p2, Ljava/lang/reflect/GenericArrayType;
    if-eqz v1, :L10
  .line 384
    check-cast p2, Ljava/lang/reflect/GenericArrayType;
  .line 385
    invoke-interface { p2 }, Ljava/lang/reflect/GenericArrayType;->getGenericComponentType()Ljava/lang/reflect/Type;
    move-result-object v1
  .line 387
    invoke-static { p0, p1, v1, p3 }, Lcom/google/gson/internal/$Gson$Types;->resolve(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/reflect/Type;Ljava/util/Map;)Ljava/lang/reflect/Type;
    move-result-object p0
  .line 388
    invoke-static { v1, p0 }, Lcom/google/gson/internal/$Gson$Types;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L9
    goto/16 :L17
  :L9
    invoke-static { p0 }, Lcom/google/gson/internal/$Gson$Types;->arrayOf(Ljava/lang/reflect/Type;)Ljava/lang/reflect/GenericArrayType;
    move-result-object p0
    goto :L7
  :L10
  .line 391
    instance-of v1, p2, Ljava/lang/reflect/ParameterizedType;
    const/4 v2, 0
    const/4 v3, 1
    if-eqz v1, :L15
  .line 392
    check-cast p2, Ljava/lang/reflect/ParameterizedType;
  .line 393
    invoke-interface { p2 }, Ljava/lang/reflect/ParameterizedType;->getOwnerType()Ljava/lang/reflect/Type;
    move-result-object v1
  .line 394
    invoke-static { p0, p1, v1, p3 }, Lcom/google/gson/internal/$Gson$Types;->resolve(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/reflect/Type;Ljava/util/Map;)Ljava/lang/reflect/Type;
    move-result-object v4
  .line 395
    invoke-static { v4, v1 }, Lcom/google/gson/internal/$Gson$Types;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    xor-int/2addr v1, v3
  .line 397
    invoke-interface { p2 }, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;
    move-result-object v5
  .line 398
    array-length v6, v5
  :L11
    if-ge v2, v6, :L14
  .line 399
    aget-object v7, v5, v2
  .line 400
    invoke-static { p0, p1, v7, p3 }, Lcom/google/gson/internal/$Gson$Types;->resolve(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/reflect/Type;Ljava/util/Map;)Ljava/lang/reflect/Type;
    move-result-object v7
  .line 401
    aget-object v8, v5, v2
    invoke-static { v7, v8 }, Lcom/google/gson/internal/$Gson$Types;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v8
    if-nez v8, :L13
    if-nez v1, :L12
  .line 403
    invoke-virtual { v5 }, [Ljava/lang/reflect/Type;->clone()Ljava/lang/Object;
    move-result-object v1
    move-object v5, v1
    check-cast v5, [Ljava/lang/reflect/Type;
    move v1, v3
  :L12
  .line 406
    aput-object v7, v5, v2
  :L13
    add-int/lit8 v2, v2, 1
    goto :L11
  :L14
    if-eqz v1, :L17
  .line 412
    invoke-interface { p2 }, Ljava/lang/reflect/ParameterizedType;->getRawType()Ljava/lang/reflect/Type;
    move-result-object p0
    invoke-static { v4, p0, v5 }, Lcom/google/gson/internal/$Gson$Types;->newParameterizedTypeWithOwner(Ljava/lang/reflect/Type;Ljava/lang/reflect/Type;[Ljava/lang/reflect/Type;)Ljava/lang/reflect/ParameterizedType;
    move-result-object p0
    goto :L7
  :L15
  .line 416
    instance-of v1, p2, Ljava/lang/reflect/WildcardType;
    if-eqz v1, :L17
  .line 417
    check-cast p2, Ljava/lang/reflect/WildcardType;
  .line 418
    invoke-interface { p2 }, Ljava/lang/reflect/WildcardType;->getLowerBounds()[Ljava/lang/reflect/Type;
    move-result-object v1
  .line 419
    invoke-interface { p2 }, Ljava/lang/reflect/WildcardType;->getUpperBounds()[Ljava/lang/reflect/Type;
    move-result-object v4
  .line 421
    array-length v5, v1
    if-ne v5, v3, :L16
  .line 422
    aget-object v3, v1, v2
  .line 423
    invoke-static { p0, p1, v3, p3 }, Lcom/google/gson/internal/$Gson$Types;->resolve(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/reflect/Type;Ljava/util/Map;)Ljava/lang/reflect/Type;
    move-result-object p0
  .line 424
    aget-object p1, v1, v2
    if-eq p0, p1, :L17
  .line 425
    invoke-static { p0 }, Lcom/google/gson/internal/$Gson$Types;->supertypeOf(Ljava/lang/reflect/Type;)Ljava/lang/reflect/WildcardType;
    move-result-object p2
    goto :L17
  :L16
  .line 428
    array-length v1, v4
    if-ne v1, v3, :L17
  .line 429
    aget-object v1, v4, v2
  .line 430
    invoke-static { p0, p1, v1, p3 }, Lcom/google/gson/internal/$Gson$Types;->resolve(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/reflect/Type;Ljava/util/Map;)Ljava/lang/reflect/Type;
    move-result-object p0
  .line 431
    aget-object p1, v4, v2
    if-eq p0, p1, :L17
  .line 432
    invoke-static { p0 }, Lcom/google/gson/internal/$Gson$Types;->subtypeOf(Ljava/lang/reflect/Type;)Ljava/lang/reflect/WildcardType;
    move-result-object p2
  :L17
    if-eqz v0, :L18
  .line 445
    invoke-interface { p3, v0, p2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L18
    return-object p2
.end method

.method private static resolveTypeVariable(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/reflect/TypeVariable;)Ljava/lang/reflect/Type;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/reflect/Type;",
      "Ljava/lang/Class<",
      "*>;",
      "Ljava/lang/reflect/TypeVariable<",
      "*>;)",
      "Ljava/lang/reflect/Type;"
    }
  .end annotation
  .registers 4
  .line 452
    invoke-static { p2 }, Lcom/google/gson/internal/$Gson$Types;->declaringClassOf(Ljava/lang/reflect/TypeVariable;)Ljava/lang/Class;
    move-result-object v0
    if-nez v0, :L0
    return-object p2
  :L0
  .line 459
    invoke-static { p0, p1, v0 }, Lcom/google/gson/internal/$Gson$Types;->getGenericSupertype(Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/Class;)Ljava/lang/reflect/Type;
    move-result-object p0
  .line 460
    instance-of p1, p0, Ljava/lang/reflect/ParameterizedType;
    if-eqz p1, :L1
  .line 461
    invoke-virtual { v0 }, Ljava/lang/Class;->getTypeParameters()[Ljava/lang/reflect/TypeVariable;
    move-result-object p1
    invoke-static { p1, p2 }, Lcom/google/gson/internal/$Gson$Types;->indexOf([Ljava/lang/Object;Ljava/lang/Object;)I
    move-result p1
  .line 462
    check-cast p0, Ljava/lang/reflect/ParameterizedType;
    invoke-interface { p0 }, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;
    move-result-object p0
    aget-object p0, p0, p1
    return-object p0
  :L1
    return-object p2
.end method

.method public static subtypeOf(Ljava/lang/reflect/Type;)Ljava/lang/reflect/WildcardType;
  .registers 3
  .line 80
    instance-of v0, p0, Ljava/lang/reflect/WildcardType;
    if-eqz v0, :L0
  .line 81
    check-cast p0, Ljava/lang/reflect/WildcardType;
    invoke-interface { p0 }, Ljava/lang/reflect/WildcardType;->getUpperBounds()[Ljava/lang/reflect/Type;
    move-result-object p0
    goto :L1
  :L0
    const/4 v0, 1
  .line 83
    new-array v0, v0, [Ljava/lang/reflect/Type;
    const/4 v1, 0
    aput-object p0, v0, v1
    move-object p0, v0
  :L1
  .line 85
    new-instance v0, Lcom/google/gson/internal/$Gson$Types$WildcardTypeImpl;
    sget-object v1, Lcom/google/gson/internal/$Gson$Types;->EMPTY_TYPE_ARRAY:[Ljava/lang/reflect/Type;
    invoke-direct { v0, p0, v1 }, Lcom/google/gson/internal/$Gson$Types$WildcardTypeImpl;-><init>([Ljava/lang/reflect/Type;[Ljava/lang/reflect/Type;)V
    return-object v0
.end method

.method public static supertypeOf(Ljava/lang/reflect/Type;)Ljava/lang/reflect/WildcardType;
  .registers 5
  .line 94
    instance-of v0, p0, Ljava/lang/reflect/WildcardType;
    const/4 v1, 0
    const/4 v2, 1
    if-eqz v0, :L0
  .line 95
    check-cast p0, Ljava/lang/reflect/WildcardType;
    invoke-interface { p0 }, Ljava/lang/reflect/WildcardType;->getLowerBounds()[Ljava/lang/reflect/Type;
    move-result-object p0
    goto :L1
  :L0
  .line 97
    new-array v0, v2, [Ljava/lang/reflect/Type;
    aput-object p0, v0, v1
    move-object p0, v0
  :L1
  .line 99
    new-instance v0, Lcom/google/gson/internal/$Gson$Types$WildcardTypeImpl;
    new-array v2, v2, [Ljava/lang/reflect/Type;
    const-class v3, Ljava/lang/Object;
    aput-object v3, v2, v1
    invoke-direct { v0, v2, p0 }, Lcom/google/gson/internal/$Gson$Types$WildcardTypeImpl;-><init>([Ljava/lang/reflect/Type;[Ljava/lang/reflect/Type;)V
    return-object v0
.end method

.method public static typeToString(Ljava/lang/reflect/Type;)Ljava/lang/String;
  .registers 2
  .line 230
    instance-of v0, p0, Ljava/lang/Class;
    if-eqz v0, :L0
    check-cast p0, Ljava/lang/Class;
    invoke-virtual { p0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object p0
    goto :L1
  :L0
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
  :L1
    return-object p0
.end method
