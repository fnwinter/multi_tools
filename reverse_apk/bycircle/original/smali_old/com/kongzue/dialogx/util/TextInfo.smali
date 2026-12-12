.class public Lcom/kongzue/dialogx/util/TextInfo;
.super Ljava/lang/Object;
.source "TextInfo.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/kongzue/dialogx/util/TextInfo$FONT_SIZE_UNIT;
  }
.end annotation

.field private bold:Z

.field private fontColor:I

.field private fontSize:I

.field private fontSizeUnit:Lcom/kongzue/dialogx/util/TextInfo$FONT_SIZE_UNIT;

.field private gravity:I

.field private maxLines:I

.field private showEllipsis:Z

.method public constructor <init>()V
  .registers 3
  .line 12
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, -1
  .line 14
    iput v0, p0, Lcom/kongzue/dialogx/util/TextInfo;->fontSize:I
  .line 15
    sget-object v1, Lcom/kongzue/dialogx/util/TextInfo$FONT_SIZE_UNIT;->DP:Lcom/kongzue/dialogx/util/TextInfo$FONT_SIZE_UNIT;
    iput-object v1, p0, Lcom/kongzue/dialogx/util/TextInfo;->fontSizeUnit:Lcom/kongzue/dialogx/util/TextInfo$FONT_SIZE_UNIT;
  .line 16
    iput v0, p0, Lcom/kongzue/dialogx/util/TextInfo;->gravity:I
    const/4 v1, 1
  .line 17
    iput v1, p0, Lcom/kongzue/dialogx/util/TextInfo;->fontColor:I
    const/4 v1, 0
  .line 18
    iput-boolean v1, p0, Lcom/kongzue/dialogx/util/TextInfo;->bold:Z
  .line 19
    iput v0, p0, Lcom/kongzue/dialogx/util/TextInfo;->maxLines:I
  .line 20
    iput-boolean v1, p0, Lcom/kongzue/dialogx/util/TextInfo;->showEllipsis:Z
    return-void
.end method

.method public getFontColor()I
  .registers 2
  .line 61
    iget v0, p0, Lcom/kongzue/dialogx/util/TextInfo;->fontColor:I
    return v0
.end method

.method public getFontSize()I
  .registers 2
  .line 29
    iget v0, p0, Lcom/kongzue/dialogx/util/TextInfo;->fontSize:I
    return v0
.end method

.method public getFontSizeComplexUnit()I
  .registers 4
  .line 33
    iget-object v0, p0, Lcom/kongzue/dialogx/util/TextInfo;->fontSizeUnit:Lcom/kongzue/dialogx/util/TextInfo$FONT_SIZE_UNIT;
    const/4 v1, 1
    if-nez v0, :L0
    return v1
  :L0
  .line 36
    sget-object v0, Lcom/kongzue/dialogx/util/TextInfo$1;->$SwitchMap$com$kongzue$dialogx$util$TextInfo$FONT_SIZE_UNIT:[I
    iget-object v2, p0, Lcom/kongzue/dialogx/util/TextInfo;->fontSizeUnit:Lcom/kongzue/dialogx/util/TextInfo$FONT_SIZE_UNIT;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/util/TextInfo$FONT_SIZE_UNIT;->ordinal()I
    move-result v2
    aget v0, v0, v2
    if-eq v0, v1, :L2
    const/4 v2, 2
    if-eq v0, v2, :L1
    return v1
  :L1
    return v2
  :L2
    const/4 v0, 0
    return v0
.end method

.method public getFontSizeUnit()Lcom/kongzue/dialogx/util/TextInfo$FONT_SIZE_UNIT;
  .registers 2
  .line 97
    iget-object v0, p0, Lcom/kongzue/dialogx/util/TextInfo;->fontSizeUnit:Lcom/kongzue/dialogx/util/TextInfo$FONT_SIZE_UNIT;
    return-object v0
.end method

.method public getGravity()I
  .registers 2
  .line 52
    iget v0, p0, Lcom/kongzue/dialogx/util/TextInfo;->gravity:I
    return v0
.end method

.method public getMaxLines()I
  .registers 2
  .line 79
    iget v0, p0, Lcom/kongzue/dialogx/util/TextInfo;->maxLines:I
    return v0
.end method

.method public isBold()Z
  .registers 2
  .line 70
    iget-boolean v0, p0, Lcom/kongzue/dialogx/util/TextInfo;->bold:Z
    return v0
.end method

.method public isShowEllipsis()Z
  .registers 2
  .line 88
    iget-boolean v0, p0, Lcom/kongzue/dialogx/util/TextInfo;->showEllipsis:Z
    return v0
.end method

.method public setBold(Z)Lcom/kongzue/dialogx/util/TextInfo;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bold"
    }
  .end annotation
  .registers 2
  .line 74
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/TextInfo;->bold:Z
    return-object p0
.end method

.method public setFontColor(I)Lcom/kongzue/dialogx/util/TextInfo;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "fontColor"
    }
  .end annotation
  .registers 2
  .line 65
    iput p1, p0, Lcom/kongzue/dialogx/util/TextInfo;->fontColor:I
    return-object p0
.end method

.method public setFontSize(I)Lcom/kongzue/dialogx/util/TextInfo;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "fontSize"
    }
  .end annotation
  .registers 2
  .line 47
    iput p1, p0, Lcom/kongzue/dialogx/util/TextInfo;->fontSize:I
    return-object p0
.end method

.method public setFontSizeUnit(Lcom/kongzue/dialogx/util/TextInfo$FONT_SIZE_UNIT;)Lcom/kongzue/dialogx/util/TextInfo;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "fontSizeUnit"
    }
  .end annotation
  .registers 2
  .line 101
    iput-object p1, p0, Lcom/kongzue/dialogx/util/TextInfo;->fontSizeUnit:Lcom/kongzue/dialogx/util/TextInfo$FONT_SIZE_UNIT;
    return-object p0
.end method

.method public setGravity(I)Lcom/kongzue/dialogx/util/TextInfo;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "gravity"
    }
  .end annotation
  .registers 2
  .line 56
    iput p1, p0, Lcom/kongzue/dialogx/util/TextInfo;->gravity:I
    return-object p0
.end method

.method public setMaxLines(I)Lcom/kongzue/dialogx/util/TextInfo;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maxLines"
    }
  .end annotation
  .registers 2
  .line 83
    iput p1, p0, Lcom/kongzue/dialogx/util/TextInfo;->maxLines:I
    return-object p0
.end method

.method public setShowEllipsis(Z)Lcom/kongzue/dialogx/util/TextInfo;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "showEllipsis"
    }
  .end annotation
  .registers 2
  .line 92
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/TextInfo;->showEllipsis:Z
    return-object p0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 107
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "TextInfo{fontSize="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/kongzue/dialogx/util/TextInfo;->fontSize:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", gravity="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/kongzue/dialogx/util/TextInfo;->gravity:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", fontColor="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/kongzue/dialogx/util/TextInfo;->fontColor:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", bold="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-boolean v1, p0, Lcom/kongzue/dialogx/util/TextInfo;->bold:Z
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", maxLines="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/kongzue/dialogx/util/TextInfo;->maxLines:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", showEllipsis="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-boolean v1, p0, Lcom/kongzue/dialogx/util/TextInfo;->showEllipsis:Z
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 125
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
