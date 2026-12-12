.class public final Lcom/google/zxing/common/ECIEncoderSet;
.super Ljava/lang/Object;
.source "ECIEncoderSet.java"

.field final static synthetic $assertionsDisabled:Z

.field private final static ENCODERS:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/nio/charset/CharsetEncoder;",
      ">;"
    }
  .end annotation
.end field

.field private final encoders:[Ljava/nio/charset/CharsetEncoder;

.field private final priorityEncoderIndex:I

.method static constructor <clinit>()V
  .catch Ljava/nio/charset/UnsupportedCharsetException; { :L1 .. :L2 } :L2
  .registers 5
  .line 43
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    sput-object v0, Lcom/google/zxing/common/ECIEncoderSet;->ENCODERS:Ljava/util/List;
    const/16 v0, 20
  .line 45
    new-array v1, v0, [Ljava/lang/String;
    const-string v2, "IBM437"
    const/4 v3, 0
    aput-object v2, v1, v3
    const-string v2, "ISO-8859-2"
    const/4 v4, 1
    aput-object v2, v1, v4
    const/4 v2, 2
    const-string v4, "ISO-8859-3"
    aput-object v4, v1, v2
    const/4 v2, 3
    const-string v4, "ISO-8859-4"
    aput-object v4, v1, v2
    const/4 v2, 4
    const-string v4, "ISO-8859-5"
    aput-object v4, v1, v2
    const/4 v2, 5
    const-string v4, "ISO-8859-6"
    aput-object v4, v1, v2
    const/4 v2, 6
    const-string v4, "ISO-8859-7"
    aput-object v4, v1, v2
    const/4 v2, 7
    const-string v4, "ISO-8859-8"
    aput-object v4, v1, v2
    const/16 v2, 8
    const-string v4, "ISO-8859-9"
    aput-object v4, v1, v2
    const/16 v2, 9
    const-string v4, "ISO-8859-10"
    aput-object v4, v1, v2
    const/16 v2, 10
    const-string v4, "ISO-8859-11"
    aput-object v4, v1, v2
    const/16 v2, 11
    const-string v4, "ISO-8859-13"
    aput-object v4, v1, v2
    const/16 v2, 12
    const-string v4, "ISO-8859-14"
    aput-object v4, v1, v2
    const/16 v2, 13
    const-string v4, "ISO-8859-15"
    aput-object v4, v1, v2
    const/16 v2, 14
    const-string v4, "ISO-8859-16"
    aput-object v4, v1, v2
    const/16 v2, 15
    const-string/jumbo v4, "windows-1250"
    aput-object v4, v1, v2
    const/16 v2, 16
    const-string/jumbo v4, "windows-1251"
    aput-object v4, v1, v2
    const/16 v2, 17
    const-string/jumbo v4, "windows-1252"
    aput-object v4, v1, v2
    const/16 v2, 18
    const-string/jumbo v4, "windows-1256"
    aput-object v4, v1, v2
    const/16 v2, 19
    const-string v4, "Shift_JIS"
    aput-object v4, v1, v2
  :L0
    if-ge v3, v0, :L3
  .line 65
    aget-object v2, v1, v3
  .line 66
    invoke-static { v2 }, Lcom/google/zxing/common/CharacterSetECI;->getCharacterSetECIByName(Ljava/lang/String;)Lcom/google/zxing/common/CharacterSetECI;
    move-result-object v4
    if-eqz v4, :L2
  :L1
  .line 68
    sget-object v4, Lcom/google/zxing/common/ECIEncoderSet;->ENCODERS:Ljava/util/List;
    invoke-static { v2 }, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;
    move-result-object v2
    invoke-interface { v4, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
    add-int/lit8 v3, v3, 1
    goto :L0
  :L3
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/nio/charset/Charset;I)V
  .registers 13
  .line 87
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 88
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 91
    sget-object v1, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;
    invoke-virtual { v1 }, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 v1, 0
    const/4 v2, 1
    if-eqz p2, :L0
  .line 92
    invoke-virtual { p2 }, Ljava/nio/charset/Charset;->name()Ljava/lang/String;
    move-result-object v3
    const-string v4, "UTF"
    invoke-virtual { v3, v4 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L0
    move v3, v2
    goto :L1
  :L0
    move v3, v1
  :L1
    move v4, v1
  :L2
  .line 95
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v5
    if-ge v4, v5, :L10
  .line 97
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v5
  :L3
    invoke-interface { v5 }, Ljava/util/Iterator;->hasNext()Z
    move-result v6
    if-eqz v6, :L5
    invoke-interface { v5 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/nio/charset/CharsetEncoder;
  .line 98
    invoke-virtual { p1, v4 }, Ljava/lang/String;->charAt(I)C
    move-result v7
    if-eq v7, p3, :L4
  .line 99
    invoke-virtual { v6, v7 }, Ljava/nio/charset/CharsetEncoder;->canEncode(C)Z
    move-result v6
    if-eqz v6, :L3
  :L4
    move v5, v2
    goto :L6
  :L5
    move v5, v1
  :L6
    if-nez v5, :L8
  .line 107
    sget-object v6, Lcom/google/zxing/common/ECIEncoderSet;->ENCODERS:Ljava/util/List;
    invoke-interface { v6 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v6
  :L7
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v7
    if-eqz v7, :L8
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/nio/charset/CharsetEncoder;
  .line 108
    invoke-virtual { p1, v4 }, Ljava/lang/String;->charAt(I)C
    move-result v8
    invoke-virtual { v7, v8 }, Ljava/nio/charset/CharsetEncoder;->canEncode(C)Z
    move-result v8
    if-eqz v8, :L7
  .line 111
    invoke-interface { v0, v7 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    move v5, v2
  :L8
    if-nez v5, :L9
    move v3, v2
  :L9
    add-int/lit8 v4, v4, 1
    goto :L2
  :L10
  .line 125
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result p1
    if-ne p1, v2, :L11
    if-nez v3, :L11
  .line 127
    new-array p1, v2, [Ljava/nio/charset/CharsetEncoder;
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p3
    check-cast p3, Ljava/nio/charset/CharsetEncoder;
    aput-object p3, p1, v1
    iput-object p1, p0, Lcom/google/zxing/common/ECIEncoderSet;->encoders:[Ljava/nio/charset/CharsetEncoder;
    goto :L14
  :L11
  .line 131
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result p1
    add-int/lit8 p1, p1, 2
    new-array p1, p1, [Ljava/nio/charset/CharsetEncoder;
    iput-object p1, p0, Lcom/google/zxing/common/ECIEncoderSet;->encoders:[Ljava/nio/charset/CharsetEncoder;
  .line 133
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
    move p3, v1
  :L12
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L13
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/nio/charset/CharsetEncoder;
  .line 134
    iget-object v3, p0, Lcom/google/zxing/common/ECIEncoderSet;->encoders:[Ljava/nio/charset/CharsetEncoder;
    add-int/lit8 v4, p3, 1
    aput-object v0, v3, p3
    move p3, v4
    goto :L12
  :L13
  .line 137
    iget-object p1, p0, Lcom/google/zxing/common/ECIEncoderSet;->encoders:[Ljava/nio/charset/CharsetEncoder;
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;
    invoke-virtual { v0 }, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;
    move-result-object v0
    aput-object v0, p1, p3
  .line 138
    iget-object p1, p0, Lcom/google/zxing/common/ECIEncoderSet;->encoders:[Ljava/nio/charset/CharsetEncoder;
    add-int/2addr p3, v2
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_16BE:Ljava/nio/charset/Charset;
    invoke-virtual { v0 }, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;
    move-result-object v0
    aput-object v0, p1, p3
  :L14
    if-eqz p2, :L17
  :L15
  .line 144
    iget-object p1, p0, Lcom/google/zxing/common/ECIEncoderSet;->encoders:[Ljava/nio/charset/CharsetEncoder;
    array-length p3, p1
    if-ge v1, p3, :L17
  .line 145
    aget-object p1, p1, v1
    if-eqz p1, :L16
    invoke-virtual { p2 }, Ljava/nio/charset/Charset;->name()Ljava/lang/String;
    move-result-object p1
    iget-object p3, p0, Lcom/google/zxing/common/ECIEncoderSet;->encoders:[Ljava/nio/charset/CharsetEncoder;
    aget-object p3, p3, v1
    invoke-virtual { p3 }, Ljava/nio/charset/CharsetEncoder;->charset()Ljava/nio/charset/Charset;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/nio/charset/Charset;->name()Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p1, p3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L16
    goto :L18
  :L16
    add-int/lit8 v1, v1, 1
    goto :L15
  :L17
    const/4 v1, -1
  :L18
  .line 151
    iput v1, p0, Lcom/google/zxing/common/ECIEncoderSet;->priorityEncoderIndex:I
    return-void
.end method

.method public canEncode(CI)Z
  .registers 5
  .line 183
    iget-object v0, p0, Lcom/google/zxing/common/ECIEncoderSet;->encoders:[Ljava/nio/charset/CharsetEncoder;
    aget-object p2, v0, p2
  .line 184
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, ""
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p1 }, Ljava/nio/charset/CharsetEncoder;->canEncode(Ljava/lang/CharSequence;)Z
    move-result p1
    return p1
.end method

.method public encode(CI)[B
  .registers 5
  .line 189
    iget-object v0, p0, Lcom/google/zxing/common/ECIEncoderSet;->encoders:[Ljava/nio/charset/CharsetEncoder;
    aget-object p2, v0, p2
  .line 191
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, ""
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2 }, Ljava/nio/charset/CharsetEncoder;->charset()Ljava/nio/charset/Charset;
    move-result-object p2
    invoke-virtual { p1, p2 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p1
    return-object p1
.end method

.method public encode(Ljava/lang/String;I)[B
  .registers 4
  .line 196
    iget-object v0, p0, Lcom/google/zxing/common/ECIEncoderSet;->encoders:[Ljava/nio/charset/CharsetEncoder;
    aget-object p2, v0, p2
  .line 197
    invoke-virtual { p2 }, Ljava/nio/charset/CharsetEncoder;->charset()Ljava/nio/charset/Charset;
    move-result-object p2
    invoke-virtual { p1, p2 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p1
    return-object p1
.end method

.method public getCharset(I)Ljava/nio/charset/Charset;
  .registers 3
  .line 167
    iget-object v0, p0, Lcom/google/zxing/common/ECIEncoderSet;->encoders:[Ljava/nio/charset/CharsetEncoder;
    aget-object p1, v0, p1
    invoke-virtual { p1 }, Ljava/nio/charset/CharsetEncoder;->charset()Ljava/nio/charset/Charset;
    move-result-object p1
    return-object p1
.end method

.method public getCharsetName(I)Ljava/lang/String;
  .registers 3
  .line 162
    iget-object v0, p0, Lcom/google/zxing/common/ECIEncoderSet;->encoders:[Ljava/nio/charset/CharsetEncoder;
    aget-object p1, v0, p1
    invoke-virtual { p1 }, Ljava/nio/charset/CharsetEncoder;->charset()Ljava/nio/charset/Charset;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/nio/charset/Charset;->name()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public getECIValue(I)I
  .registers 3
  .line 171
    iget-object v0, p0, Lcom/google/zxing/common/ECIEncoderSet;->encoders:[Ljava/nio/charset/CharsetEncoder;
    aget-object p1, v0, p1
    invoke-virtual { p1 }, Ljava/nio/charset/CharsetEncoder;->charset()Ljava/nio/charset/Charset;
    move-result-object p1
    invoke-static { p1 }, Lcom/google/zxing/common/CharacterSetECI;->getCharacterSetECI(Ljava/nio/charset/Charset;)Lcom/google/zxing/common/CharacterSetECI;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/zxing/common/CharacterSetECI;->getValue()I
    move-result p1
    return p1
.end method

.method public getPriorityEncoderIndex()I
  .registers 2
  .line 178
    iget v0, p0, Lcom/google/zxing/common/ECIEncoderSet;->priorityEncoderIndex:I
    return v0
.end method

.method public length()I
  .registers 2
  .line 157
    iget-object v0, p0, Lcom/google/zxing/common/ECIEncoderSet;->encoders:[Ljava/nio/charset/CharsetEncoder;
    array-length v0, v0
    return v0
.end method
