.class Lcom/hbb20/InternalTalkBackTextProvider;
.super Ljava/lang/Object;
.implements Lcom/hbb20/CCPTalkBackTextProvider;
.source "CCPTalkBackTextProvider.java"

.method constructor <init>()V
  .registers 1
  .line 7
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getTalkBackTextForCountry(Lcom/hbb20/CCPCountry;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "country"
    }
  .end annotation
  .registers 4
    if-nez p1, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 14
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v1, p1, Lcom/hbb20/CCPCountry;->name:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " phone code is +"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object p1, p1, Lcom/hbb20/CCPCountry;->phoneCode:Ljava/lang/String;
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method
