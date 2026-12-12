.class public final Lcom/google/zxing/oned/rss/RSSUtils;
.super Ljava/lang/Object;
.source "RSSUtils.java"

.method private constructor <init>()V
  .registers 1
  .line 22
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static combins(II)I
  .registers 6
    sub-int v0, p0, p1
    if-le v0, p1, :L0
    move v3, v0
    move v0, p1
    move p1, v3
  :L0
    const/4 v1, 1
    move v2, v1
  :L1
    if-le p0, p1, :L3
    mul-int/2addr v1, p0
    if-gt v2, v0, :L2
  .line 76
    div-int/2addr v1, v2
    add-int/lit8 v2, v2, 1
  :L2
    add-int/lit8 p0, p0, -1
    goto :L1
  :L3
    if-gt v2, v0, :L4
  .line 81
    div-int/2addr v1, v2
    add-int/lit8 v2, v2, 1
    goto :L3
  :L4
    return v1
.end method

.method public static getRSSvalue([IIZ)I
  .registers 21
    move-object/from16 v0, p0
    move/from16 v1, p1
  .line 26
    array-length v2, v0
    const/4 v4, 0
    const/4 v5, 0
  :L0
    if-ge v4, v2, :L1
    aget v6, v0, v4
    add-int/2addr v5, v6
    add-int/lit8 v4, v4, 1
    goto :L0
  :L1
  .line 31
    array-length v2, v0
    const/4 v4, 0
    const/4 v6, 0
    const/4 v7, 0
  :L2
    add-int/lit8 v8, v2, -1
    if-ge v4, v8, :L10
    const/4 v9, 1
    shl-int v10, v9, v4
    or-int/2addr v7, v10
    move v11, v9
  :L3
  .line 35
    aget v12, v0, v4
    if-ge v11, v12, :L9
    sub-int v12, v5, v11
    add-int/lit8 v13, v12, -1
    sub-int v14, v2, v4
    add-int/lit8 v15, v14, -2
  .line 37
    invoke-static { v13, v15 }, Lcom/google/zxing/oned/rss/RSSUtils;->combins(II)I
    move-result v13
    if-eqz p2, :L4
    if-nez v7, :L4
    add-int/lit8 v3, v14, -1
    sub-int v9, v12, v3
    if-lt v9, v3, :L4
    sub-int v3, v12, v14
  .line 40
    invoke-static { v3, v15 }, Lcom/google/zxing/oned/rss/RSSUtils;->combins(II)I
    move-result v3
    sub-int/2addr v13, v3
  :L4
    add-int/lit8 v3, v14, -1
    const/4 v9, 1
    if-le v3, v9, :L7
    sub-int v3, v12, v15
    const/4 v15, 0
  :L5
    if-le v3, v1, :L6
    sub-int v16, v12, v3
    move/from16 v17, v9
    add-int/lit8 v9, v16, -1
    add-int/lit8 v0, v14, -3
  .line 47
    invoke-static { v9, v0 }, Lcom/google/zxing/oned/rss/RSSUtils;->combins(II)I
    move-result v0
    add-int/2addr v15, v0
    add-int/lit8 v3, v3, -1
    move-object/from16 v0, p0
    move/from16 v9, v17
    goto :L5
  :L6
    move/from16 v17, v9
    sub-int v0, v8, v4
    mul-int/2addr v15, v0
    sub-int/2addr v13, v15
    goto :L8
  :L7
    move/from16 v17, v9
    if-le v12, v1, :L8
    add-int/lit8 v13, v13, -1
  :L8
    add-int/2addr v6, v13
    add-int/lit8 v11, v11, 1
    not-int v0, v10
    and-int/2addr v7, v0
    move-object/from16 v0, p0
    move/from16 v9, v17
    goto :L3
  :L9
    sub-int/2addr v5, v11
    add-int/lit8 v4, v4, 1
    move-object/from16 v0, p0
    goto :L2
  :L10
    return v6
.end method
