.class public final Lcom/blankj/utilcode/util/ObjectUtils;
.super Ljava/lang/Object;
.source "ObjectUtils.java"

.method private constructor <init>()V
  .registers 3
  .line 30
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 31
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static compare(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(TT;TT;",
      "Ljava/util/Comparator<",
      "-TT;>;)I"
    }
  .end annotation
  .registers 3
    if-ne p0, p1, :L0
    const/4 p0, 0
    goto :L1
  :L0
  .line 198
    invoke-interface { p2, p0, p1 }, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I
    move-result p0
  :L1
    return p0
.end method

.method public static equals(Ljava/lang/Object;Ljava/lang/Object;)Z
  .registers 2
    if-eq p0, p1, :L1
    if-eqz p0, :L0
  .line 188
    invoke-virtual { p0, p1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method public static getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(TT;TT;)TT;"
    }
  .end annotation
  .registers 2
    if-nez p0, :L0
    return-object p1
  :L0
    return-object p0
.end method

.method public static hashCode(Ljava/lang/Object;)I
  .registers 1
    if-eqz p0, :L0
  .line 270
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result p0
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static varargs hashCodes([Ljava/lang/Object;)I
  .registers 1
  .line 277
    invoke-static { p0 }, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I
    move-result p0
    return p0
.end method

.method public static isEmpty(Landroid/util/LongSparseArray;)Z
  .registers 1
    if-eqz p0, :L1
  .line 124
    invoke-virtual { p0 }, Landroid/util/LongSparseArray;->size()I
    move-result p0
    if-nez p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method public static isEmpty(Landroid/util/SparseArray;)Z
  .registers 1
    if-eqz p0, :L1
  .line 102
    invoke-virtual { p0 }, Landroid/util/SparseArray;->size()I
    move-result p0
    if-nez p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method public static isEmpty(Landroid/util/SparseBooleanArray;)Z
  .registers 1
    if-eqz p0, :L1
  .line 106
    invoke-virtual { p0 }, Landroid/util/SparseBooleanArray;->size()I
    move-result p0
    if-nez p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method public static isEmpty(Landroid/util/SparseIntArray;)Z
  .registers 1
    if-eqz p0, :L1
  .line 110
    invoke-virtual { p0 }, Landroid/util/SparseIntArray;->size()I
    move-result p0
    if-nez p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method public static isEmpty(Landroid/util/SparseLongArray;)Z
  .registers 1
    if-eqz p0, :L1
  .line 119
    invoke-virtual { p0 }, Landroid/util/SparseLongArray;->size()I
    move-result p0
    if-nez p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method public static isEmpty(Landroidx/collection/LongSparseArray;)Z
  .registers 1
    if-eqz p0, :L1
  .line 114
    invoke-virtual { p0 }, Landroidx/collection/LongSparseArray;->size()I
    move-result p0
    if-nez p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method public static isEmpty(Landroidx/collection/SimpleArrayMap;)Z
  .registers 1
    if-eqz p0, :L1
  .line 98
    invoke-virtual { p0 }, Landroidx/collection/SimpleArrayMap;->isEmpty()Z
    move-result p0
    if-eqz p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method public static isEmpty(Ljava/lang/CharSequence;)Z
  .registers 1
    if-eqz p0, :L1
  .line 86
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result p0
    if-nez p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method public static isEmpty(Ljava/lang/Object;)Z
  .registers 3
    const/4 v0, 1
    if-nez p0, :L0
    return v0
  :L0
  .line 44
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->isArray()Z
    move-result v1
    if-eqz v1, :L1
    invoke-static { p0 }, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I
    move-result v1
    if-nez v1, :L1
    return v0
  :L1
  .line 47
    instance-of v1, p0, Ljava/lang/CharSequence;
    if-eqz v1, :L2
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v1
    if-nez v1, :L2
    return v0
  :L2
  .line 50
    instance-of v1, p0, Ljava/util/Collection;
    if-eqz v1, :L3
    move-object v1, p0
    check-cast v1, Ljava/util/Collection;
    invoke-interface { v1 }, Ljava/util/Collection;->isEmpty()Z
    move-result v1
    if-eqz v1, :L3
    return v0
  :L3
  .line 53
    instance-of v1, p0, Ljava/util/Map;
    if-eqz v1, :L4
    move-object v1, p0
    check-cast v1, Ljava/util/Map;
    invoke-interface { v1 }, Ljava/util/Map;->isEmpty()Z
    move-result v1
    if-eqz v1, :L4
    return v0
  :L4
  .line 56
    instance-of v1, p0, Landroidx/collection/SimpleArrayMap;
    if-eqz v1, :L5
    move-object v1, p0
    check-cast v1, Landroidx/collection/SimpleArrayMap;
    invoke-virtual { v1 }, Landroidx/collection/SimpleArrayMap;->isEmpty()Z
    move-result v1
    if-eqz v1, :L5
    return v0
  :L5
  .line 59
    instance-of v1, p0, Landroid/util/SparseArray;
    if-eqz v1, :L6
    move-object v1, p0
    check-cast v1, Landroid/util/SparseArray;
    invoke-virtual { v1 }, Landroid/util/SparseArray;->size()I
    move-result v1
    if-nez v1, :L6
    return v0
  :L6
  .line 62
    instance-of v1, p0, Landroid/util/SparseBooleanArray;
    if-eqz v1, :L7
    move-object v1, p0
    check-cast v1, Landroid/util/SparseBooleanArray;
    invoke-virtual { v1 }, Landroid/util/SparseBooleanArray;->size()I
    move-result v1
    if-nez v1, :L7
    return v0
  :L7
  .line 65
    instance-of v1, p0, Landroid/util/SparseIntArray;
    if-eqz v1, :L8
    move-object v1, p0
    check-cast v1, Landroid/util/SparseIntArray;
    invoke-virtual { v1 }, Landroid/util/SparseIntArray;->size()I
    move-result v1
    if-nez v1, :L8
    return v0
  :L8
  .line 69
    instance-of v1, p0, Landroid/util/SparseLongArray;
    if-eqz v1, :L9
    move-object v1, p0
    check-cast v1, Landroid/util/SparseLongArray;
    invoke-virtual { v1 }, Landroid/util/SparseLongArray;->size()I
    move-result v1
    if-nez v1, :L9
    return v0
  :L9
  .line 73
    instance-of v1, p0, Landroidx/collection/LongSparseArray;
    if-eqz v1, :L10
    move-object v1, p0
    check-cast v1, Landroidx/collection/LongSparseArray;
    invoke-virtual { v1 }, Landroidx/collection/LongSparseArray;->size()I
    move-result v1
    if-nez v1, :L10
    return v0
  :L10
  .line 77
    instance-of v1, p0, Landroid/util/LongSparseArray;
    if-eqz v1, :L11
    check-cast p0, Landroid/util/LongSparseArray;
  .line 78
    invoke-virtual { p0 }, Landroid/util/LongSparseArray;->size()I
    move-result p0
    if-nez p0, :L11
    return v0
  :L11
    const/4 p0, 0
    return p0
.end method

.method public static isEmpty(Ljava/util/Collection;)Z
  .registers 1
    if-eqz p0, :L1
  .line 90
    invoke-interface { p0 }, Ljava/util/Collection;->isEmpty()Z
    move-result p0
    if-eqz p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method public static isEmpty(Ljava/util/Map;)Z
  .registers 1
    if-eqz p0, :L1
  .line 94
    invoke-interface { p0 }, Ljava/util/Map;->isEmpty()Z
    move-result p0
    if-eqz p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method public static isNotEmpty(Landroid/util/LongSparseArray;)Z
  .registers 1
  .line 177
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ObjectUtils;->isEmpty(Landroid/util/LongSparseArray;)Z
    move-result p0
    xor-int/lit8 p0, p0, 1
    return p0
.end method

.method public static isNotEmpty(Landroid/util/SparseArray;)Z
  .registers 1
  .line 155
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ObjectUtils;->isEmpty(Landroid/util/SparseArray;)Z
    move-result p0
    xor-int/lit8 p0, p0, 1
    return p0
.end method

.method public static isNotEmpty(Landroid/util/SparseBooleanArray;)Z
  .registers 1
  .line 159
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ObjectUtils;->isEmpty(Landroid/util/SparseBooleanArray;)Z
    move-result p0
    xor-int/lit8 p0, p0, 1
    return p0
.end method

.method public static isNotEmpty(Landroid/util/SparseIntArray;)Z
  .registers 1
  .line 163
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ObjectUtils;->isEmpty(Landroid/util/SparseIntArray;)Z
    move-result p0
    xor-int/lit8 p0, p0, 1
    return p0
.end method

.method public static isNotEmpty(Landroid/util/SparseLongArray;)Z
  .registers 1
  .line 172
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ObjectUtils;->isEmpty(Landroid/util/SparseLongArray;)Z
    move-result p0
    xor-int/lit8 p0, p0, 1
    return p0
.end method

.method public static isNotEmpty(Landroidx/collection/LongSparseArray;)Z
  .registers 1
  .line 167
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ObjectUtils;->isEmpty(Landroidx/collection/LongSparseArray;)Z
    move-result p0
    xor-int/lit8 p0, p0, 1
    return p0
.end method

.method public static isNotEmpty(Landroidx/collection/SimpleArrayMap;)Z
  .registers 1
  .line 151
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ObjectUtils;->isEmpty(Landroidx/collection/SimpleArrayMap;)Z
    move-result p0
    xor-int/lit8 p0, p0, 1
    return p0
.end method

.method public static isNotEmpty(Ljava/lang/CharSequence;)Z
  .registers 1
  .line 139
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ObjectUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p0
    xor-int/lit8 p0, p0, 1
    return p0
.end method

.method public static isNotEmpty(Ljava/lang/Object;)Z
  .registers 1
  .line 134
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ObjectUtils;->isEmpty(Ljava/lang/Object;)Z
    move-result p0
    xor-int/lit8 p0, p0, 1
    return p0
.end method

.method public static isNotEmpty(Ljava/util/Collection;)Z
  .registers 1
  .line 143
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ObjectUtils;->isEmpty(Ljava/util/Collection;)Z
    move-result p0
    xor-int/lit8 p0, p0, 1
    return p0
.end method

.method public static isNotEmpty(Ljava/util/Map;)Z
  .registers 1
  .line 147
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ObjectUtils;->isEmpty(Ljava/util/Map;)Z
    move-result p0
    xor-int/lit8 p0, p0, 1
    return p0
.end method

.method public static requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(TT;)TT;"
    }
  .end annotation
  .registers 1
  .line 205
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    return-object p0
.end method

.method public static requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(TT;",
      "Ljava/lang/String;",
      ")TT;"
    }
  .end annotation
  .registers 2
    if-eqz p0, :L0
    return-object p0
  :L0
  .line 214
    new-instance p0, Ljava/lang/NullPointerException;
    invoke-direct { p0, p1 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static varargs requireNonNulls([Ljava/lang/Object;)V
  .registers 4
  .line 225
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
  .line 226
    array-length v0, p0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
    aget-object v2, p0, v1
  .line 227
    invoke-virtual { v2 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
.end method

.method public static toString(Ljava/lang/Object;)Ljava/lang/String;
  .registers 1
  .line 251
    invoke-static { p0 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static toString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
  .registers 2
    if-eqz p0, :L0
  .line 260
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
  :L0
    return-object p1
.end method
