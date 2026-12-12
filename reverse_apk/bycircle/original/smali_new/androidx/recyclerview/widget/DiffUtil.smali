.class public Landroidx/recyclerview/widget/DiffUtil;
.super Ljava/lang/Object;
.source "DiffUtil.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/recyclerview/widget/DiffUtil$CenteredArray;,
    Landroidx/recyclerview/widget/DiffUtil$PostponedUpdate;,
    Landroidx/recyclerview/widget/DiffUtil$DiffResult;,
    Landroidx/recyclerview/widget/DiffUtil$Range;,
    Landroidx/recyclerview/widget/DiffUtil$Snake;,
    Landroidx/recyclerview/widget/DiffUtil$Diagonal;,
    Landroidx/recyclerview/widget/DiffUtil$ItemCallback;,
    Landroidx/recyclerview/widget/DiffUtil$Callback;
  }
.end annotation

.field private final static DIAGONAL_COMPARATOR:Ljava/util/Comparator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Comparator<",
      "Landroidx/recyclerview/widget/DiffUtil$Diagonal;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 1
  .line 87
    new-instance v0, Landroidx/recyclerview/widget/DiffUtil$1;
    invoke-direct { v0 }, Landroidx/recyclerview/widget/DiffUtil$1;-><init>()V
    sput-object v0, Landroidx/recyclerview/widget/DiffUtil;->DIAGONAL_COMPARATOR:Ljava/util/Comparator;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 83
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static backward(Landroidx/recyclerview/widget/DiffUtil$Range;Landroidx/recyclerview/widget/DiffUtil$Callback;Landroidx/recyclerview/widget/DiffUtil$CenteredArray;Landroidx/recyclerview/widget/DiffUtil$CenteredArray;I)Landroidx/recyclerview/widget/DiffUtil$Snake;
  .registers 16
  .line 274
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/DiffUtil$Range;->oldSize()I
    move-result v0
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/DiffUtil$Range;->newSize()I
    move-result v1
    sub-int/2addr v0, v1
    rem-int/lit8 v0, v0, 2
    const/4 v1, 1
    if-nez v0, :L0
    move v0, v1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 275
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/DiffUtil$Range;->oldSize()I
    move-result v2
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/DiffUtil$Range;->newSize()I
    move-result v3
    sub-int/2addr v2, v3
    neg-int v3, p4
    move v4, v3
  :L2
    if-gt v4, p4, :L11
    if-eq v4, v3, :L4
    if-eq v4, p4, :L3
    add-int/lit8 v5, v4, 1
  .line 287
    invoke-virtual { p3, v5 }, Landroidx/recyclerview/widget/DiffUtil$CenteredArray;->get(I)I
    move-result v5
    add-int/lit8 v6, v4, -1
    invoke-virtual { p3, v6 }, Landroidx/recyclerview/widget/DiffUtil$CenteredArray;->get(I)I
    move-result v6
    if-ge v5, v6, :L3
    goto :L4
  :L3
    add-int/lit8 v5, v4, -1
  .line 292
    invoke-virtual { p3, v5 }, Landroidx/recyclerview/widget/DiffUtil$CenteredArray;->get(I)I
    move-result v5
    add-int/lit8 v6, v5, -1
    goto :L5
  :L4
    add-int/lit8 v5, v4, 1
  .line 289
    invoke-virtual { p3, v5 }, Landroidx/recyclerview/widget/DiffUtil$CenteredArray;->get(I)I
    move-result v5
    move v6, v5
  :L5
  .line 295
    iget v7, p0, Landroidx/recyclerview/widget/DiffUtil$Range;->newListEnd:I
    iget v8, p0, Landroidx/recyclerview/widget/DiffUtil$Range;->oldListEnd:I
    sub-int/2addr v8, v6
    sub-int/2addr v8, v4
    sub-int/2addr v7, v8
    if-eqz p4, :L7
    if-eq v6, v5, :L6
    goto :L7
  :L6
    add-int/lit8 v8, v7, 1
    goto :L8
  :L7
    move v8, v7
  :L8
  .line 298
    iget v9, p0, Landroidx/recyclerview/widget/DiffUtil$Range;->oldListStart:I
    if-le v6, v9, :L9
    iget v9, p0, Landroidx/recyclerview/widget/DiffUtil$Range;->newListStart:I
    if-le v7, v9, :L9
    add-int/lit8 v9, v6, -1
    add-int/lit8 v10, v7, -1
  .line 300
    invoke-virtual { p1, v9, v10 }, Landroidx/recyclerview/widget/DiffUtil$Callback;->areItemsTheSame(II)Z
    move-result v9
    if-eqz v9, :L9
    add-int/lit8 v6, v6, -1
    add-int/lit8 v7, v7, -1
    goto :L8
  :L9
  .line 305
    invoke-virtual { p3, v4, v6 }, Landroidx/recyclerview/widget/DiffUtil$CenteredArray;->set(II)V
    if-eqz v0, :L10
    sub-int v9, v2, v4
    if-lt v9, v3, :L10
    if-gt v9, p4, :L10
  .line 313
    invoke-virtual { p2, v9 }, Landroidx/recyclerview/widget/DiffUtil$CenteredArray;->get(I)I
    move-result v9
    if-lt v9, v6, :L10
  .line 315
    new-instance p0, Landroidx/recyclerview/widget/DiffUtil$Snake;
    invoke-direct { p0 }, Landroidx/recyclerview/widget/DiffUtil$Snake;-><init>()V
  .line 317
    iput v6, p0, Landroidx/recyclerview/widget/DiffUtil$Snake;->startX:I
  .line 318
    iput v7, p0, Landroidx/recyclerview/widget/DiffUtil$Snake;->startY:I
  .line 319
    iput v5, p0, Landroidx/recyclerview/widget/DiffUtil$Snake;->endX:I
  .line 320
    iput v8, p0, Landroidx/recyclerview/widget/DiffUtil$Snake;->endY:I
  .line 321
    iput-boolean v1, p0, Landroidx/recyclerview/widget/DiffUtil$Snake;->reverse:Z
    return-object p0
  :L10
    add-int/lit8 v4, v4, 2
    goto :L2
  :L11
    const/4 p0, 0
    return-object p0
