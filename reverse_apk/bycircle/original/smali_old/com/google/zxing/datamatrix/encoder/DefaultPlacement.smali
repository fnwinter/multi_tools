.class public Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;
.super Ljava/lang/Object;
.source "DefaultPlacement.java"

.field private final bits:[B

.field private final codewords:Ljava/lang/CharSequence;

.field private final numcols:I

.field private final numrows:I

.method public constructor <init>(Ljava/lang/CharSequence;II)V
  .registers 4
  .line 38
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 39
    iput-object p1, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->codewords:Ljava/lang/CharSequence;
  .line 40
    iput p2, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
  .line 41
    iput p3, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    mul-int/2addr p2, p3
  .line 42
    new-array p1, p2, [B
    iput-object p1, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->bits:[B
    const/4 p2, -1
  .line 43
    invoke-static { p1, p2 }, Ljava/util/Arrays;->fill([BB)V
    return-void
.end method

.method private corner1(I)V
  .registers 8
  .line 155
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    const/4 v1, 1
    sub-int/2addr v0, v1
    const/4 v2, 0
    invoke-direct { p0, v0, v2, p1, v1 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 156
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    sub-int/2addr v0, v1
    const/4 v3, 2
    invoke-direct { p0, v0, v1, p1, v3 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 157
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    sub-int/2addr v0, v1
    const/4 v4, 3
    invoke-direct { p0, v0, v3, p1, v4 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 158
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v0, v3
    const/4 v5, 4
    invoke-direct { p0, v2, v0, p1, v5 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 159
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v0, v1
    const/4 v5, 5
    invoke-direct { p0, v2, v0, p1, v5 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 160
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v0, v1
    const/4 v2, 6
    invoke-direct { p0, v1, v0, p1, v2 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 161
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v0, v1
    const/4 v2, 7
    invoke-direct { p0, v3, v0, p1, v2 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 162
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v0, v1
    const/16 v1, 8
    invoke-direct { p0, v4, v0, p1, v1 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
    return-void
.end method

.method private corner2(I)V
  .registers 8
  .line 166
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    const/4 v1, 3
    sub-int/2addr v0, v1
    const/4 v2, 0
    const/4 v3, 1
    invoke-direct { p0, v0, v2, p1, v3 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 167
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    const/4 v4, 2
    sub-int/2addr v0, v4
    invoke-direct { p0, v0, v2, p1, v4 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 168
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    sub-int/2addr v0, v3
    invoke-direct { p0, v0, v2, p1, v1 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 169
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    const/4 v5, 4
    sub-int/2addr v0, v5
    invoke-direct { p0, v2, v0, p1, v5 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 170
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v0, v1
    const/4 v1, 5
    invoke-direct { p0, v2, v0, p1, v1 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 171
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v0, v4
    const/4 v1, 6
    invoke-direct { p0, v2, v0, p1, v1 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 172
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v0, v3
    const/4 v1, 7
    invoke-direct { p0, v2, v0, p1, v1 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 173
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v0, v3
    const/16 v1, 8
    invoke-direct { p0, v3, v0, p1, v1 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
    return-void
.end method

.method private corner3(I)V
  .registers 8
  .line 177
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    const/4 v1, 3
    sub-int/2addr v0, v1
    const/4 v2, 0
    const/4 v3, 1
    invoke-direct { p0, v0, v2, p1, v3 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 178
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    const/4 v4, 2
    sub-int/2addr v0, v4
    invoke-direct { p0, v0, v2, p1, v4 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 179
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    sub-int/2addr v0, v3
    invoke-direct { p0, v0, v2, p1, v1 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 180
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v0, v4
    const/4 v5, 4
    invoke-direct { p0, v2, v0, p1, v5 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 181
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v0, v3
    const/4 v5, 5
    invoke-direct { p0, v2, v0, p1, v5 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 182
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v0, v3
    const/4 v2, 6
    invoke-direct { p0, v3, v0, p1, v2 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 183
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v0, v3
    const/4 v2, 7
    invoke-direct { p0, v4, v0, p1, v2 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 184
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v0, v3
    const/16 v2, 8
    invoke-direct { p0, v1, v0, p1, v2 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
    return-void
.end method

.method private corner4(I)V
  .registers 8
  .line 188
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    const/4 v1, 1
    sub-int/2addr v0, v1
    const/4 v2, 0
    invoke-direct { p0, v0, v2, p1, v1 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 189
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    sub-int/2addr v0, v1
    iget v3, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v3, v1
    const/4 v4, 2
    invoke-direct { p0, v0, v3, p1, v4 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 190
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    const/4 v3, 3
    sub-int/2addr v0, v3
    invoke-direct { p0, v2, v0, p1, v3 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 191
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v0, v4
    const/4 v5, 4
    invoke-direct { p0, v2, v0, p1, v5 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 192
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v0, v1
    const/4 v5, 5
    invoke-direct { p0, v2, v0, p1, v5 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 193
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v0, v3
    const/4 v2, 6
    invoke-direct { p0, v1, v0, p1, v2 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 194
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v0, v4
    const/4 v2, 7
    invoke-direct { p0, v1, v0, p1, v2 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
  .line 195
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v0, v1
    const/16 v2, 8
    invoke-direct { p0, v1, v0, p1, v2 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
    return-void
.end method

.method private module(IIII)V
  .registers 6
    if-gez p1, :L0
  .line 123
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    add-int/2addr p1, v0
    add-int/lit8 v0, v0, 4
  .line 124
    rem-int/lit8 v0, v0, 8
    rsub-int/lit8 v0, v0, 4
    add-int/2addr p2, v0
  :L0
    if-gez p2, :L1
  .line 127
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    add-int/2addr p2, v0
    add-int/lit8 v0, v0, 4
  .line 128
    rem-int/lit8 v0, v0, 8
    rsub-int/lit8 v0, v0, 4
    add-int/2addr p1, v0
  :L1
  .line 131
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->codewords:Ljava/lang/CharSequence;
    invoke-interface { v0, p3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result p3
    rsub-int/lit8 p4, p4, 8
    const/4 v0, 1
    shl-int p4, v0, p4
    and-int/2addr p3, p4
    if-eqz p3, :L2
    goto :L3
  :L2
    const/4 v0, 0
  :L3
  .line 133
    invoke-direct { p0, p2, p1, v0 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->setBit(IIZ)V
    return-void
.end method

.method private noBit(II)Z
  .registers 5
  .line 67
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->bits:[B
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    mul-int/2addr p2, v1
    add-int/2addr p2, p1
    aget-byte p1, v0, p2
    if-gez p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method private setBit(IIZ)V
  .registers 6
  .line 63
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->bits:[B
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    mul-int/2addr p2, v1
    add-int/2addr p2, p1
    int-to-byte p1, p3
    aput-byte p1, v0, p2
    return-void
.end method

.method private utah(III)V
  .registers 8
    add-int/lit8 v0, p1, -2
    add-int/lit8 v1, p2, -2
    const/4 v2, 1
  .line 144
    invoke-direct { p0, v0, v1, p3, v2 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
    add-int/lit8 v2, p2, -1
    const/4 v3, 2
  .line 145
    invoke-direct { p0, v0, v2, p3, v3 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
    add-int/lit8 v0, p1, -1
    const/4 v3, 3
  .line 146
    invoke-direct { p0, v0, v1, p3, v3 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
    const/4 v3, 4
  .line 147
    invoke-direct { p0, v0, v2, p3, v3 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
    const/4 v3, 5
  .line 148
    invoke-direct { p0, v0, p2, p3, v3 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
    const/4 v0, 6
  .line 149
    invoke-direct { p0, p1, v1, p3, v0 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
    const/4 v0, 7
  .line 150
    invoke-direct { p0, p1, v2, p3, v0 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
    const/16 v0, 8
  .line 151
    invoke-direct { p0, p1, p2, p3, v0 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->module(IIII)V
    return-void
.end method

.method public final getBit(II)Z
  .registers 5
  .line 59
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->bits:[B
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    mul-int/2addr p2, v1
    add-int/2addr p2, p1
    aget-byte p1, v0, p2
    const/4 p2, 1
    if-ne p1, p2, :L0
    goto :L1
  :L0
    const/4 p2, 0
  :L1
    return p2
.end method

.method final getBits()[B
  .registers 2
  .line 55
    iget-object v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->bits:[B
    return-object v0
.end method

.method final getNumcols()I
  .registers 2
  .line 51
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    return v0
.end method

.method final getNumrows()I
  .registers 2
  .line 47
    iget v0, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    return v0
.end method

.method public final place()V
  .registers 9
    const/4 v0, 0
    const/4 v1, 4
    move v2, v0
    move v3, v1
  :L0
  .line 77
    iget v4, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    if-ne v3, v4, :L1
    if-nez v0, :L1
    add-int/lit8 v4, v2, 1
  .line 78
    invoke-direct { p0, v2 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->corner1(I)V
    move v2, v4
  :L1
  .line 80
    iget v4, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    const/4 v5, 2
    sub-int/2addr v4, v5
    if-ne v3, v4, :L2
    if-nez v0, :L2
    iget v4, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    rem-int/2addr v4, v1
    if-eqz v4, :L2
    add-int/lit8 v4, v2, 1
  .line 81
    invoke-direct { p0, v2 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->corner2(I)V
    move v2, v4
  :L2
  .line 83
    iget v4, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    sub-int/2addr v4, v5
    if-ne v3, v4, :L3
    if-nez v0, :L3
    iget v4, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    rem-int/lit8 v4, v4, 8
    if-ne v4, v1, :L3
    add-int/lit8 v4, v2, 1
  .line 84
    invoke-direct { p0, v2 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->corner3(I)V
    move v2, v4
  :L3
  .line 86
    iget v4, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    add-int/2addr v4, v1
    if-ne v3, v4, :L4
    if-ne v0, v5, :L4
    iget v4, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    rem-int/lit8 v4, v4, 8
    if-nez v4, :L4
    add-int/lit8 v4, v2, 1
  .line 87
    invoke-direct { p0, v2 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->corner4(I)V
    move v2, v4
  :L4
  .line 91
    iget v4, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    if-ge v3, v4, :L5
    if-ltz v0, :L5
    invoke-direct { p0, v0, v3 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->noBit(II)Z
    move-result v4
    if-eqz v4, :L5
    add-int/lit8 v4, v2, 1
  .line 92
    invoke-direct { p0, v3, v0, v2 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->utah(III)V
    move v2, v4
  :L5
    add-int/lit8 v4, v3, -2
    add-int/lit8 v6, v0, 2
    if-ltz v4, :L7
  .line 96
    iget v7, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    if-lt v6, v7, :L6
    goto :L7
  :L6
    move v3, v4
    move v0, v6
    goto :L4
  :L7
    add-int/lit8 v3, v3, -1
    add-int/lit8 v0, v0, 5
  :L8
    if-ltz v3, :L9
  .line 102
    iget v4, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    if-ge v0, v4, :L9
    invoke-direct { p0, v0, v3 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->noBit(II)Z
    move-result v4
    if-eqz v4, :L9
    add-int/lit8 v4, v2, 1
  .line 103
    invoke-direct { p0, v3, v0, v2 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->utah(III)V
    move v2, v4
  :L9
    add-int/lit8 v4, v3, 2
    add-int/lit8 v6, v0, -2
  .line 107
    iget v7, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    if-ge v4, v7, :L11
    if-gez v6, :L10
    goto :L11
  :L10
    move v3, v4
    move v0, v6
    goto :L8
  :L11
    add-int/lit8 v3, v3, 5
    add-int/lit8 v0, v0, -1
    if-lt v3, v7, :L0
  .line 112
    iget v4, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    if-lt v0, v4, :L0
    const/4 v0, 1
    sub-int/2addr v4, v0
    sub-int/2addr v7, v0
  .line 115
    invoke-direct { p0, v4, v7 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->noBit(II)Z
    move-result v1
    if-eqz v1, :L12
  .line 116
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v1, v0
    iget v2, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    sub-int/2addr v2, v0
    invoke-direct { p0, v1, v2, v0 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->setBit(IIZ)V
  .line 117
    iget v1, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numcols:I
    sub-int/2addr v1, v5
    iget v2, p0, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->numrows:I
    sub-int/2addr v2, v5
    invoke-direct { p0, v1, v2, v0 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->setBit(IIZ)V
  :L12
    return-void
.end method
