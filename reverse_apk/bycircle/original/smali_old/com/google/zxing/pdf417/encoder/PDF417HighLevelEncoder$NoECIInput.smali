.class final Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder$NoECIInput;
.super Ljava/lang/Object;
.implements Lcom/google/zxing/common/ECIInput;
.source "PDF417HighLevelEncoder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "NoECIInput"
.end annotation

.field input:Ljava/lang/String;

.method private constructor <init>(Ljava/lang/String;)V
  .registers 2
  .line 680
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 681
    iput-object p1, p0, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder$NoECIInput;->input:Ljava/lang/String;
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder$1;)V
  .registers 3
  .line 676
    invoke-direct { p0, p1 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder$NoECIInput;-><init>(Ljava/lang/String;)V
    return-void
.end method

.method public charAt(I)C
  .registers 3
  .line 689
    iget-object v0, p0, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder$NoECIInput;->input:Ljava/lang/String;
    invoke-virtual { v0, p1 }, Ljava/lang/String;->charAt(I)C
    move-result p1
    return p1
.end method

.method public getECIValue(I)I
  .registers 2
    const/4 p1, -1
    return p1
.end method

.method public haveNCharacters(II)Z
  .registers 3
    add-int/2addr p1, p2
  .line 701
    iget-object p2, p0, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder$NoECIInput;->input:Ljava/lang/String;
    invoke-virtual { p2 }, Ljava/lang/String;->length()I
    move-result p2
    if-gt p1, p2, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public isECI(I)Z
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public length()I
  .registers 2
  .line 685
    iget-object v0, p0, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder$NoECIInput;->input:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    return v0
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
  .registers 4
  .line 705
    iget-object v0, p0, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder$NoECIInput;->input:Ljava/lang/String;
    invoke-virtual { v0, p1, p2 }, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;
    move-result-object p1
    return-object p1
.end method

.method public toString()Ljava/lang/String;
  .registers 2
  .line 709
    iget-object v0, p0, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder$NoECIInput;->input:Ljava/lang/String;
    return-object v0
.end method