.end method

.method public static calculateDiff(Landroidx/recyclerview/widget/DiffUtil$Callback;)Landroidx/recyclerview/widget/DiffUtil$DiffResult;
  .registers 2
    const/4 v0, 1
  .line 106
    invoke-static { p0, v0 }, Landroidx/recyclerview/widget/DiffUtil;->calculateDiff(Landroidx/recyclerview/widget/DiffUtil$Callback;Z)Landroidx/recyclerview/widget/DiffUtil$DiffResult;
    move-result-object p0
    return-object p0
.end method

.method public static calculateDiff(Landroidx/recyclerview/widget/DiffUtil$Callback;Z)Landroidx/recyclerview/widget/DiffUtil$DiffResult;
  .registers 11
  .line 124
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/DiffUtil$Callback;->getOldListSize()I
    move-result v0
  .line 125
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/DiffUtil$Callback;->getNewListSize()I
    move-result v1
  .line 127
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct { v4 }, Ljava/util/ArrayList;-><init>()V
  .line 131
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  .line 133
    new-instance v3, Landroidx/recyclerview/widget/DiffUtil$Range;
    const/4 v5, 0
    invoke-direct { v3, v5, v0, v5, v1 }, Landroidx/recyclerview/widget/DiffUtil$Range;-><init>(IIII)V
    invoke-interface { v2, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/2addr v0, v1
    add-int/lit8 v0, v0, 1
  .line 135
    div-int/lit8 v0, v0, 2
  .line 139
    new-instance v1, Landroidx/recyclerview/widget/DiffUtil$CenteredArray;
    mul-int/lit8 v0, v0, 2
    add-int/lit8 v0, v0, 1
    invoke-direct { v1, v0 }, Landroidx/recyclerview/widget/DiffUtil$CenteredArray;-><init>(I)V
  .line 140
    new-instance v3, Landroidx/recyclerview/widget/DiffUtil$CenteredArray;
    invoke-direct { v3, v0 }, Landroidx/recyclerview/widget/DiffUtil$CenteredArray;-><init>(I)V
  .line 143
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  :L0
  .line 144
    invoke-interface { v2 }, Ljava/util/List;->isEmpty()Z
    move-result v5
    if-nez v5, :L5
  .line 145
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result v5
    add-int/lit8 v5, v5, -1
    invoke-interface { v2, v5 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Landroidx/recyclerview/widget/DiffUtil$Range;
  .line 146
    invoke-static { v5, p0, v1, v3 }, Landroidx/recyclerview/widget/DiffUtil;->midPoint(Landroidx/recyclerview/widget/DiffUtil$Range;Landroidx/recyclerview/widget/DiffUtil$Callback;Landroidx/recyclerview/widget/DiffUtil$CenteredArray;Landroidx/recyclerview/widget/DiffUtil$CenteredArray;)Landroidx/recyclerview/widget/DiffUtil$Snake;
    move-result-object v6
    if-eqz v6, :L4
  .line 149
    invoke-virtual { v6 }, Landroidx/recyclerview/widget/DiffUtil$Snake;->diagonalSize()I
    move-result v7
    if-lez v7, :L1
  .line 150
    invoke-virtual { v6 }, Landroidx/recyclerview/widget/DiffUtil$Snake;->toDiagonal()Landroidx/recyclerview/widget/DiffUtil$Diagonal;
    move-result-object v7
    invoke-interface { v4, v7 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L1
  .line 153
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v7
    if-eqz v7, :L2
    new-instance v7, Landroidx/recyclerview/widget/DiffUtil$Range;
    invoke-direct { v7 }, Landroidx/recyclerview/widget/DiffUtil$Range;-><init>()V
    goto :L3
  :L2
  .line 154
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v7
    add-int/lit8 v7, v7, -1
  .line 153
    invoke-interface { v0, v7 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Landroidx/recyclerview/widget/DiffUtil$Range;
  :L3
  .line 155
    iget v8, v5, Landroidx/recyclerview/widget/DiffUtil$Range;->oldListStart:I
    iput v8, v7, Landroidx/recyclerview/widget/DiffUtil$Range;->oldListStart:I
  .line 156
    iget v8, v5, Landroidx/recyclerview/widget/DiffUtil$Range;->newListStart:I
    iput v8, v7, Landroidx/recyclerview/widget/DiffUtil$Range;->newListStart:I
  .line 157
    iget v8, v6, Landroidx/recyclerview/widget/DiffUtil$Snake;->startX:I
    iput v8, v7, Landroidx/recyclerview/widget/DiffUtil$Range;->oldListEnd:I
  .line 158
    iget v8, v6, Landroidx/recyclerview/widget/DiffUtil$Snake;->startY:I
    iput v8, v7, Landroidx/recyclerview/widget/DiffUtil$Range;->newListEnd:I
  .line 159
    invoke-interface { v2, v7 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 164
    iget v7, v5, Landroidx/recyclerview/widget/DiffUtil$Range;->oldListEnd:I
    iput v7, v5, Landroidx/recyclerview/widget/DiffUtil$Range;->oldListEnd:I
  .line 165
    iget v7, v5, Landroidx/recyclerview/widget/DiffUtil$Range;->newListEnd:I
    iput v7, v5, Landroidx/recyclerview/widget/DiffUtil$Range;->newListEnd:I
  .line 166
    iget v7, v6, Landroidx/recyclerview/widget/DiffUtil$Snake;->endX:I
    iput v7, v5, Landroidx/recyclerview/widget/DiffUtil$Range;->oldListStart:I
  .line 167
    iget v6, v6, Landroidx/recyclerview/widget/DiffUtil$Snake;->endY:I
    iput v6, v5, Landroidx/recyclerview/widget/DiffUtil$Range;->newListStart:I
  .line 168
    invoke-interface { v2, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L4
  .line 170
    invoke-interface { v0, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L5
  .line 175
    sget-object v0, Landroidx/recyclerview/widget/DiffUtil;->DIAGONAL_COMPARATOR:Ljava/util/Comparator;
    invoke-static { v4, v0 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 177
    new-instance v2, Landroidx/recyclerview/widget/DiffUtil$DiffResult;
  .line 178
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/DiffUtil$CenteredArray;->backingData()[I
    move-result-object v5
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/DiffUtil$CenteredArray;->backingData()[I
    move-result-object v6
    move-object v3, p0
    move v7, p1
    invoke-direct/range { v2 .. v7 }, Landroidx/recyclerview/widget/DiffUtil$DiffResult;-><init>(Landroidx/recyclerview/widget/DiffUtil$Callback;Ljava/util/List;[I[IZ)V
    return-object v2
.end method

.method private static forward(Landroidx/recyclerview/widget/DiffUtil$Range;Landroidx/recyclerview/widget/DiffUtil$Callback;Landroidx/recyclerview/widget/DiffUtil$CenteredArray;Landroidx/recyclerview/widget/DiffUtil$CenteredArray;I)Landroidx/recyclerview/widget/DiffUtil$Snake;
  .registers 16
  .line 217
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/DiffUtil$Range;->oldSize()I
    move-result v0
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/DiffUtil$Range;->newSize()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v0
    rem-int/lit8 v0, v0, 2
    const/4 v1, 0
    const/4 v2, 1
    if-ne v0, v2, :L0
    goto :L1
  :L0
    move v2, v1
  :L1
  .line 218
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/DiffUtil$Range;->oldSize()I
    move-result v0
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/DiffUtil$Range;->newSize()I
    move-result v3
    sub-int/2addr v0, v3
    neg-int v3, p4
    move v4, v3
  :L2
    if-gt v4, p4, :L11
    if-eq v4, v3, :L4
    if-eq v4, p4, :L3
    add-int/lit8 v5, v4, 1
  .line 226
    invoke-virtual { p2, v5 }, Landroidx/recyclerview/widget/DiffUtil$CenteredArray;->get(I)I
    move-result v5
    add-int/lit8 v6, v4, -1
    invoke-virtual { p2, v6 }, Landroidx/recyclerview/widget/DiffUtil$CenteredArray;->get(I)I
    move-result v6
    if-le v5, v6, :L3
    goto :L4
  :L3
    add-int/lit8 v5, v4, -1
  .line 231
    invoke-virtual { p2, v5 }, Landroidx/recyclerview/widget/DiffUtil$CenteredArray;->get(I)I
    move-result v5
    add-int/lit8 v6, v5, 1
    goto :L5
  :L4
    add-int/lit8 v5, v4, 1
  .line 228
    invoke-virtual { p2, v5 }, Landroidx/recyclerview/widget/DiffUtil$CenteredArray;->get(I)I
    move-result v5
    move v6, v5
  :L5
  .line 234
    iget v7, p0, Landroidx/recyclerview/widget/DiffUtil$Range;->newListStart:I
    iget v8, p0, Landroidx/recyclerview/widget/DiffUtil$Range;->oldListStart:I
    sub-int v8, v6, v8
    add-int/2addr v7, v8
    sub-int/2addr v7, v4
    if-eqz p4, :L7
    if-eq v6, v5, :L6
    goto :L7
  :L6
    add-int/lit8 v8, v7, -1
    goto :L8
  :L7
    move v8, v7
  :L8
  .line 237
    iget v9, p0, Landroidx/recyclerview/widget/DiffUtil$Range;->oldListEnd:I
    if-ge v6, v9, :L9
    iget v9, p0, Landroidx/recyclerview/widget/DiffUtil$Range;->newListEnd:I
    if-ge v7, v9, :L9
  .line 239
    invoke-virtual { p1, v6, v7 }, Landroidx/recyclerview/widget/DiffUtil$Callback;->areItemsTheSame(II)Z
    move-result v9
    if-eqz v9, :L9
    add-int/lit8 v6, v6, 1
    add-int/lit8 v7, v7, 1
    goto :L8
  :L9
  .line 244
    invoke-virtual { p2, v4, v6 }, Landroidx/recyclerview/widget/DiffUtil$CenteredArray;->set(II)V
    if-eqz v2, :L10
    sub-int v9, v0, v4
    add-int/lit8 v10, v3, 1
    if-lt v9, v10, :L10
    add-int/lit8 v10, p4, -1
    if-gt v9, v10, :L10
  .line 252
    invoke-virtual { p3, v9 }, Landroidx/recyclerview/widget/DiffUtil$CenteredArray;->get(I)I
    move-result v9
    if-gt v9, v6, :L10
  .line 254
    new-instance p0, Landroidx/recyclerview/widget/DiffUtil$Snake;
    invoke-direct { p0 }, Landroidx/recyclerview/widget/DiffUtil$Snake;-><init>()V
  .line 255
    iput v5, p0, Landroidx/recyclerview/widget/DiffUtil$Snake;->startX:I
  .line 256
    iput v8, p0, Landroidx/recyclerview/widget/DiffUtil$Snake;->startY:I
  .line 257
    iput v6, p0, Landroidx/recyclerview/widget/DiffUtil$Snake;->endX:I
  .line 258
    iput v7, p0, Landroidx/recyclerview/widget/DiffUtil$Snake;->endY:I
  .line 259
    iput-boolean v1, p0, Landroidx/recyclerview/widget/DiffUtil$Snake;->reverse:Z
    return-object p0
  :L10
    add-int/lit8 v4, v4, 2
    goto :L2
  :L11
    const/4 p0, 0
    return-object p0
.end method

.method private static midPoint(Landroidx/recyclerview/widget/DiffUtil$Range;Landroidx/recyclerview/widget/DiffUtil$Callback;Landroidx/recyclerview/widget/DiffUtil$CenteredArray;Landroidx/recyclerview/widget/DiffUtil$CenteredArray;)Landroidx/recyclerview/widget/DiffUtil$Snake;
  .registers 8
  .line 191
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/DiffUtil$Range;->oldSize()I
    move-result v0
    const/4 v1, 0
    const/4 v2, 1
    if-lt v0, v2, :L4
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/DiffUtil$Range;->newSize()I
    move-result v0
    if-ge v0, v2, :L0
    goto :L4
  :L0
  .line 194
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/DiffUtil$Range;->oldSize()I
    move-result v0
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/DiffUtil$Range;->newSize()I
    move-result v3
    add-int/2addr v0, v3
    add-int/2addr v0, v2
    div-int/lit8 v0, v0, 2
  .line 195
    iget v3, p0, Landroidx/recyclerview/widget/DiffUtil$Range;->oldListStart:I
    invoke-virtual { p2, v2, v3 }, Landroidx/recyclerview/widget/DiffUtil$CenteredArray;->set(II)V
  .line 196
    iget v3, p0, Landroidx/recyclerview/widget/DiffUtil$Range;->oldListEnd:I
    invoke-virtual { p3, v2, v3 }, Landroidx/recyclerview/widget/DiffUtil$CenteredArray;->set(II)V
    const/4 v2, 0
  :L1
    if-ge v2, v0, :L4
  .line 198
    invoke-static { p0, p1, p2, p3, v2 }, Landroidx/recyclerview/widget/DiffUtil;->forward(Landroidx/recyclerview/widget/DiffUtil$Range;Landroidx/recyclerview/widget/DiffUtil$Callback;Landroidx/recyclerview/widget/DiffUtil$CenteredArray;Landroidx/recyclerview/widget/DiffUtil$CenteredArray;I)Landroidx/recyclerview/widget/DiffUtil$Snake;
    move-result-object v3
    if-eqz v3, :L2
    return-object v3
  :L2
  .line 202
    invoke-static { p0, p1, p2, p3, v2 }, Landroidx/recyclerview/widget/DiffUtil;->backward(Landroidx/recyclerview/widget/DiffUtil$Range;Landroidx/recyclerview/widget/DiffUtil$Callback;Landroidx/recyclerview/widget/DiffUtil$CenteredArray;Landroidx/recyclerview/widget/DiffUtil$CenteredArray;I)Landroidx/recyclerview/widget/DiffUtil$Snake;
    move-result-object v3
    if-eqz v3, :L3
    return-object v3
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
    return-object v1
.end method
