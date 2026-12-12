.class public Lcom/kongzue/dialogx/util/InputInfo;
.super Ljava/lang/Object;
.source "InputInfo.java"

.field private MAX_LENGTH:I

.field private inputType:I

.field private multipleLines:Z

.field private selectAllText:Z

.field private textInfo:Lcom/kongzue/dialogx/util/TextInfo;

.method public constructor <init>()V
  .registers 2
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, -1
  .line 12
    iput v0, p0, Lcom/kongzue/dialogx/util/InputInfo;->MAX_LENGTH:I
    return-void
.end method

.method public getInputType()I
  .registers 2
  .line 28
    iget v0, p0, Lcom/kongzue/dialogx/util/InputInfo;->inputType:I
    return v0
.end method

.method public getMAX_LENGTH()I
  .registers 2
  .line 19
    iget v0, p0, Lcom/kongzue/dialogx/util/InputInfo;->MAX_LENGTH:I
    return v0
.end method

.method public getTextInfo()Lcom/kongzue/dialogx/util/TextInfo;
  .registers 2
  .line 37
    iget-object v0, p0, Lcom/kongzue/dialogx/util/InputInfo;->textInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object v0
.end method

.method public isMultipleLines()Z
  .registers 2
  .line 46
    iget-boolean v0, p0, Lcom/kongzue/dialogx/util/InputInfo;->multipleLines:Z
    return v0
.end method

.method public isSelectAllText()Z
  .registers 2
  .line 55
    iget-boolean v0, p0, Lcom/kongzue/dialogx/util/InputInfo;->selectAllText:Z
    return v0
.end method

.method public setInputType(I)Lcom/kongzue/dialogx/util/InputInfo;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "inputType"
    }
  .end annotation
  .registers 2
  .line 32
    iput p1, p0, Lcom/kongzue/dialogx/util/InputInfo;->inputType:I
    return-object p0
.end method

.method public setMAX_LENGTH(I)Lcom/kongzue/dialogx/util/InputInfo;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "MAX_LENGTH"
    }
  .end annotation
  .registers 2
  .line 23
    iput p1, p0, Lcom/kongzue/dialogx/util/InputInfo;->MAX_LENGTH:I
    return-object p0
.end method

.method public setMultipleLines(Z)Lcom/kongzue/dialogx/util/InputInfo;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "multipleLines"
    }
  .end annotation
  .registers 2
  .line 50
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/InputInfo;->multipleLines:Z
    return-object p0
.end method

.method public setSelectAllText(Z)Lcom/kongzue/dialogx/util/InputInfo;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "selectAllText"
    }
  .end annotation
  .registers 2
  .line 59
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/InputInfo;->selectAllText:Z
    return-object p0
.end method

.method public setTextInfo(Lcom/kongzue/dialogx/util/TextInfo;)Lcom/kongzue/dialogx/util/InputInfo;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "textInfo"
    }
  .end annotation
  .registers 2
  .line 41
    iput-object p1, p0, Lcom/kongzue/dialogx/util/InputInfo;->textInfo:Lcom/kongzue/dialogx/util/TextInfo;
    return-object p0
.end method
