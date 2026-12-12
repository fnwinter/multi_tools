.class public final Lcom/baidu/bbalbscesium/k/a/b;
.super Ljava/lang/Object;
.implements Lcom/baidu/bbalbscesium/k/a/a;
.source ""

.field private static h:[I

.field private static i:[I

.field private final static j:[B

.field private final static k:[B

.field private final static l:[I

.field private final static m:[I

.field private final static n:[I

.field private final static o:[I

.field private final static p:[I

.field private final static q:[I

.field private final static r:[I

.field private final static s:[I

.field private final static t:[I

.field private final static u:[I

.field private final static v:[I

.field private final static w:[I

.field private final static x:[B

.field private c:Z

.field private d:Z

.field private e:[Ljava/lang/Object;

.field private f:[I

.field private g:I

.method static constructor <clinit>()V
  .registers 19
    const/16 v0, 256
    new-array v1, v0, [I
    sput-object v1, Lcom/baidu/bbalbscesium/k/a/b;->h:[I
    new-array v2, v0, [I
    sput-object v2, Lcom/baidu/bbalbscesium/k/a/b;->i:[I
    new-array v2, v0, [B
    sput-object v2, Lcom/baidu/bbalbscesium/k/a/b;->j:[B
    new-array v2, v0, [B
    sput-object v2, Lcom/baidu/bbalbscesium/k/a/b;->k:[B
    new-array v2, v0, [I
    sput-object v2, Lcom/baidu/bbalbscesium/k/a/b;->l:[I
    new-array v2, v0, [I
    sput-object v2, Lcom/baidu/bbalbscesium/k/a/b;->m:[I
    new-array v2, v0, [I
    sput-object v2, Lcom/baidu/bbalbscesium/k/a/b;->n:[I
    new-array v2, v0, [I
    sput-object v2, Lcom/baidu/bbalbscesium/k/a/b;->o:[I
    new-array v2, v0, [I
    sput-object v2, Lcom/baidu/bbalbscesium/k/a/b;->p:[I
    new-array v2, v0, [I
    sput-object v2, Lcom/baidu/bbalbscesium/k/a/b;->q:[I
    new-array v2, v0, [I
    sput-object v2, Lcom/baidu/bbalbscesium/k/a/b;->r:[I
    new-array v2, v0, [I
    sput-object v2, Lcom/baidu/bbalbscesium/k/a/b;->s:[I
    new-array v2, v0, [I
    sput-object v2, Lcom/baidu/bbalbscesium/k/a/b;->t:[I
    new-array v2, v0, [I
    sput-object v2, Lcom/baidu/bbalbscesium/k/a/b;->u:[I
    new-array v2, v0, [I
    sput-object v2, Lcom/baidu/bbalbscesium/k/a/b;->v:[I
    new-array v2, v0, [I
    sput-object v2, Lcom/baidu/bbalbscesium/k/a/b;->w:[I
    const/16 v2, 30
    new-array v3, v2, [B
    sput-object v3, Lcom/baidu/bbalbscesium/k/a/b;->x:[B
    const/4 v3, 0
    const/4 v4, 1
    aput v4, v1, v3
    move v1, v4
  :L0
    if-ge v1, v0, :L2
    sget-object v5, Lcom/baidu/bbalbscesium/k/a/b;->h:[I
    add-int/lit8 v6, v1, -1
    aget v6, v5, v6
    shl-int/lit8 v7, v6, 1
    xor-int/2addr v6, v7
    and-int/lit16 v7, v6, 256
    if-eqz v7, :L1
    xor-int/lit16 v6, v6, 283
  :L1
    aput v6, v5, v1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    move v1, v4
  :L3
    const/16 v5, 255
    if-ge v1, v5, :L4
    sget-object v5, Lcom/baidu/bbalbscesium/k/a/b;->i:[I
    sget-object v6, Lcom/baidu/bbalbscesium/k/a/b;->h:[I
    aget v6, v6, v1
    aput v1, v5, v6
    add-int/lit8 v1, v1, 1
    goto :L3
  :L4
    const/16 v1, 8
    new-array v6, v1, [B
    fill-array-data v6, :L47
    new-array v7, v1, [B
    fill-array-data v7, :L48
    new-array v8, v1, [B
    fill-array-data v8, :L49
    new-array v9, v1, [B
    fill-array-data v9, :L50
    new-array v10, v1, [B
    fill-array-data v10, :L51
    new-array v11, v1, [B
    fill-array-data v11, :L52
    new-array v12, v1, [B
    fill-array-data v12, :L53
    new-array v13, v1, [B
    fill-array-data v13, :L54
    filled-new-array/range { v6 .. v13 }, [[B
    move-result-object v6
    new-array v7, v1, [B
    fill-array-data v7, :L55
    const/4 v8, 2
    new-array v9, v8, [I
    aput v1, v9, v4
    aput v0, v9, v3
    sget-object v10, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;
    invoke-static { v10, v9 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v9
    check-cast v9, [[B
    aget-object v10, v9, v4
    const/4 v11, 7
    aput-byte v4, v10, v11
    move v10, v8
  :L5
    if-ge v10, v0, :L8
    sget-object v12, Lcom/baidu/bbalbscesium/k/a/b;->h:[I
    sget-object v13, Lcom/baidu/bbalbscesium/k/a/b;->i:[I
    aget v13, v13, v10
    rsub-int v13, v13, 255
    aget v12, v12, v13
    move v13, v3
  :L6
    if-ge v13, v1, :L7
    aget-object v14, v9, v10
    rsub-int/lit8 v15, v13, 7
    ushr-int v15, v12, v15
    and-int/2addr v15, v4
    int-to-byte v15, v15
    aput-byte v15, v14, v13
    add-int/lit8 v13, v13, 1
    goto :L6
  :L7
    add-int/lit8 v10, v10, 1
    goto :L5
  :L8
    new-array v10, v8, [I
    aput v1, v10, v4
    aput v0, v10, v3
    sget-object v12, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;
    invoke-static { v12, v10 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v10
    check-cast v10, [[B
    move v12, v3
  :L9
    if-ge v12, v0, :L14
    move v13, v3
  :L10
    if-ge v13, v1, :L13
    aget-object v14, v10, v12
    aget-byte v15, v7, v13
    aput-byte v15, v14, v13
    move v14, v3
  :L11
    if-ge v14, v1, :L12
    aget-object v15, v10, v12
    aget-byte v16, v15, v13
    aget-object v17, v6, v13
    aget-byte v17, v17, v14
    aget-object v18, v9, v12
    aget-byte v18, v18, v14
    mul-int v17, v17, v18
    xor-int v2, v16, v17
    int-to-byte v2, v2
    aput-byte v2, v15, v13
    add-int/lit8 v14, v14, 1
    const/16 v2, 30
    goto :L11
  :L12
    add-int/lit8 v13, v13, 1
    const/16 v2, 30
    goto :L10
  :L13
    add-int/lit8 v12, v12, 1
    const/16 v2, 30
    goto :L9
  :L14
    move v2, v3
  :L15
    if-ge v2, v0, :L18
    sget-object v6, Lcom/baidu/bbalbscesium/k/a/b;->j:[B
    aget-object v7, v10, v2
    aget-byte v7, v7, v3
    shl-int/2addr v7, v11
    int-to-byte v7, v7
    aput-byte v7, v6, v2
    move v6, v4
  :L16
    if-ge v6, v1, :L17
    sget-object v7, Lcom/baidu/bbalbscesium/k/a/b;->j:[B
    aget-byte v9, v7, v2
    aget-object v12, v10, v2
    aget-byte v12, v12, v6
    rsub-int/lit8 v13, v6, 7
    shl-int/2addr v12, v13
    xor-int/2addr v9, v12
    int-to-byte v9, v9
    aput-byte v9, v7, v2
    add-int/lit8 v6, v6, 1
    goto :L16
  :L17
    sget-object v6, Lcom/baidu/bbalbscesium/k/a/b;->k:[B
    sget-object v7, Lcom/baidu/bbalbscesium/k/a/b;->j:[B
    aget-byte v7, v7, v2
    and-int/2addr v7, v5
    int-to-byte v9, v2
    aput-byte v9, v6, v7
    add-int/lit8 v2, v2, 1
    goto :L15
  :L18
    const/4 v2, 4
    new-array v6, v2, [B
    fill-array-data v6, :L56
    new-array v7, v2, [B
    fill-array-data v7, :L57
    new-array v9, v2, [B
    fill-array-data v9, :L58
    new-array v10, v2, [B
    fill-array-data v10, :L59
    filled-new-array { v6, v7, v9, v10 }, [[B
    move-result-object v6
    new-array v7, v8, [I
    aput v1, v7, v4
    aput v2, v7, v3
    sget-object v9, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;
    invoke-static { v9, v7 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, [[B
    move v9, v3
  :L19
    if-ge v9, v2, :L22
    move v10, v3
  :L20
    if-ge v10, v2, :L21
    aget-object v11, v7, v9
    aget-object v12, v6, v9
    aget-byte v12, v12, v10
    aput-byte v12, v11, v10
    add-int/lit8 v10, v10, 1
    goto :L20
  :L21
    aget-object v10, v7, v9
    add-int/lit8 v11, v9, 4
    aput-byte v4, v10, v11
    add-int/lit8 v9, v9, 1
    goto :L19
  :L22
    new-array v9, v8, [I
    aput v2, v9, v4
    aput v2, v9, v3
    sget-object v10, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;
    invoke-static { v10, v9 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v9
    check-cast v9, [[B
    move v10, v3
  :L23
    if-ge v10, v2, :L38
    aget-object v11, v7, v10
    aget-byte v11, v11, v10
    if-nez v11, :L29
    add-int/lit8 v11, v10, 1
  :L24
    aget-object v12, v7, v11
    aget-byte v12, v12, v10
    if-nez v12, :L25
    if-ge v11, v2, :L25
    add-int/lit8 v11, v11, 1
    goto :L24
  :L25
    if-eq v11, v2, :L28
    move v12, v3
  :L26
    if-ge v12, v1, :L27
    aget-object v13, v7, v10
    aget-byte v14, v13, v12
    aget-object v15, v7, v11
    aget-byte v16, v15, v12
    aput-byte v16, v13, v12
    aput-byte v14, v15, v12
    add-int/lit8 v12, v12, 1
    goto :L26
  :L27
    aget-object v11, v7, v10
    aget-byte v11, v11, v10
    goto :L29
  :L28
    new-instance v0, Ljava/lang/RuntimeException;
    const-string v1, "G matrix is not invertible"
    invoke-direct { v0, v1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v0
  :L29
    move v12, v3
  :L30
    if-ge v12, v1, :L32
    aget-object v13, v7, v10
    aget-byte v14, v13, v12
    if-eqz v14, :L31
    sget-object v15, Lcom/baidu/bbalbscesium/k/a/b;->h:[I
    sget-object v16, Lcom/baidu/bbalbscesium/k/a/b;->i:[I
    and-int/lit16 v14, v14, 255
    aget v14, v16, v14
    add-int/2addr v14, v5
    and-int/lit16 v8, v11, 255
    aget v8, v16, v8
    sub-int/2addr v14, v8
    rem-int/2addr v14, v5
    aget v8, v15, v14
    int-to-byte v8, v8
    aput-byte v8, v13, v12
  :L31
    add-int/lit8 v12, v12, 1
    const/4 v8, 2
    goto :L30
  :L32
    move v8, v3
  :L33
    if-ge v8, v2, :L37
    if-eq v10, v8, :L36
    add-int/lit8 v11, v10, 1
  :L34
    if-ge v11, v1, :L35
    aget-object v12, v7, v8
    aget-byte v13, v12, v11
    aget-object v14, v7, v10
    aget-byte v14, v14, v11
    aget-byte v15, v12, v10
    invoke-static { v14, v15 }, Lcom/baidu/bbalbscesium/k/a/b;->a(II)I
    move-result v14
    xor-int/2addr v13, v14
    int-to-byte v13, v13
    aput-byte v13, v12, v11
    add-int/lit8 v11, v11, 1
    goto :L34
  :L35
    aget-object v11, v7, v8
    aput-byte v3, v11, v10
  :L36
    add-int/lit8 v8, v8, 1
    goto :L33
  :L37
    add-int/lit8 v10, v10, 1
    const/4 v8, 2
    goto :L23
  :L38
    move v1, v3
  :L39
    if-ge v1, v2, :L42
    move v5, v3
  :L40
    if-ge v5, v2, :L41
    aget-object v8, v9, v1
    aget-object v10, v7, v1
    add-int/lit8 v11, v5, 4
    aget-byte v10, v10, v11
    aput-byte v10, v8, v5
    add-int/lit8 v5, v5, 1
    goto :L40
  :L41
    add-int/lit8 v1, v1, 1
    goto :L39
  :L42
    move v1, v3
  :L43
    if-ge v1, v0, :L44
    sget-object v2, Lcom/baidu/bbalbscesium/k/a/b;->j:[B
    aget-byte v2, v2, v1
    sget-object v5, Lcom/baidu/bbalbscesium/k/a/b;->l:[I
    aget-object v7, v6, v3
    invoke-static { v2, v7 }, Lcom/baidu/bbalbscesium/k/a/b;->a(I[B)I
    move-result v7
    aput v7, v5, v1
    sget-object v5, Lcom/baidu/bbalbscesium/k/a/b;->m:[I
    aget-object v7, v6, v4
    invoke-static { v2, v7 }, Lcom/baidu/bbalbscesium/k/a/b;->a(I[B)I
    move-result v7
    aput v7, v5, v1
    sget-object v5, Lcom/baidu/bbalbscesium/k/a/b;->n:[I
    const/4 v7, 2
    aget-object v8, v6, v7
    invoke-static { v2, v8 }, Lcom/baidu/bbalbscesium/k/a/b;->a(I[B)I
    move-result v7
    aput v7, v5, v1
    sget-object v5, Lcom/baidu/bbalbscesium/k/a/b;->o:[I
    const/4 v7, 3
    aget-object v8, v6, v7
    invoke-static { v2, v8 }, Lcom/baidu/bbalbscesium/k/a/b;->a(I[B)I
    move-result v2
    aput v2, v5, v1
    sget-object v2, Lcom/baidu/bbalbscesium/k/a/b;->k:[B
    aget-byte v2, v2, v1
    sget-object v5, Lcom/baidu/bbalbscesium/k/a/b;->p:[I
    aget-object v8, v9, v3
    invoke-static { v2, v8 }, Lcom/baidu/bbalbscesium/k/a/b;->a(I[B)I
    move-result v8
    aput v8, v5, v1
    sget-object v5, Lcom/baidu/bbalbscesium/k/a/b;->q:[I
    aget-object v8, v9, v4
    invoke-static { v2, v8 }, Lcom/baidu/bbalbscesium/k/a/b;->a(I[B)I
    move-result v8
    aput v8, v5, v1
    sget-object v5, Lcom/baidu/bbalbscesium/k/a/b;->r:[I
    const/4 v8, 2
    aget-object v10, v9, v8
    invoke-static { v2, v10 }, Lcom/baidu/bbalbscesium/k/a/b;->a(I[B)I
    move-result v8
    aput v8, v5, v1
    sget-object v5, Lcom/baidu/bbalbscesium/k/a/b;->s:[I
    aget-object v8, v9, v7
    invoke-static { v2, v8 }, Lcom/baidu/bbalbscesium/k/a/b;->a(I[B)I
    move-result v2
    aput v2, v5, v1
    sget-object v2, Lcom/baidu/bbalbscesium/k/a/b;->t:[I
    aget-object v5, v9, v3
    invoke-static { v1, v5 }, Lcom/baidu/bbalbscesium/k/a/b;->a(I[B)I
    move-result v5
    aput v5, v2, v1
    sget-object v2, Lcom/baidu/bbalbscesium/k/a/b;->u:[I
    aget-object v5, v9, v4
    invoke-static { v1, v5 }, Lcom/baidu/bbalbscesium/k/a/b;->a(I[B)I
    move-result v5
    aput v5, v2, v1
    sget-object v2, Lcom/baidu/bbalbscesium/k/a/b;->v:[I
    const/4 v5, 2
    aget-object v8, v9, v5
    invoke-static { v1, v8 }, Lcom/baidu/bbalbscesium/k/a/b;->a(I[B)I
    move-result v5
    aput v5, v2, v1
    sget-object v2, Lcom/baidu/bbalbscesium/k/a/b;->w:[I
    aget-object v5, v9, v7
    invoke-static { v1, v5 }, Lcom/baidu/bbalbscesium/k/a/b;->a(I[B)I
    move-result v5
    aput v5, v2, v1
    add-int/lit8 v1, v1, 1
    goto/16 :L43
  :L44
    sget-object v0, Lcom/baidu/bbalbscesium/k/a/b;->x:[B
    aput-byte v4, v0, v3
    move v0, v4
    const/16 v1, 30
  :L45
    if-ge v4, v1, :L46
    const/4 v2, 2
    invoke-static { v2, v0 }, Lcom/baidu/bbalbscesium/k/a/b;->a(II)I
    move-result v0
    sget-object v3, Lcom/baidu/bbalbscesium/k/a/b;->x:[B
    int-to-byte v5, v0
    aput-byte v5, v3, v4
    add-int/lit8 v4, v4, 1
    goto :L45
  :L46
    const/4 v0, 0
    sput-object v0, Lcom/baidu/bbalbscesium/k/a/b;->i:[I
    sput-object v0, Lcom/baidu/bbalbscesium/k/a/b;->h:[I
    return-void
  :L47
  .array-data 1
    1t
    1t
    1t
    1t
    1t
    0t
    0t
    0t
  .end array-data
  :L48
  .array-data 1
    0t
    1t
    1t
    1t
    1t
    1t
    0t
    0t
  .end array-data
  :L49
  .array-data 1
    0t
    0t
    1t
    1t
    1t
    1t
    1t
    0t
  .end array-data
  :L50
  .array-data 1
    0t
    0t
    0t
    1t
    1t
    1t
    1t
    1t
  .end array-data
  :L51
  .array-data 1
    1t
    0t
    0t
    0t
    1t
    1t
    1t
    1t
  .end array-data
  :L52
  .array-data 1
    1t
    1t
    0t
    0t
    0t
    1t
    1t
    1t
  .end array-data
  :L53
  .array-data 1
    1t
    1t
    1t
    0t
    0t
    0t
    1t
    1t
  .end array-data
  :L54
  .array-data 1
    1t
    1t
    1t
    1t
    0t
    0t
    0t
    1t
  .end array-data
  :L55
  .array-data 1
    0t
    1t
    1t
    0t
    0t
    0t
    1t
    1t
  .end array-data
  :L56
  .array-data 1
    2t
    1t
    1t
    3t
  .end array-data
  :L57
  .array-data 1
    3t
    2t
    1t
    1t
  .end array-data
  :L58
  .array-data 1
    1t
    3t
    2t
    1t
  .end array-data
  :L59
  .array-data 1
    1t
    1t
    3t
    2t
  .end array-data
.end method

.method public constructor <init>()V
  .registers 3
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/baidu/bbalbscesium/k/a/b;->c:Z
    iput-boolean v0, p0, Lcom/baidu/bbalbscesium/k/a/b;->d:Z
    const/4 v1, 0
    iput-object v1, p0, Lcom/baidu/bbalbscesium/k/a/b;->e:[Ljava/lang/Object;
    iput-object v1, p0, Lcom/baidu/bbalbscesium/k/a/b;->f:[I
    iput v0, p0, Lcom/baidu/bbalbscesium/k/a/b;->g:I
    return-void
.end method

.method private static a(I)I
  .registers 1
    shr-int/lit8 p0, p0, 2
    add-int/lit8 p0, p0, 6
    return p0
.end method

.method private final static a(II)I
  .registers 4
    if-eqz p0, :L0
    if-eqz p1, :L0
    sget-object v0, Lcom/baidu/bbalbscesium/k/a/b;->h:[I
    sget-object v1, Lcom/baidu/bbalbscesium/k/a/b;->i:[I
    and-int/lit16 p0, p0, 255
    aget p0, v1, p0
    and-int/lit16 p1, p1, 255
    aget p1, v1, p1
    add-int/2addr p0, p1
    rem-int/lit16 p0, p0, 255
    aget p0, v0, p0
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method private final static a(I[B)I
  .registers 8
    const/4 v0, 0
    if-nez p0, :L0
    return v0
  :L0
    sget-object v1, Lcom/baidu/bbalbscesium/k/a/b;->i:[I
    and-int/lit16 p0, p0, 255
    aget p0, v1, p0
    aget-byte v2, p1, v0
    if-eqz v2, :L1
    sget-object v3, Lcom/baidu/bbalbscesium/k/a/b;->h:[I
    and-int/lit16 v2, v2, 255
    aget v2, v1, v2
    add-int/2addr v2, p0
    rem-int/lit16 v2, v2, 255
    aget v2, v3, v2
    and-int/lit16 v2, v2, 255
    goto :L2
  :L1
    move v2, v0
  :L2
    const/4 v3, 1
    aget-byte v3, p1, v3
    if-eqz v3, :L3
    sget-object v4, Lcom/baidu/bbalbscesium/k/a/b;->h:[I
    and-int/lit16 v3, v3, 255
    aget v3, v1, v3
    add-int/2addr v3, p0
    rem-int/lit16 v3, v3, 255
    aget v3, v4, v3
    and-int/lit16 v3, v3, 255
    goto :L4
  :L3
    move v3, v0
  :L4
    const/4 v4, 2
    aget-byte v4, p1, v4
    if-eqz v4, :L5
    sget-object v5, Lcom/baidu/bbalbscesium/k/a/b;->h:[I
    and-int/lit16 v4, v4, 255
    aget v4, v1, v4
    add-int/2addr v4, p0
    rem-int/lit16 v4, v4, 255
    aget v4, v5, v4
    and-int/lit16 v4, v4, 255
    goto :L6
  :L5
    move v4, v0
  :L6
    const/4 v5, 3
    aget-byte p1, p1, v5
    if-eqz p1, :L7
    sget-object v0, Lcom/baidu/bbalbscesium/k/a/b;->h:[I
    and-int/lit16 p1, p1, 255
    aget p1, v1, p1
    add-int/2addr p0, p1
    rem-int/lit16 p0, p0, 255
    aget p0, v0, p0
    and-int/lit16 v0, p0, 255
  :L7
    shl-int/lit8 p0, v2, 24
    shl-int/lit8 p1, v3, 16
    or-int/2addr p0, p1
    shl-int/lit8 p1, v4, 8
    or-int/2addr p0, p1
    or-int/2addr p0, v0
    return p0
.end method

.method private a(Z)V
  .registers 14
    iget-object v0, p0, Lcom/baidu/bbalbscesium/k/a/b;->e:[Ljava/lang/Object;
    aget-object v0, v0, p1
    check-cast v0, [[I
    array-length v1, v0
    mul-int/lit8 v2, v1, 4
    new-array v2, v2, [I
    iput-object v2, p0, Lcom/baidu/bbalbscesium/k/a/b;->f:[I
    const/4 v2, 0
    move v3, v2
  :L0
    const/4 v4, 4
    if-ge v3, v1, :L3
    move v5, v2
  :L1
    if-ge v5, v4, :L2
    iget-object v6, p0, Lcom/baidu/bbalbscesium/k/a/b;->f:[I
    mul-int/lit8 v7, v3, 4
    add-int/2addr v7, v5
    aget-object v8, v0, v3
    aget v8, v8, v5
    aput v8, v6, v7
    add-int/lit8 v5, v5, 1
    goto :L1
  :L2
    add-int/lit8 v3, v3, 1
    goto :L0
  :L3
    const/4 v0, 1
    if-eqz p1, :L6
    iget-object p1, p0, Lcom/baidu/bbalbscesium/k/a/b;->f:[I
    array-length v3, p1
    sub-int/2addr v3, v4
    aget v3, p1, v3
    array-length v5, p1
    const/4 v6, 3
    sub-int/2addr v5, v6
    aget v5, p1, v5
    array-length v7, p1
    const/4 v8, 2
    sub-int/2addr v7, v8
    aget v7, p1, v7
    array-length v9, p1
    sub-int/2addr v9, v0
    aget v9, p1, v9
    array-length p1, p1
    sub-int/2addr p1, v0
  :L4
    if-le p1, v6, :L5
    iget-object v10, p0, Lcom/baidu/bbalbscesium/k/a/b;->f:[I
    add-int/lit8 v11, p1, -4
    aget v11, v10, v11
    aput v11, v10, p1
    add-int/lit8 p1, p1, -1
    goto :L4
  :L5
    iget-object p1, p0, Lcom/baidu/bbalbscesium/k/a/b;->f:[I
    aput v3, p1, v2
    aput v5, p1, v0
    aput v7, p1, v8
    aput v9, p1, v6
  :L6
    const/16 p1, 13
    if-lt v1, p1, :L7
    move p1, v0
    goto :L8
  :L7
    move p1, v2
  :L8
    iput-boolean p1, p0, Lcom/baidu/bbalbscesium/k/a/b;->c:Z
    const/16 p1, 15
    if-ne v1, p1, :L9
    move v2, v0
  :L9
    iput-boolean v2, p0, Lcom/baidu/bbalbscesium/k/a/b;->d:Z
    add-int/lit8 v1, v1, -1
    mul-int/2addr v1, v4
    iput v1, p0, Lcom/baidu/bbalbscesium/k/a/b;->g:I
    return-void
.end method

.method private static a([B)[Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/InvalidKeyException;
    }
  .end annotation
  .registers 17
    move-object/from16 v0, p0
    if-eqz v0, :L17
    array-length v1, v0
    invoke-static { v1 }, Lcom/baidu/bbalbscesium/k/a/b;->b(I)Z
    move-result v1
    if-eqz v1, :L16
    array-length v1, v0
    invoke-static { v1 }, Lcom/baidu/bbalbscesium/k/a/b;->a(I)I
    move-result v1
    add-int/lit8 v2, v1, 1
    mul-int/lit8 v3, v2, 4
    const/4 v4, 2
    new-array v5, v4, [I
    const/4 v6, 1
    const/4 v7, 4
    aput v7, v5, v6
    const/4 v8, 0
    aput v2, v5, v8
    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    invoke-static { v9, v5 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, [[I
    new-array v4, v4, [I
    aput v7, v4, v6
    aput v2, v4, v8
    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    invoke-static { v2, v4 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, [[I
    array-length v4, v0
    div-int/2addr v4, v7
    new-array v9, v4, [I
    move v10, v8
    move v11, v10
  :L0
    const/16 v12, 8
    if-ge v10, v4, :L1
    aget-byte v13, v0, v11
    shl-int/lit8 v13, v13, 24
    add-int/lit8 v14, v11, 1
    aget-byte v14, v0, v14
    and-int/lit16 v14, v14, 255
    shl-int/lit8 v14, v14, 16
    or-int/2addr v13, v14
    add-int/lit8 v14, v11, 2
    aget-byte v14, v0, v14
    and-int/lit16 v14, v14, 255
    shl-int/lit8 v12, v14, 8
    or-int/2addr v12, v13
    add-int/lit8 v13, v11, 3
    aget-byte v13, v0, v13
    and-int/lit16 v13, v13, 255
    or-int/2addr v12, v13
    aput v12, v9, v10
    add-int/lit8 v10, v10, 1
    add-int/2addr v11, v7
    goto :L0
  :L1
    move v0, v8
    move v10, v0
  :L2
    if-ge v0, v4, :L3
    if-ge v10, v3, :L3
    div-int/lit8 v11, v10, 4
    aget-object v13, v5, v11
    rem-int/lit8 v14, v10, 4
    aget v15, v9, v0
    aput v15, v13, v14
    sub-int v11, v1, v11
    aget-object v11, v2, v11
    aget v13, v9, v0
    aput v13, v11, v14
    add-int/lit8 v0, v0, 1
    add-int/lit8 v10, v10, 1
    goto :L2
  :L3
    move v0, v8
  :L4
    if-ge v10, v3, :L12
    add-int/lit8 v11, v4, -1
    aget v11, v9, v11
    aget v13, v9, v8
    sget-object v14, Lcom/baidu/bbalbscesium/k/a/b;->j:[B
    ushr-int/lit8 v15, v11, 16
    and-int/lit16 v15, v15, 255
    aget-byte v15, v14, v15
    shl-int/lit8 v15, v15, 24
    ushr-int/lit8 v7, v11, 8
    and-int/lit16 v7, v7, 255
    aget-byte v7, v14, v7
    and-int/lit16 v7, v7, 255
    shl-int/lit8 v7, v7, 16
    xor-int/2addr v7, v15
    and-int/lit16 v15, v11, 255
    aget-byte v15, v14, v15
    and-int/lit16 v15, v15, 255
    shl-int/2addr v15, v12
    xor-int/2addr v7, v15
    ushr-int/lit8 v11, v11, 24
    aget-byte v11, v14, v11
    and-int/lit16 v11, v11, 255
    xor-int/2addr v7, v11
    sget-object v11, Lcom/baidu/bbalbscesium/k/a/b;->x:[B
    add-int/lit8 v14, v0, 1
    aget-byte v0, v11, v0
    shl-int/lit8 v0, v0, 24
    xor-int/2addr v0, v7
    xor-int/2addr v0, v13
    aput v0, v9, v8
    move v0, v6
    move v7, v8
    if-eq v4, v12, :L6
  :L5
    if-ge v0, v4, :L9
    aget v11, v9, v0
    aget v13, v9, v7
    xor-int/2addr v11, v13
    aput v11, v9, v0
    add-int/lit8 v0, v0, 1
    add-int/2addr v7, v6
    goto :L5
  :L6
    div-int/lit8 v11, v4, 2
    if-ge v0, v11, :L7
    aget v11, v9, v0
    aget v13, v9, v7
    xor-int/2addr v11, v13
    aput v11, v9, v0
    add-int/lit8 v0, v0, 1
    add-int/2addr v7, v6
    goto :L6
  :L7
    add-int/lit8 v0, v11, -1
    aget v0, v9, v0
    aget v7, v9, v11
    sget-object v13, Lcom/baidu/bbalbscesium/k/a/b;->j:[B
    and-int/lit16 v15, v0, 255
    aget-byte v15, v13, v15
    and-int/lit16 v15, v15, 255
    ushr-int/lit8 v8, v0, 8
    and-int/lit16 v8, v8, 255
    aget-byte v8, v13, v8
    and-int/lit16 v8, v8, 255
    shl-int/2addr v8, v12
    xor-int/2addr v8, v15
    ushr-int/lit8 v15, v0, 16
    and-int/lit16 v15, v15, 255
    aget-byte v15, v13, v15
    and-int/lit16 v15, v15, 255
    shl-int/lit8 v15, v15, 16
    xor-int/2addr v8, v15
    ushr-int/lit8 v0, v0, 24
    aget-byte v0, v13, v0
    shl-int/lit8 v0, v0, 24
    xor-int/2addr v0, v8
    xor-int/2addr v0, v7
    aput v0, v9, v11
    add-int/lit8 v0, v11, 1
  :L8
    if-ge v0, v4, :L9
    aget v7, v9, v0
    aget v8, v9, v11
    xor-int/2addr v7, v8
    aput v7, v9, v0
    add-int/lit8 v0, v0, 1
    add-int/2addr v11, v6
    goto :L8
  :L9
    const/4 v0, 0
  :L10
    if-ge v0, v4, :L11
    if-ge v10, v3, :L11
    div-int/lit8 v7, v10, 4
    aget-object v8, v5, v7
    rem-int/lit8 v11, v10, 4
    aget v13, v9, v0
    aput v13, v8, v11
    sub-int v7, v1, v7
    aget-object v7, v2, v7
    aget v8, v9, v0
    aput v8, v7, v11
    add-int/lit8 v0, v0, 1
    add-int/lit8 v10, v10, 1
    goto :L10
  :L11
    move v0, v14
    const/4 v7, 4
    const/4 v8, 0
    goto/16 :L4
  :L12
    if-ge v6, v1, :L15
    const/4 v0, 0
    const/4 v3, 4
  :L13
    if-ge v0, v3, :L14
    aget-object v4, v2, v6
    aget v7, v4, v0
    sget-object v8, Lcom/baidu/bbalbscesium/k/a/b;->t:[I
    ushr-int/lit8 v9, v7, 24
    and-int/lit16 v9, v9, 255
    aget v8, v8, v9
    sget-object v9, Lcom/baidu/bbalbscesium/k/a/b;->u:[I
    ushr-int/lit8 v10, v7, 16
    and-int/lit16 v10, v10, 255
    aget v9, v9, v10
    xor-int/2addr v8, v9
    sget-object v9, Lcom/baidu/bbalbscesium/k/a/b;->v:[I
    ushr-int/lit8 v10, v7, 8
    and-int/lit16 v10, v10, 255
    aget v9, v9, v10
    xor-int/2addr v8, v9
    sget-object v9, Lcom/baidu/bbalbscesium/k/a/b;->w:[I
    and-int/lit16 v7, v7, 255
    aget v7, v9, v7
    xor-int/2addr v7, v8
    aput v7, v4, v0
    add-int/lit8 v0, v0, 1
    goto :L13
  :L14
    add-int/lit8 v6, v6, 1
    goto :L12
  :L15
    filled-new-array { v5, v2 }, [Ljava/lang/Object;
    move-result-object v0
    return-object v0
  :L16
    new-instance v1, Ljava/security/InvalidKeyException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Invalid AES key length: "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    array-length v0, v0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " bytes"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V
    throw v1
  :L17
    new-instance v0, Ljava/security/InvalidKeyException;
    const-string v1, "Empty key"
    invoke-direct { v0, v1 }, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method final static b(I)Z
  .registers 5
    const/4 v0, 0
    move v1, v0
  :L0
    sget-object v2, Lcom/baidu/bbalbscesium/k/a/a;->b:[I
    array-length v3, v2
    if-ge v1, v3, :L2
    aget v2, v2, v1
    if-ne p0, v2, :L1
    const/4 p0, 1
    return p0
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    return v0
.end method

.method a()I
  .registers 2
    const/16 v0, 16
    return v0
.end method

.method a(ZLjava/lang/String;[B)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/InvalidKeyException;
    }
  .end annotation
  .registers 5
    array-length p2, p3
    invoke-static { p2 }, Lcom/baidu/bbalbscesium/k/a/b;->b(I)Z
    move-result p2
    if-eqz p2, :L0
    invoke-static { p3 }, Lcom/baidu/bbalbscesium/k/a/b;->a([B)[Ljava/lang/Object;
    move-result-object p2
    iput-object p2, p0, Lcom/baidu/bbalbscesium/k/a/b;->e:[Ljava/lang/Object;
    invoke-direct { p0, p1 }, Lcom/baidu/bbalbscesium/k/a/b;->a(Z)V
    return-void
  :L0
    new-instance p1, Ljava/security/InvalidKeyException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string v0, "Invalid AES key length: "
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    array-length p3, p3
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string p3, " bytes"
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method a([BI[BI)V
  .registers 22
    move-object/from16 v0, p0
    add-int/lit8 v1, p2, 1
    aget-byte v2, p1, p2
    const/16 v3, 24
    shl-int/2addr v2, v3
    add-int/lit8 v4, p2, 2
    aget-byte v1, p1, v1
    and-int/lit16 v1, v1, 255
    const/16 v5, 16
    shl-int/2addr v1, v5
    or-int/2addr v1, v2
    add-int/lit8 v2, p2, 3
    aget-byte v4, p1, v4
    and-int/lit16 v4, v4, 255
    const/16 v6, 8
    shl-int/2addr v4, v6
    or-int/2addr v1, v4
    add-int/lit8 v4, p2, 4
    aget-byte v2, p1, v2
    and-int/lit16 v2, v2, 255
    or-int/2addr v1, v2
    iget-object v2, v0, Lcom/baidu/bbalbscesium/k/a/b;->f:[I
    const/4 v7, 4
    aget v7, v2, v7
    xor-int/2addr v1, v7
    add-int/lit8 v7, p2, 5
    aget-byte v4, p1, v4
    shl-int/2addr v4, v3
    add-int/lit8 v8, p2, 6
    aget-byte v7, p1, v7
    and-int/lit16 v7, v7, 255
    shl-int/2addr v7, v5
    or-int/2addr v4, v7
    add-int/lit8 v7, p2, 7
    aget-byte v8, p1, v8
    and-int/lit16 v8, v8, 255
    shl-int/2addr v8, v6
    or-int/2addr v4, v8
    add-int/lit8 v8, p2, 8
    aget-byte v7, p1, v7
    and-int/lit16 v7, v7, 255
    or-int/2addr v4, v7
    const/4 v7, 5
    aget v7, v2, v7
    xor-int/2addr v4, v7
    add-int/lit8 v7, p2, 9
    aget-byte v8, p1, v8
    shl-int/2addr v8, v3
    add-int/lit8 v9, p2, 10
    aget-byte v7, p1, v7
    and-int/lit16 v7, v7, 255
    shl-int/2addr v7, v5
    or-int/2addr v7, v8
    add-int/lit8 v8, p2, 11
    aget-byte v9, p1, v9
    and-int/lit16 v9, v9, 255
    shl-int/2addr v9, v6
    or-int/2addr v7, v9
    add-int/lit8 v9, p2, 12
    aget-byte v8, p1, v8
    and-int/lit16 v8, v8, 255
    or-int/2addr v7, v8
    const/4 v8, 6
    aget v8, v2, v8
    xor-int/2addr v7, v8
    add-int/lit8 v8, p2, 13
    aget-byte v9, p1, v9
    shl-int/2addr v9, v3
    add-int/lit8 v10, p2, 14
    aget-byte v8, p1, v8
    and-int/lit16 v8, v8, 255
    shl-int/2addr v8, v5
    or-int/2addr v8, v9
    const/16 v9, 15
    add-int/lit8 v11, p2, 15
    aget-byte v10, p1, v10
    and-int/lit16 v10, v10, 255
    shl-int/2addr v10, v6
    or-int/2addr v8, v10
    aget-byte v10, p1, v11
    and-int/lit16 v10, v10, 255
    or-int/2addr v8, v10
    const/4 v10, 7
    aget v10, v2, v10
    xor-int/2addr v8, v10
    iget-boolean v10, v0, Lcom/baidu/bbalbscesium/k/a/b;->c:Z
    if-eqz v10, :L2
    sget-object v10, Lcom/baidu/bbalbscesium/k/a/b;->p:[I
    ushr-int/lit8 v11, v1, 24
    aget v11, v10, v11
    sget-object v12, Lcom/baidu/bbalbscesium/k/a/b;->q:[I
    ushr-int/lit8 v13, v8, 16
    and-int/lit16 v13, v13, 255
    aget v13, v12, v13
    xor-int/2addr v11, v13
    sget-object v13, Lcom/baidu/bbalbscesium/k/a/b;->r:[I
    ushr-int/lit8 v14, v7, 8
    and-int/lit16 v14, v14, 255
    aget v14, v13, v14
    xor-int/2addr v11, v14
    sget-object v14, Lcom/baidu/bbalbscesium/k/a/b;->s:[I
    and-int/lit16 v15, v4, 255
    aget v15, v14, v15
    xor-int/2addr v11, v15
    aget v15, v2, v6
    xor-int/2addr v11, v15
    ushr-int/lit8 v15, v4, 24
    aget v15, v10, v15
    ushr-int/lit8 v9, v1, 16
    and-int/lit16 v9, v9, 255
    aget v9, v12, v9
    xor-int/2addr v9, v15
    ushr-int/lit8 v15, v8, 8
    and-int/lit16 v15, v15, 255
    aget v15, v13, v15
    xor-int/2addr v9, v15
    and-int/lit16 v15, v7, 255
    aget v15, v14, v15
    xor-int/2addr v9, v15
    const/16 v15, 9
    aget v15, v2, v15
    xor-int/2addr v9, v15
    ushr-int/lit8 v15, v7, 24
    aget v15, v10, v15
    ushr-int/lit8 v6, v4, 16
    and-int/lit16 v6, v6, 255
    aget v6, v12, v6
    xor-int/2addr v6, v15
    ushr-int/lit8 v15, v1, 8
    and-int/lit16 v15, v15, 255
    aget v15, v13, v15
    xor-int/2addr v6, v15
    and-int/lit16 v15, v8, 255
    aget v15, v14, v15
    xor-int/2addr v6, v15
    const/16 v15, 10
    aget v15, v2, v15
    xor-int/2addr v6, v15
    ushr-int/lit8 v8, v8, 24
    aget v8, v10, v8
    ushr-int/lit8 v7, v7, 16
    and-int/lit16 v7, v7, 255
    aget v7, v12, v7
    xor-int/2addr v7, v8
    ushr-int/lit8 v4, v4, 8
    and-int/lit16 v4, v4, 255
    aget v4, v13, v4
    xor-int/2addr v4, v7
    and-int/lit16 v1, v1, 255
    aget v1, v14, v1
    xor-int/2addr v1, v4
    const/16 v4, 11
    aget v4, v2, v4
    xor-int/2addr v1, v4
    ushr-int/lit8 v4, v11, 24
    aget v4, v10, v4
    ushr-int/lit8 v7, v1, 16
    and-int/lit16 v7, v7, 255
    aget v7, v12, v7
    xor-int/2addr v4, v7
    ushr-int/lit8 v7, v6, 8
    and-int/lit16 v7, v7, 255
    aget v7, v13, v7
    xor-int/2addr v4, v7
    and-int/lit16 v7, v9, 255
    aget v7, v14, v7
    xor-int/2addr v4, v7
    const/16 v7, 12
    aget v7, v2, v7
    xor-int/2addr v4, v7
    ushr-int/lit8 v7, v9, 24
    aget v7, v10, v7
    ushr-int/lit8 v8, v11, 16
    and-int/lit16 v8, v8, 255
    aget v8, v12, v8
    xor-int/2addr v7, v8
    ushr-int/lit8 v8, v1, 8
    and-int/lit16 v8, v8, 255
    aget v8, v13, v8
    xor-int/2addr v7, v8
    and-int/lit16 v8, v6, 255
    aget v8, v14, v8
    xor-int/2addr v7, v8
    const/16 v8, 13
    aget v8, v2, v8
    xor-int/2addr v7, v8
    ushr-int/lit8 v8, v6, 24
    aget v8, v10, v8
    ushr-int/lit8 v15, v9, 16
    and-int/lit16 v15, v15, 255
    aget v15, v12, v15
    xor-int/2addr v8, v15
    ushr-int/lit8 v15, v11, 8
    and-int/lit16 v15, v15, 255
    aget v15, v13, v15
    xor-int/2addr v8, v15
    and-int/lit16 v15, v1, 255
    aget v15, v14, v15
    xor-int/2addr v8, v15
    const/16 v15, 14
    aget v15, v2, v15
    xor-int/2addr v8, v15
    ushr-int/2addr v1, v3
    aget v1, v10, v1
    ushr-int/2addr v6, v5
    and-int/lit16 v6, v6, 255
    aget v6, v12, v6
    xor-int/2addr v1, v6
    const/16 v6, 8
    ushr-int/2addr v9, v6
    and-int/lit16 v6, v9, 255
    aget v6, v13, v6
    xor-int/2addr v1, v6
    and-int/lit16 v6, v11, 255
    aget v6, v14, v6
    xor-int/2addr v1, v6
    const/16 v6, 15
    aget v9, v2, v6
    xor-int/2addr v1, v9
    iget-boolean v6, v0, Lcom/baidu/bbalbscesium/k/a/b;->d:Z
    if-eqz v6, :L0
    ushr-int/lit8 v6, v4, 24
    aget v6, v10, v6
    ushr-int/lit8 v9, v1, 16
    and-int/lit16 v9, v9, 255
    aget v9, v12, v9
    xor-int/2addr v6, v9
    ushr-int/lit8 v9, v8, 8
    and-int/lit16 v9, v9, 255
    aget v9, v13, v9
    xor-int/2addr v6, v9
    and-int/lit16 v9, v7, 255
    aget v9, v14, v9
    xor-int/2addr v6, v9
    aget v9, v2, v5
    xor-int/2addr v6, v9
    ushr-int/lit8 v9, v7, 24
    aget v9, v10, v9
    ushr-int/lit8 v11, v4, 16
    and-int/lit16 v11, v11, 255
    aget v11, v12, v11
    xor-int/2addr v9, v11
    ushr-int/lit8 v11, v1, 8
    and-int/lit16 v11, v11, 255
    aget v11, v13, v11
    xor-int/2addr v9, v11
    and-int/lit16 v11, v8, 255
    aget v11, v14, v11
    xor-int/2addr v9, v11
    const/16 v11, 17
    aget v11, v2, v11
    xor-int/2addr v9, v11
    ushr-int/lit8 v11, v8, 24
    aget v11, v10, v11
    ushr-int/lit8 v15, v7, 16
    and-int/lit16 v15, v15, 255
    aget v15, v12, v15
    xor-int/2addr v11, v15
    ushr-int/lit8 v15, v4, 8
    and-int/lit16 v15, v15, 255
    aget v15, v13, v15
    xor-int/2addr v11, v15
    and-int/lit16 v15, v1, 255
    aget v15, v14, v15
    xor-int/2addr v11, v15
    const/16 v15, 18
    aget v15, v2, v15
    xor-int/2addr v11, v15
    ushr-int/lit8 v1, v1, 24
    aget v1, v10, v1
    ushr-int/lit8 v8, v8, 16
    and-int/lit16 v8, v8, 255
    aget v8, v12, v8
    xor-int/2addr v1, v8
    ushr-int/lit8 v7, v7, 8
    and-int/lit16 v7, v7, 255
    aget v7, v13, v7
    xor-int/2addr v1, v7
    and-int/lit16 v4, v4, 255
    aget v4, v14, v4
    xor-int/2addr v1, v4
    const/16 v4, 19
    aget v4, v2, v4
    xor-int/2addr v1, v4
    ushr-int/lit8 v4, v6, 24
    aget v4, v10, v4
    ushr-int/lit8 v7, v1, 16
    and-int/lit16 v7, v7, 255
    aget v7, v12, v7
    xor-int/2addr v4, v7
    ushr-int/lit8 v7, v11, 8
    and-int/lit16 v7, v7, 255
    aget v7, v13, v7
    xor-int/2addr v4, v7
    and-int/lit16 v7, v9, 255
    aget v7, v14, v7
    xor-int/2addr v4, v7
    const/16 v7, 20
    aget v7, v2, v7
    xor-int/2addr v4, v7
    ushr-int/lit8 v7, v9, 24
    aget v7, v10, v7
    ushr-int/lit8 v8, v6, 16
    and-int/lit16 v8, v8, 255
    aget v8, v12, v8
    xor-int/2addr v7, v8
    ushr-int/lit8 v8, v1, 8
    and-int/lit16 v8, v8, 255
    aget v8, v13, v8
    xor-int/2addr v7, v8
    and-int/lit16 v8, v11, 255
    aget v8, v14, v8
    xor-int/2addr v7, v8
    const/16 v8, 21
    aget v8, v2, v8
    xor-int/2addr v7, v8
    ushr-int/lit8 v8, v11, 24
    aget v8, v10, v8
    ushr-int/lit8 v15, v9, 16
    and-int/lit16 v15, v15, 255
    aget v15, v12, v15
    xor-int/2addr v8, v15
    ushr-int/lit8 v15, v6, 8
    and-int/lit16 v15, v15, 255
    aget v15, v13, v15
    xor-int/2addr v8, v15
    and-int/lit16 v15, v1, 255
    aget v15, v14, v15
    xor-int/2addr v8, v15
    const/16 v15, 22
    aget v15, v2, v15
    xor-int/2addr v8, v15
    ushr-int/2addr v1, v3
    aget v1, v10, v1
    ushr-int/lit8 v10, v11, 16
    and-int/lit16 v10, v10, 255
    aget v10, v12, v10
    xor-int/2addr v1, v10
    const/16 v10, 8
    ushr-int/2addr v9, v10
    and-int/lit16 v9, v9, 255
    aget v9, v13, v9
    xor-int/2addr v1, v9
    and-int/lit16 v6, v6, 255
    aget v6, v14, v6
    xor-int/2addr v1, v6
    const/16 v6, 23
    aget v6, v2, v6
    xor-int/2addr v1, v6
    move v6, v3
    goto :L1
  :L0
    move v6, v5
  :L1
    move/from16 v16, v8
    move v8, v1
    move v1, v4
    move v4, v7
    move/from16 v7, v16
    goto :L3
  :L2
    const/16 v6, 8
  :L3
    sget-object v9, Lcom/baidu/bbalbscesium/k/a/b;->p:[I
    ushr-int/lit8 v10, v1, 24
    aget v10, v9, v10
    sget-object v11, Lcom/baidu/bbalbscesium/k/a/b;->q:[I
    ushr-int/lit8 v12, v8, 16
    and-int/lit16 v12, v12, 255
    aget v12, v11, v12
    xor-int/2addr v10, v12
    sget-object v12, Lcom/baidu/bbalbscesium/k/a/b;->r:[I
    ushr-int/lit8 v13, v7, 8
    and-int/lit16 v13, v13, 255
    aget v13, v12, v13
    xor-int/2addr v10, v13
    sget-object v13, Lcom/baidu/bbalbscesium/k/a/b;->s:[I
    and-int/lit16 v14, v4, 255
    aget v14, v13, v14
    xor-int/2addr v10, v14
    add-int/lit8 v14, v6, 1
    aget v15, v2, v6
    xor-int/2addr v10, v15
    ushr-int/lit8 v15, v4, 24
    aget v15, v9, v15
    ushr-int/lit8 v5, v1, 16
    and-int/lit16 v5, v5, 255
    aget v5, v11, v5
    xor-int/2addr v5, v15
    ushr-int/lit8 v15, v8, 8
    and-int/lit16 v15, v15, 255
    aget v15, v12, v15
    xor-int/2addr v5, v15
    and-int/lit16 v15, v7, 255
    aget v15, v13, v15
    xor-int/2addr v5, v15
    add-int/lit8 v15, v6, 2
    aget v14, v2, v14
    xor-int/2addr v5, v14
    ushr-int/lit8 v14, v7, 24
    aget v14, v9, v14
    ushr-int/lit8 v3, v4, 16
    and-int/lit16 v3, v3, 255
    aget v3, v11, v3
    xor-int/2addr v3, v14
    ushr-int/lit8 v14, v1, 8
    and-int/lit16 v14, v14, 255
    aget v14, v12, v14
    xor-int/2addr v3, v14
    and-int/lit16 v14, v8, 255
    aget v14, v13, v14
    xor-int/2addr v3, v14
    add-int/lit8 v14, v6, 3
    aget v15, v2, v15
    xor-int/2addr v3, v15
    const/16 v15, 24
    ushr-int/2addr v8, v15
    aget v8, v9, v8
    const/16 v15, 16
    ushr-int/2addr v7, v15
    and-int/lit16 v7, v7, 255
    aget v7, v11, v7
    xor-int/2addr v7, v8
    const/16 v8, 8
    ushr-int/2addr v4, v8
    and-int/lit16 v4, v4, 255
    aget v4, v12, v4
    xor-int/2addr v4, v7
    and-int/lit16 v1, v1, 255
    aget v1, v13, v1
    xor-int/2addr v1, v4
    add-int/lit8 v4, v6, 4
    aget v7, v2, v14
    xor-int/2addr v1, v7
    ushr-int/lit8 v7, v10, 24
    aget v7, v9, v7
    ushr-int/lit8 v8, v1, 16
    and-int/lit16 v8, v8, 255
    aget v8, v11, v8
    xor-int/2addr v7, v8
    ushr-int/lit8 v8, v3, 8
    and-int/lit16 v8, v8, 255
    aget v8, v12, v8
    xor-int/2addr v7, v8
    and-int/lit16 v8, v5, 255
    aget v8, v13, v8
    xor-int/2addr v7, v8
    add-int/lit8 v8, v6, 5
    aget v4, v2, v4
    xor-int/2addr v4, v7
    ushr-int/lit8 v7, v5, 24
    aget v7, v9, v7
    ushr-int/lit8 v14, v10, 16
    and-int/lit16 v14, v14, 255
    aget v14, v11, v14
    xor-int/2addr v7, v14
    ushr-int/lit8 v14, v1, 8
    and-int/lit16 v14, v14, 255
    aget v14, v12, v14
    xor-int/2addr v7, v14
    and-int/lit16 v14, v3, 255
    aget v14, v13, v14
    xor-int/2addr v7, v14
    add-int/lit8 v14, v6, 6
    aget v8, v2, v8
    xor-int/2addr v7, v8
    ushr-int/lit8 v8, v3, 24
    aget v8, v9, v8
    ushr-int/lit8 v15, v5, 16
    and-int/lit16 v15, v15, 255
    aget v15, v11, v15
    xor-int/2addr v8, v15
    ushr-int/lit8 v15, v10, 8
    and-int/lit16 v15, v15, 255
    aget v15, v12, v15
    xor-int/2addr v8, v15
    and-int/lit16 v15, v1, 255
    aget v15, v13, v15
    xor-int/2addr v8, v15
    add-int/lit8 v15, v6, 7
    aget v14, v2, v14
    xor-int/2addr v8, v14
    const/16 v14, 24
    ushr-int/2addr v1, v14
    aget v1, v9, v1
    const/16 v14, 16
    ushr-int/2addr v3, v14
    and-int/lit16 v3, v3, 255
    aget v3, v11, v3
    xor-int/2addr v1, v3
    const/16 v3, 8
    ushr-int/2addr v5, v3
    and-int/lit16 v3, v5, 255
    aget v3, v12, v3
    xor-int/2addr v1, v3
    and-int/lit16 v3, v10, 255
    aget v3, v13, v3
    xor-int/2addr v1, v3
    add-int/lit8 v3, v6, 8
    aget v5, v2, v15
    xor-int/2addr v1, v5
    ushr-int/lit8 v5, v4, 24
    aget v5, v9, v5
    ushr-int/lit8 v10, v1, 16
    and-int/lit16 v10, v10, 255
    aget v10, v11, v10
    xor-int/2addr v5, v10
    ushr-int/lit8 v10, v8, 8
    and-int/lit16 v10, v10, 255
    aget v10, v12, v10
    xor-int/2addr v5, v10
    and-int/lit16 v10, v7, 255
    aget v10, v13, v10
    xor-int/2addr v5, v10
    add-int/lit8 v10, v6, 9
    aget v3, v2, v3
    xor-int/2addr v3, v5
    ushr-int/lit8 v5, v7, 24
    aget v5, v9, v5
    ushr-int/lit8 v14, v4, 16
    and-int/lit16 v14, v14, 255
    aget v14, v11, v14
    xor-int/2addr v5, v14
    ushr-int/lit8 v14, v1, 8
    and-int/lit16 v14, v14, 255
    aget v14, v12, v14
    xor-int/2addr v5, v14
    and-int/lit16 v14, v8, 255
    aget v14, v13, v14
    xor-int/2addr v5, v14
    add-int/lit8 v14, v6, 10
    aget v10, v2, v10
    xor-int/2addr v5, v10
    ushr-int/lit8 v10, v8, 24
    aget v10, v9, v10
    ushr-int/lit8 v15, v7, 16
    and-int/lit16 v15, v15, 255
    aget v15, v11, v15
    xor-int/2addr v10, v15
    ushr-int/lit8 v15, v4, 8
    and-int/lit16 v15, v15, 255
    aget v15, v12, v15
    xor-int/2addr v10, v15
    and-int/lit16 v15, v1, 255
    aget v15, v13, v15
    xor-int/2addr v10, v15
    add-int/lit8 v15, v6, 11
    aget v14, v2, v14
    xor-int/2addr v10, v14
    const/16 v14, 24
    ushr-int/2addr v1, v14
    aget v1, v9, v1
    const/16 v14, 16
    ushr-int/2addr v8, v14
    and-int/lit16 v8, v8, 255
    aget v8, v11, v8
    xor-int/2addr v1, v8
    const/16 v8, 8
    ushr-int/2addr v7, v8
    and-int/lit16 v7, v7, 255
    aget v7, v12, v7
    xor-int/2addr v1, v7
    and-int/lit16 v4, v4, 255
    aget v4, v13, v4
    xor-int/2addr v1, v4
    add-int/lit8 v4, v6, 12
    aget v7, v2, v15
    xor-int/2addr v1, v7
    ushr-int/lit8 v7, v3, 24
    aget v7, v9, v7
    ushr-int/lit8 v8, v1, 16
    and-int/lit16 v8, v8, 255
    aget v8, v11, v8
    xor-int/2addr v7, v8
    ushr-int/lit8 v8, v10, 8
    and-int/lit16 v8, v8, 255
    aget v8, v12, v8
    xor-int/2addr v7, v8
    and-int/lit16 v8, v5, 255
    aget v8, v13, v8
    xor-int/2addr v7, v8
    add-int/lit8 v8, v6, 13
    aget v4, v2, v4
    xor-int/2addr v4, v7
    ushr-int/lit8 v7, v5, 24
    aget v7, v9, v7
    ushr-int/lit8 v14, v3, 16
    and-int/lit16 v14, v14, 255
    aget v14, v11, v14
    xor-int/2addr v7, v14
    ushr-int/lit8 v14, v1, 8
    and-int/lit16 v14, v14, 255
    aget v14, v12, v14
    xor-int/2addr v7, v14
    and-int/lit16 v14, v10, 255
    aget v14, v13, v14
    xor-int/2addr v7, v14
    add-int/lit8 v14, v6, 14
    aget v8, v2, v8
    xor-int/2addr v7, v8
    ushr-int/lit8 v8, v10, 24
    aget v8, v9, v8
    ushr-int/lit8 v15, v5, 16
    and-int/lit16 v15, v15, 255
    aget v15, v11, v15
    xor-int/2addr v8, v15
    ushr-int/lit8 v15, v3, 8
    and-int/lit16 v15, v15, 255
    aget v15, v12, v15
    xor-int/2addr v8, v15
    and-int/lit16 v15, v1, 255
    aget v15, v13, v15
    xor-int/2addr v8, v15
    add-int/lit8 v15, v6, 15
    aget v14, v2, v14
    xor-int/2addr v8, v14
    const/16 v14, 24
    ushr-int/2addr v1, v14
    aget v1, v9, v1
    const/16 v14, 16
    ushr-int/2addr v10, v14
    and-int/lit16 v10, v10, 255
    aget v10, v11, v10
    xor-int/2addr v1, v10
    const/16 v10, 8
    ushr-int/2addr v5, v10
    and-int/lit16 v5, v5, 255
    aget v5, v12, v5
    xor-int/2addr v1, v5
    and-int/lit16 v3, v3, 255
    aget v3, v13, v3
    xor-int/2addr v1, v3
    add-int/lit8 v3, v6, 16
    aget v5, v2, v15
    xor-int/2addr v1, v5
    ushr-int/lit8 v5, v4, 24
    aget v5, v9, v5
    ushr-int/lit8 v10, v1, 16
    and-int/lit16 v10, v10, 255
    aget v10, v11, v10
    xor-int/2addr v5, v10
    ushr-int/lit8 v10, v8, 8
    and-int/lit16 v10, v10, 255
    aget v10, v12, v10
    xor-int/2addr v5, v10
    and-int/lit16 v10, v7, 255
    aget v10, v13, v10
    xor-int/2addr v5, v10
    add-int/lit8 v10, v6, 17
    aget v3, v2, v3
    xor-int/2addr v3, v5
    ushr-int/lit8 v5, v7, 24
    aget v5, v9, v5
    ushr-int/lit8 v14, v4, 16
    and-int/lit16 v14, v14, 255
    aget v14, v11, v14
    xor-int/2addr v5, v14
    ushr-int/lit8 v14, v1, 8
    and-int/lit16 v14, v14, 255
    aget v14, v12, v14
    xor-int/2addr v5, v14
    and-int/lit16 v14, v8, 255
    aget v14, v13, v14
    xor-int/2addr v5, v14
    add-int/lit8 v14, v6, 18
    aget v10, v2, v10
    xor-int/2addr v5, v10
    ushr-int/lit8 v10, v8, 24
    aget v10, v9, v10
    ushr-int/lit8 v15, v7, 16
    and-int/lit16 v15, v15, 255
    aget v15, v11, v15
    xor-int/2addr v10, v15
    ushr-int/lit8 v15, v4, 8
    and-int/lit16 v15, v15, 255
    aget v15, v12, v15
    xor-int/2addr v10, v15
    and-int/lit16 v15, v1, 255
    aget v15, v13, v15
    xor-int/2addr v10, v15
    add-int/lit8 v15, v6, 19
    aget v14, v2, v14
    xor-int/2addr v10, v14
    const/16 v14, 24
    ushr-int/2addr v1, v14
    aget v1, v9, v1
    const/16 v14, 16
    ushr-int/2addr v8, v14
    and-int/lit16 v8, v8, 255
    aget v8, v11, v8
    xor-int/2addr v1, v8
    const/16 v8, 8
    ushr-int/2addr v7, v8
    and-int/lit16 v7, v7, 255
    aget v7, v12, v7
    xor-int/2addr v1, v7
    and-int/lit16 v4, v4, 255
    aget v4, v13, v4
    xor-int/2addr v1, v4
    add-int/lit8 v4, v6, 20
    aget v7, v2, v15
    xor-int/2addr v1, v7
    ushr-int/lit8 v7, v3, 24
    aget v7, v9, v7
    ushr-int/lit8 v8, v1, 16
    and-int/lit16 v8, v8, 255
    aget v8, v11, v8
    xor-int/2addr v7, v8
    ushr-int/lit8 v8, v10, 8
    and-int/lit16 v8, v8, 255
    aget v8, v12, v8
    xor-int/2addr v7, v8
    and-int/lit16 v8, v5, 255
    aget v8, v13, v8
    xor-int/2addr v7, v8
    add-int/lit8 v8, v6, 21
    aget v4, v2, v4
    xor-int/2addr v4, v7
    ushr-int/lit8 v7, v5, 24
    aget v7, v9, v7
    ushr-int/lit8 v14, v3, 16
    and-int/lit16 v14, v14, 255
    aget v14, v11, v14
    xor-int/2addr v7, v14
    ushr-int/lit8 v14, v1, 8
    and-int/lit16 v14, v14, 255
    aget v14, v12, v14
    xor-int/2addr v7, v14
    and-int/lit16 v14, v10, 255
    aget v14, v13, v14
    xor-int/2addr v7, v14
    add-int/lit8 v14, v6, 22
    aget v8, v2, v8
    xor-int/2addr v7, v8
    ushr-int/lit8 v8, v10, 24
    aget v8, v9, v8
    ushr-int/lit8 v15, v5, 16
    and-int/lit16 v15, v15, 255
    aget v15, v11, v15
    xor-int/2addr v8, v15
    ushr-int/lit8 v15, v3, 8
    and-int/lit16 v15, v15, 255
    aget v15, v12, v15
    xor-int/2addr v8, v15
    and-int/lit16 v15, v1, 255
    aget v15, v13, v15
    xor-int/2addr v8, v15
    add-int/lit8 v15, v6, 23
    aget v14, v2, v14
    xor-int/2addr v8, v14
    const/16 v14, 24
    ushr-int/2addr v1, v14
    aget v1, v9, v1
    const/16 v14, 16
    ushr-int/2addr v10, v14
    and-int/lit16 v10, v10, 255
    aget v10, v11, v10
    xor-int/2addr v1, v10
    const/16 v10, 8
    ushr-int/2addr v5, v10
    and-int/lit16 v5, v5, 255
    aget v5, v12, v5
    xor-int/2addr v1, v5
    and-int/lit16 v3, v3, 255
    aget v3, v13, v3
    xor-int/2addr v1, v3
    add-int/lit8 v3, v6, 24
    aget v5, v2, v15
    xor-int/2addr v1, v5
    ushr-int/lit8 v5, v4, 24
    aget v5, v9, v5
    ushr-int/lit8 v10, v1, 16
    and-int/lit16 v10, v10, 255
    aget v10, v11, v10
    xor-int/2addr v5, v10
    ushr-int/lit8 v10, v8, 8
    and-int/lit16 v10, v10, 255
    aget v10, v12, v10
    xor-int/2addr v5, v10
    and-int/lit16 v10, v7, 255
    aget v10, v13, v10
    xor-int/2addr v5, v10
    add-int/lit8 v10, v6, 25
    aget v3, v2, v3
    xor-int/2addr v3, v5
    ushr-int/lit8 v5, v7, 24
    aget v5, v9, v5
    ushr-int/lit8 v14, v4, 16
    and-int/lit16 v14, v14, 255
    aget v14, v11, v14
    xor-int/2addr v5, v14
    ushr-int/lit8 v14, v1, 8
    and-int/lit16 v14, v14, 255
    aget v14, v12, v14
    xor-int/2addr v5, v14
    and-int/lit16 v14, v8, 255
    aget v14, v13, v14
    xor-int/2addr v5, v14
    add-int/lit8 v14, v6, 26
    aget v10, v2, v10
    xor-int/2addr v5, v10
    ushr-int/lit8 v10, v8, 24
    aget v10, v9, v10
    ushr-int/lit8 v15, v7, 16
    and-int/lit16 v15, v15, 255
    aget v15, v11, v15
    xor-int/2addr v10, v15
    ushr-int/lit8 v15, v4, 8
    and-int/lit16 v15, v15, 255
    aget v15, v12, v15
    xor-int/2addr v10, v15
    and-int/lit16 v15, v1, 255
    aget v15, v13, v15
    xor-int/2addr v10, v15
    add-int/lit8 v15, v6, 27
    aget v14, v2, v14
    xor-int/2addr v10, v14
    const/16 v14, 24
    ushr-int/2addr v1, v14
    aget v1, v9, v1
    const/16 v14, 16
    ushr-int/2addr v8, v14
    and-int/lit16 v8, v8, 255
    aget v8, v11, v8
    xor-int/2addr v1, v8
    const/16 v8, 8
    ushr-int/2addr v7, v8
    and-int/lit16 v7, v7, 255
    aget v7, v12, v7
    xor-int/2addr v1, v7
    and-int/lit16 v4, v4, 255
    aget v4, v13, v4
    xor-int/2addr v1, v4
    add-int/lit8 v4, v6, 28
    aget v7, v2, v15
    xor-int/2addr v1, v7
    ushr-int/lit8 v7, v3, 24
    aget v7, v9, v7
    ushr-int/lit8 v8, v1, 16
    and-int/lit16 v8, v8, 255
    aget v8, v11, v8
    xor-int/2addr v7, v8
    ushr-int/lit8 v8, v10, 8
    and-int/lit16 v8, v8, 255
    aget v8, v12, v8
    xor-int/2addr v7, v8
    and-int/lit16 v8, v5, 255
    aget v8, v13, v8
    xor-int/2addr v7, v8
    add-int/lit8 v8, v6, 29
    aget v4, v2, v4
    xor-int/2addr v4, v7
    ushr-int/lit8 v7, v5, 24
    aget v7, v9, v7
    ushr-int/lit8 v14, v3, 16
    and-int/lit16 v14, v14, 255
    aget v14, v11, v14
    xor-int/2addr v7, v14
    ushr-int/lit8 v14, v1, 8
    and-int/lit16 v14, v14, 255
    aget v14, v12, v14
    xor-int/2addr v7, v14
    and-int/lit16 v14, v10, 255
    aget v14, v13, v14
    xor-int/2addr v7, v14
    add-int/lit8 v14, v6, 30
    aget v8, v2, v8
    xor-int/2addr v7, v8
    ushr-int/lit8 v8, v10, 24
    aget v8, v9, v8
    ushr-int/lit8 v15, v5, 16
    and-int/lit16 v15, v15, 255
    aget v15, v11, v15
    xor-int/2addr v8, v15
    ushr-int/lit8 v15, v3, 8
    and-int/lit16 v15, v15, 255
    aget v15, v12, v15
    xor-int/2addr v8, v15
    and-int/lit16 v15, v1, 255
    aget v15, v13, v15
    xor-int/2addr v8, v15
    add-int/lit8 v15, v6, 31
    aget v14, v2, v14
    xor-int/2addr v8, v14
    const/16 v14, 24
    ushr-int/2addr v1, v14
    aget v1, v9, v1
    const/16 v14, 16
    ushr-int/2addr v10, v14
    and-int/lit16 v10, v10, 255
    aget v10, v11, v10
    xor-int/2addr v1, v10
    const/16 v10, 8
    ushr-int/2addr v5, v10
    and-int/lit16 v5, v5, 255
    aget v5, v12, v5
    xor-int/2addr v1, v5
    and-int/lit16 v3, v3, 255
    aget v3, v13, v3
    xor-int/2addr v1, v3
    add-int/lit8 v3, v6, 32
    aget v5, v2, v15
    xor-int/2addr v1, v5
    ushr-int/lit8 v5, v4, 24
    aget v5, v9, v5
    ushr-int/lit8 v10, v1, 16
    and-int/lit16 v10, v10, 255
    aget v10, v11, v10
    xor-int/2addr v5, v10
    ushr-int/lit8 v10, v8, 8
    and-int/lit16 v10, v10, 255
    aget v10, v12, v10
    xor-int/2addr v5, v10
    and-int/lit16 v10, v7, 255
    aget v10, v13, v10
    xor-int/2addr v5, v10
    add-int/lit8 v10, v6, 33
    aget v3, v2, v3
    xor-int/2addr v3, v5
    ushr-int/lit8 v5, v7, 24
    aget v5, v9, v5
    ushr-int/lit8 v14, v4, 16
    and-int/lit16 v14, v14, 255
    aget v14, v11, v14
    xor-int/2addr v5, v14
    ushr-int/lit8 v14, v1, 8
    and-int/lit16 v14, v14, 255
    aget v14, v12, v14
    xor-int/2addr v5, v14
    and-int/lit16 v14, v8, 255
    aget v14, v13, v14
    xor-int/2addr v5, v14
    add-int/lit8 v14, v6, 34
    aget v10, v2, v10
    xor-int/2addr v5, v10
    ushr-int/lit8 v10, v8, 24
    aget v10, v9, v10
    ushr-int/lit8 v15, v7, 16
    and-int/lit16 v15, v15, 255
    aget v15, v11, v15
    xor-int/2addr v10, v15
    ushr-int/lit8 v15, v4, 8
    and-int/lit16 v15, v15, 255
    aget v15, v12, v15
    xor-int/2addr v10, v15
    and-int/lit16 v15, v1, 255
    aget v15, v13, v15
    xor-int/2addr v10, v15
    add-int/lit8 v6, v6, 35
    aget v14, v2, v14
    xor-int/2addr v10, v14
    const/16 v14, 24
    ushr-int/2addr v1, v14
    aget v1, v9, v1
    const/16 v9, 16
    ushr-int/2addr v8, v9
    and-int/lit16 v8, v8, 255
    aget v8, v11, v8
    xor-int/2addr v1, v8
    const/16 v8, 8
    ushr-int/2addr v7, v8
    and-int/lit16 v7, v7, 255
    aget v7, v12, v7
    xor-int/2addr v1, v7
    and-int/lit16 v4, v4, 255
    aget v4, v13, v4
    xor-int/2addr v1, v4
    aget v4, v2, v6
    xor-int/2addr v1, v4
    const/4 v4, 0
    aget v4, v2, v4
    add-int/lit8 v6, p4, 1
    sget-object v7, Lcom/baidu/bbalbscesium/k/a/b;->k:[B
    ushr-int/lit8 v8, v3, 24
    aget-byte v8, v7, v8
    ushr-int/lit8 v9, v4, 24
    xor-int/2addr v8, v9
    int-to-byte v8, v8
    aput-byte v8, p3, p4
    add-int/lit8 v8, p4, 2
    ushr-int/lit8 v9, v1, 16
    and-int/lit16 v9, v9, 255
    aget-byte v9, v7, v9
    ushr-int/lit8 v11, v4, 16
    xor-int/2addr v9, v11
    int-to-byte v9, v9
    aput-byte v9, p3, v6
    add-int/lit8 v6, p4, 3
    ushr-int/lit8 v9, v10, 8
    and-int/lit16 v9, v9, 255
    aget-byte v9, v7, v9
    ushr-int/lit8 v11, v4, 8
    xor-int/2addr v9, v11
    int-to-byte v9, v9
    aput-byte v9, p3, v8
    add-int/lit8 v8, p4, 4
    and-int/lit16 v9, v5, 255
    aget-byte v9, v7, v9
    xor-int/2addr v4, v9
    int-to-byte v4, v4
    aput-byte v4, p3, v6
    const/4 v4, 1
    aget v4, v2, v4
    add-int/lit8 v6, p4, 5
    ushr-int/lit8 v9, v5, 24
    aget-byte v9, v7, v9
    ushr-int/lit8 v11, v4, 24
    xor-int/2addr v9, v11
    int-to-byte v9, v9
    aput-byte v9, p3, v8
    add-int/lit8 v8, p4, 6
    ushr-int/lit8 v9, v3, 16
    and-int/lit16 v9, v9, 255
    aget-byte v9, v7, v9
    ushr-int/lit8 v11, v4, 16
    xor-int/2addr v9, v11
    int-to-byte v9, v9
    aput-byte v9, p3, v6
    add-int/lit8 v6, p4, 7
    ushr-int/lit8 v9, v1, 8
    and-int/lit16 v9, v9, 255
    aget-byte v9, v7, v9
    ushr-int/lit8 v11, v4, 8
    xor-int/2addr v9, v11
    int-to-byte v9, v9
    aput-byte v9, p3, v8
    add-int/lit8 v8, p4, 8
    and-int/lit16 v9, v10, 255
    aget-byte v9, v7, v9
    xor-int/2addr v4, v9
    int-to-byte v4, v4
    aput-byte v4, p3, v6
    const/4 v4, 2
    aget v4, v2, v4
    add-int/lit8 v6, p4, 9
    ushr-int/lit8 v9, v10, 24
    aget-byte v9, v7, v9
    ushr-int/lit8 v11, v4, 24
    xor-int/2addr v9, v11
    int-to-byte v9, v9
    aput-byte v9, p3, v8
    add-int/lit8 v8, p4, 10
    ushr-int/lit8 v9, v5, 16
    and-int/lit16 v9, v9, 255
    aget-byte v9, v7, v9
    ushr-int/lit8 v11, v4, 16
    xor-int/2addr v9, v11
    int-to-byte v9, v9
    aput-byte v9, p3, v6
    add-int/lit8 v6, p4, 11
    ushr-int/lit8 v9, v3, 8
    and-int/lit16 v9, v9, 255
    aget-byte v9, v7, v9
    ushr-int/lit8 v11, v4, 8
    xor-int/2addr v9, v11
    int-to-byte v9, v9
    aput-byte v9, p3, v8
    add-int/lit8 v8, p4, 12
    and-int/lit16 v9, v1, 255
    aget-byte v9, v7, v9
    xor-int/2addr v4, v9
    int-to-byte v4, v4
    aput-byte v4, p3, v6
    const/4 v4, 3
    aget v2, v2, v4
    add-int/lit8 v4, p4, 13
    const/16 v6, 24
    ushr-int/2addr v1, v6
    aget-byte v1, v7, v1
    ushr-int/lit8 v6, v2, 24
    xor-int/2addr v1, v6
    int-to-byte v1, v1
    aput-byte v1, p3, v8
    add-int/lit8 v1, p4, 14
    const/16 v6, 16
    ushr-int/lit8 v6, v10, 16
    and-int/lit16 v6, v6, 255
    aget-byte v6, v7, v6
    ushr-int/lit8 v8, v2, 16
    xor-int/2addr v6, v8
    int-to-byte v6, v6
    aput-byte v6, p3, v4
    const/16 v4, 15
    add-int/lit8 v4, p4, 15
    const/16 v6, 8
    ushr-int/2addr v5, v6
    and-int/lit16 v5, v5, 255
    aget-byte v5, v7, v5
    ushr-int/lit8 v6, v2, 8
    xor-int/2addr v5, v6
    int-to-byte v5, v5
    aput-byte v5, p3, v1
    and-int/lit16 v1, v3, 255
    aget-byte v1, v7, v1
    xor-int/2addr v1, v2
    int-to-byte v1, v1
    aput-byte v1, p3, v4
    return-void
.end method

.method b([BI[BI)V
  .registers 21
    move-object/from16 v0, p0
    add-int/lit8 v1, p2, 1
    aget-byte v2, p1, p2
    shl-int/lit8 v2, v2, 24
    add-int/lit8 v3, p2, 2
    aget-byte v1, p1, v1
    and-int/lit16 v1, v1, 255
    shl-int/lit8 v1, v1, 16
    or-int/2addr v1, v2
    add-int/lit8 v2, p2, 3
    aget-byte v3, p1, v3
    and-int/lit16 v3, v3, 255
    shl-int/lit8 v3, v3, 8
    or-int/2addr v1, v3
    add-int/lit8 v3, p2, 4
    aget-byte v2, p1, v2
    and-int/lit16 v2, v2, 255
    or-int/2addr v1, v2
    iget-object v2, v0, Lcom/baidu/bbalbscesium/k/a/b;->f:[I
    const/4 v4, 0
    aget v4, v2, v4
    xor-int/2addr v1, v4
    add-int/lit8 v4, p2, 5
    aget-byte v3, p1, v3
    shl-int/lit8 v3, v3, 24
    add-int/lit8 v5, p2, 6
    aget-byte v4, p1, v4
    and-int/lit16 v4, v4, 255
    shl-int/lit8 v4, v4, 16
    or-int/2addr v3, v4
    add-int/lit8 v4, p2, 7
    aget-byte v5, p1, v5
    and-int/lit16 v5, v5, 255
    shl-int/lit8 v5, v5, 8
    or-int/2addr v3, v5
    add-int/lit8 v5, p2, 8
    aget-byte v4, p1, v4
    and-int/lit16 v4, v4, 255
    or-int/2addr v3, v4
    const/4 v4, 1
    aget v4, v2, v4
    xor-int/2addr v3, v4
    add-int/lit8 v4, p2, 9
    aget-byte v5, p1, v5
    shl-int/lit8 v5, v5, 24
    add-int/lit8 v6, p2, 10
    aget-byte v4, p1, v4
    and-int/lit16 v4, v4, 255
    shl-int/lit8 v4, v4, 16
    or-int/2addr v4, v5
    add-int/lit8 v5, p2, 11
    aget-byte v6, p1, v6
    and-int/lit16 v6, v6, 255
    shl-int/lit8 v6, v6, 8
    or-int/2addr v4, v6
    add-int/lit8 v6, p2, 12
    aget-byte v5, p1, v5
    and-int/lit16 v5, v5, 255
    or-int/2addr v4, v5
    const/4 v5, 2
    aget v5, v2, v5
    xor-int/2addr v4, v5
    add-int/lit8 v5, p2, 13
    aget-byte v6, p1, v6
    shl-int/lit8 v6, v6, 24
    add-int/lit8 v7, p2, 14
    aget-byte v5, p1, v5
    and-int/lit16 v5, v5, 255
    shl-int/lit8 v5, v5, 16
    or-int/2addr v5, v6
    add-int/lit8 v6, p2, 15
    aget-byte v7, p1, v7
    and-int/lit16 v7, v7, 255
    shl-int/lit8 v7, v7, 8
    or-int/2addr v5, v7
    aget-byte v6, p1, v6
    and-int/lit16 v6, v6, 255
    or-int/2addr v5, v6
    const/4 v6, 3
    aget v2, v2, v6
    xor-int/2addr v2, v5
    const/4 v5, 4
  :L0
    iget v7, v0, Lcom/baidu/bbalbscesium/k/a/b;->g:I
    if-ge v5, v7, :L1
    sget-object v7, Lcom/baidu/bbalbscesium/k/a/b;->l:[I
    ushr-int/lit8 v8, v1, 24
    aget v8, v7, v8
    sget-object v9, Lcom/baidu/bbalbscesium/k/a/b;->m:[I
    ushr-int/lit8 v10, v3, 16
    and-int/lit16 v10, v10, 255
    aget v10, v9, v10
    xor-int/2addr v8, v10
    sget-object v10, Lcom/baidu/bbalbscesium/k/a/b;->n:[I
    ushr-int/lit8 v11, v4, 8
    and-int/lit16 v11, v11, 255
    aget v11, v10, v11
    xor-int/2addr v8, v11
    sget-object v11, Lcom/baidu/bbalbscesium/k/a/b;->o:[I
    and-int/lit16 v12, v2, 255
    aget v12, v11, v12
    xor-int/2addr v8, v12
    iget-object v12, v0, Lcom/baidu/bbalbscesium/k/a/b;->f:[I
    add-int/lit8 v13, v5, 1
    aget v14, v12, v5
    xor-int/2addr v8, v14
    ushr-int/lit8 v14, v3, 24
    aget v14, v7, v14
    ushr-int/lit8 v15, v4, 16
    and-int/lit16 v15, v15, 255
    aget v15, v9, v15
    xor-int/2addr v14, v15
    ushr-int/lit8 v15, v2, 8
    and-int/lit16 v15, v15, 255
    aget v15, v10, v15
    xor-int/2addr v14, v15
    and-int/lit16 v15, v1, 255
    aget v15, v11, v15
    xor-int/2addr v14, v15
    add-int/lit8 v15, v5, 2
    aget v13, v12, v13
    xor-int/2addr v13, v14
    ushr-int/lit8 v14, v4, 24
    aget v14, v7, v14
    ushr-int/lit8 v6, v2, 16
    and-int/lit16 v6, v6, 255
    aget v6, v9, v6
    xor-int/2addr v6, v14
    ushr-int/lit8 v14, v1, 8
    and-int/lit16 v14, v14, 255
    aget v14, v10, v14
    xor-int/2addr v6, v14
    and-int/lit16 v14, v3, 255
    aget v14, v11, v14
    xor-int/2addr v6, v14
    add-int/lit8 v14, v5, 3
    aget v15, v12, v15
    xor-int/2addr v6, v15
    ushr-int/lit8 v2, v2, 24
    aget v2, v7, v2
    ushr-int/lit8 v1, v1, 16
    and-int/lit16 v1, v1, 255
    aget v1, v9, v1
    xor-int/2addr v1, v2
    ushr-int/lit8 v2, v3, 8
    and-int/lit16 v2, v2, 255
    aget v2, v10, v2
    xor-int/2addr v1, v2
    and-int/lit16 v2, v4, 255
    aget v2, v11, v2
    xor-int/2addr v1, v2
    add-int/lit8 v5, v5, 4
    aget v2, v12, v14
    xor-int/2addr v2, v1
    move v4, v6
    move v1, v8
    move v3, v13
    const/4 v6, 3
    goto/16 :L0
  :L1
    iget-object v6, v0, Lcom/baidu/bbalbscesium/k/a/b;->f:[I
    add-int/lit8 v7, v5, 1
    aget v8, v6, v5
    add-int/lit8 v9, p4, 1
    sget-object v10, Lcom/baidu/bbalbscesium/k/a/b;->j:[B
    ushr-int/lit8 v11, v1, 24
    aget-byte v11, v10, v11
    ushr-int/lit8 v12, v8, 24
    xor-int/2addr v11, v12
    int-to-byte v11, v11
    aput-byte v11, p3, p4
    add-int/lit8 v11, p4, 2
    ushr-int/lit8 v12, v3, 16
    and-int/lit16 v12, v12, 255
    aget-byte v12, v10, v12
    ushr-int/lit8 v13, v8, 16
    xor-int/2addr v12, v13
    int-to-byte v12, v12
    aput-byte v12, p3, v9
    add-int/lit8 v9, p4, 3
    ushr-int/lit8 v12, v4, 8
    and-int/lit16 v12, v12, 255
    aget-byte v12, v10, v12
    ushr-int/lit8 v13, v8, 8
    xor-int/2addr v12, v13
    int-to-byte v12, v12
    aput-byte v12, p3, v11
    add-int/lit8 v11, p4, 4
    and-int/lit16 v12, v2, 255
    aget-byte v12, v10, v12
    xor-int/2addr v8, v12
    int-to-byte v8, v8
    aput-byte v8, p3, v9
    add-int/lit8 v8, v5, 2
    aget v7, v6, v7
    add-int/lit8 v9, p4, 5
    ushr-int/lit8 v12, v3, 24
    aget-byte v12, v10, v12
    ushr-int/lit8 v13, v7, 24
    xor-int/2addr v12, v13
    int-to-byte v12, v12
    aput-byte v12, p3, v11
    add-int/lit8 v11, p4, 6
    ushr-int/lit8 v12, v4, 16
    and-int/lit16 v12, v12, 255
    aget-byte v12, v10, v12
    ushr-int/lit8 v13, v7, 16
    xor-int/2addr v12, v13
    int-to-byte v12, v12
    aput-byte v12, p3, v9
    add-int/lit8 v9, p4, 7
    ushr-int/lit8 v12, v2, 8
    and-int/lit16 v12, v12, 255
    aget-byte v12, v10, v12
    ushr-int/lit8 v13, v7, 8
    xor-int/2addr v12, v13
    int-to-byte v12, v12
    aput-byte v12, p3, v11
    add-int/lit8 v11, p4, 8
    and-int/lit16 v12, v1, 255
    aget-byte v12, v10, v12
    xor-int/2addr v7, v12
    int-to-byte v7, v7
    aput-byte v7, p3, v9
    const/4 v7, 3
    add-int/2addr v5, v7
    aget v7, v6, v8
    add-int/lit8 v8, p4, 9
    ushr-int/lit8 v9, v4, 24
    aget-byte v9, v10, v9
    ushr-int/lit8 v12, v7, 24
    xor-int/2addr v9, v12
    int-to-byte v9, v9
    aput-byte v9, p3, v11
    add-int/lit8 v9, p4, 10
    ushr-int/lit8 v11, v2, 16
    and-int/lit16 v11, v11, 255
    aget-byte v11, v10, v11
    ushr-int/lit8 v12, v7, 16
    xor-int/2addr v11, v12
    int-to-byte v11, v11
    aput-byte v11, p3, v8
    add-int/lit8 v8, p4, 11
    ushr-int/lit8 v11, v1, 8
    and-int/lit16 v11, v11, 255
    aget-byte v11, v10, v11
    ushr-int/lit8 v12, v7, 8
    xor-int/2addr v11, v12
    int-to-byte v11, v11
    aput-byte v11, p3, v9
    add-int/lit8 v9, p4, 12
    and-int/lit16 v11, v3, 255
    aget-byte v11, v10, v11
    xor-int/2addr v7, v11
    int-to-byte v7, v7
    aput-byte v7, p3, v8
    aget v5, v6, v5
    add-int/lit8 v6, p4, 13
    ushr-int/lit8 v2, v2, 24
    aget-byte v2, v10, v2
    ushr-int/lit8 v7, v5, 24
    xor-int/2addr v2, v7
    int-to-byte v2, v2
    aput-byte v2, p3, v9
    add-int/lit8 v2, p4, 14
    ushr-int/lit8 v1, v1, 16
    and-int/lit16 v1, v1, 255
    aget-byte v1, v10, v1
    ushr-int/lit8 v7, v5, 16
    xor-int/2addr v1, v7
    int-to-byte v1, v1
    aput-byte v1, p3, v6
    add-int/lit8 v1, p4, 15
    ushr-int/lit8 v3, v3, 8
    and-int/lit16 v3, v3, 255
    aget-byte v3, v10, v3
    ushr-int/lit8 v6, v5, 8
    xor-int/2addr v3, v6
    int-to-byte v3, v3
    aput-byte v3, p3, v2
    and-int/lit16 v2, v4, 255
    aget-byte v2, v10, v2
    xor-int/2addr v2, v5
    int-to-byte v2, v2
    aput-byte v2, p3, v1
    return-void
.end method
