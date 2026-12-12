.class Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;
.super Ljava/lang/Object;
.source "ColorResourcesTableCreator.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/color/ColorResourcesTableCreator;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "StringPoolChunk"
.end annotation

.field private final static FLAG_UTF8:I = 256

.field private final static HEADER_SIZE:S = 28S

.field private final static STYLED_SPAN_LIST_END:I = -1

.field private final chunkSize:I

.field private final header:Lcom/google/android/material/color/ColorResourcesTableCreator$ResChunkHeader;

.field private final stringCount:I

.field private final stringIndex:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private final strings:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "[B>;"
    }
  .end annotation
.end field

.field private final stringsPaddingSize:I

.field private final stringsStart:I

.field private final styledSpanCount:I

.field private final styledSpanIndex:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private final styledSpans:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/util/List<",
      "Lcom/google/android/material/color/ColorResourcesTableCreator$StringStyledSpan;",
      ">;>;"
    }
  .end annotation
.end field

.field private final styledSpansStart:I

.field private final utf8Encode:Z

.method varargs constructor <init>(Z[Ljava/lang/String;)V
  .registers 11
  .line 220
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 207
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->stringIndex:Ljava/util/List;
  .line 208
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->styledSpanIndex:Ljava/util/List;
  .line 209
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->strings:Ljava/util/List;
  .line 210
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->styledSpans:Ljava/util/List;
  .line 221
    iput-boolean p1, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->utf8Encode:Z
  .line 223
    array-length p1, p2
    const/4 v0, 0
    move v1, v0
    move v2, v1
  :L0
    if-ge v1, p1, :L1
    aget-object v3, p2, v1
  .line 224
    invoke-direct { p0, v3 }, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->processString(Ljava/lang/String;)Landroid/util/Pair;
    move-result-object v3
  .line 225
    iget-object v4, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->stringIndex:Ljava/util/List;
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-interface { v4, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 226
    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;
    check-cast v4, [B
    array-length v4, v4
    add-int/2addr v2, v4
  .line 227
    iget-object v4, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->strings:Ljava/util/List;
    iget-object v5, v3, Landroid/util/Pair;->first:Ljava/lang/Object;
    check-cast v5, [B
    invoke-interface { v4, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 228
    iget-object v4, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->styledSpans:Ljava/util/List;
    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;
    check-cast v3, Ljava/util/List;
    invoke-interface { v4, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 231
    iget-object p1, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->styledSpans:Ljava/util/List;
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
    move v1, v0
  :L2
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L5
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/List;
  .line 232
    invoke-interface { v3 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L3
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v5
    if-eqz v5, :L4
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lcom/google/android/material/color/ColorResourcesTableCreator$StringStyledSpan;
  .line 233
    iget-object v6, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->stringIndex:Ljava/util/List;
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v7
    invoke-interface { v6, v7 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 234
    invoke-static { v5 }, Lcom/google/android/material/color/ColorResourcesTableCreator$StringStyledSpan;->access$700(Lcom/google/android/material/color/ColorResourcesTableCreator$StringStyledSpan;)[B
    move-result-object v6
    array-length v6, v6
    add-int/2addr v2, v6
  .line 235
    iget-object v6, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->strings:Ljava/util/List;
    invoke-static { v5 }, Lcom/google/android/material/color/ColorResourcesTableCreator$StringStyledSpan;->access$700(Lcom/google/android/material/color/ColorResourcesTableCreator$StringStyledSpan;)[B
    move-result-object v5
    invoke-interface { v6, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L3
  :L4
  .line 237
    iget-object v4, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->styledSpanIndex:Ljava/util/List;
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-interface { v4, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 239
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v3
    mul-int/lit8 v3, v3, 12
    add-int/lit8 v3, v3, 4
    add-int/2addr v1, v3
    goto :L2
  :L5
  .line 243
    rem-int/lit8 p1, v2, 4
    if-nez p1, :L6
    move p1, v0
    goto :L7
  :L6
    rsub-int/lit8 p1, p1, 4
  :L7
  .line 244
    iput p1, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->stringsPaddingSize:I
  .line 245
    iget-object v3, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->strings:Ljava/util/List;
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v3
    iput v3, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->stringCount:I
  .line 246
    iget-object v4, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->strings:Ljava/util/List;
    invoke-interface { v4 }, Ljava/util/List;->size()I
    move-result v4
    array-length v5, p2
    sub-int/2addr v4, v5
    iput v4, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->styledSpanCount:I
  .line 248
    iget-object v4, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->strings:Ljava/util/List;
    invoke-interface { v4 }, Ljava/util/List;->size()I
    move-result v4
    array-length p2, p2
    sub-int/2addr v4, p2
    const/4 p2, 1
    if-lez v4, :L8
    move v4, p2
    goto :L9
  :L8
    move v4, v0
  :L9
    if-nez v4, :L10
  .line 251
    iget-object v5, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->styledSpanIndex:Ljava/util/List;
    invoke-interface { v5 }, Ljava/util/List;->clear()V
  .line 252
    iget-object v5, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->styledSpans:Ljava/util/List;
    invoke-interface { v5 }, Ljava/util/List;->clear()V
  :L10
    mul-int/lit8 v3, v3, 4
    const/16 v5, 28
    add-int/2addr v3, v5
  .line 256
    iget-object v6, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->styledSpanIndex:Ljava/util/List;
  .line 259
    invoke-interface { v6 }, Ljava/util/List;->size()I
    move-result v6
    mul-int/lit8 v6, v6, 4
    add-int/2addr v3, v6
    iput v3, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->stringsStart:I
    add-int/2addr v2, p1
    if-eqz v4, :L11
    add-int p1, v3, v2
    goto :L12
  :L11
    move p1, v0
  :L12
  .line 261
    iput p1, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->styledSpansStart:I
    add-int/2addr v3, v2
    if-eqz v4, :L13
    move v0, v1
  :L13
    add-int/2addr v3, v0
  .line 262
    iput v3, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->chunkSize:I
  .line 263
    new-instance p1, Lcom/google/android/material/color/ColorResourcesTableCreator$ResChunkHeader;
    invoke-direct { p1, p2, v5, v3 }, Lcom/google/android/material/color/ColorResourcesTableCreator$ResChunkHeader;-><init>(SSI)V
    iput-object p1, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->header:Lcom/google/android/material/color/ColorResourcesTableCreator$ResChunkHeader;
    return-void
.end method

.method varargs constructor <init>([Ljava/lang/String;)V
  .registers 3
    const/4 v0, 0
  .line 217
    invoke-direct { p0, v0, p1 }, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;-><init>(Z[Ljava/lang/String;)V
    return-void
.end method

.method private processString(Ljava/lang/String;)Landroid/util/Pair;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")",
      "Landroid/util/Pair<",
      "[B",
      "Ljava/util/List<",
      "Lcom/google/android/material/color/ColorResourcesTableCreator$StringStyledSpan;",
      ">;>;"
    }
  .end annotation
  .registers 4
  .line 299
    new-instance v0, Landroid/util/Pair;
  .line 300
    iget-boolean v1, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->utf8Encode:Z
    if-eqz v1, :L0
    invoke-static { p1 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$800(Ljava/lang/String;)[B
    move-result-object p1
    goto :L1
  :L0
    invoke-static { p1 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$900(Ljava/lang/String;)[B
    move-result-object p1
  :L1
  .line 301
    invoke-static { }, Ljava/util/Collections;->emptyList()Ljava/util/List;
    move-result-object v1
    invoke-direct { v0, p1, v1 }, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    return-object v0
.end method

.method getChunkSize()I
  .registers 2
  .line 294
    iget v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->chunkSize:I
    return v0
.end method

.method writeTo(Ljava/io/ByteArrayOutputStream;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 267
    iget-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->header:Lcom/google/android/material/color/ColorResourcesTableCreator$ResChunkHeader;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/color/ColorResourcesTableCreator$ResChunkHeader;->writeTo(Ljava/io/ByteArrayOutputStream;)V
  .line 268
    iget v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->stringCount:I
    invoke-static { v0 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$500(I)[B
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  .line 269
    iget v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->styledSpanCount:I
    invoke-static { v0 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$500(I)[B
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  .line 270
    iget-boolean v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->utf8Encode:Z
    if-eqz v0, :L0
    const/16 v0, 256
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    invoke-static { v0 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$500(I)[B
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  .line 271
    iget v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->stringsStart:I
    invoke-static { v0 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$500(I)[B
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  .line 272
    iget v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->styledSpansStart:I
    invoke-static { v0 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$500(I)[B
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  .line 273
    iget-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->stringIndex:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Integer;
  .line 274
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    invoke-static { v1 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$500(I)[B
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/io/ByteArrayOutputStream;->write([B)V
    goto :L2
  :L3
  .line 276
    iget-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->styledSpanIndex:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L5
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Integer;
  .line 277
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    invoke-static { v1 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$500(I)[B
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/io/ByteArrayOutputStream;->write([B)V
    goto :L4
  :L5
  .line 279
    iget-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->strings:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L6
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L7
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, [B
  .line 280
    invoke-virtual { p1, v1 }, Ljava/io/ByteArrayOutputStream;->write([B)V
    goto :L6
  :L7
  .line 282
    iget v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->stringsPaddingSize:I
    if-lez v0, :L8
  .line 283
    new-array v0, v0, [B
    invoke-virtual { p1, v0 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  :L8
  .line 285
    iget-object v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;->styledSpans:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L9
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L12
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/List;
  .line 286
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L10
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L11
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/color/ColorResourcesTableCreator$StringStyledSpan;
  .line 287
    invoke-virtual { v2, p1 }, Lcom/google/android/material/color/ColorResourcesTableCreator$StringStyledSpan;->writeTo(Ljava/io/ByteArrayOutputStream;)V
    goto :L10
  :L11
    const/4 v1, -1
  .line 289
    invoke-static { v1 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$500(I)[B
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/io/ByteArrayOutputStream;->write([B)V
    goto :L9
  :L12
    return-void
.end method
