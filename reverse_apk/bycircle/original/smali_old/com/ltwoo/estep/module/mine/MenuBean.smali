.class public Lcom/ltwoo/estep/module/mine/MenuBean;
.super Ljava/lang/Object;
.source "MenuBean.java"

.field private rightIcon:I

.field private showLine:Z

.field private title:Ljava/lang/String;

.field private titleIcon:I

.field private type:I

.field private value:Ljava/lang/String;

.method public constructor <init>(IILjava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "type",
      "titleIcon",
      "title"
    }
  .end annotation
  .registers 5
  .line 39
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 7
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->value:Ljava/lang/String;
    const/4 v0, 1
  .line 9
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->showLine:Z
  .line 40
    iput p1, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->type:I
  .line 41
    iput p2, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->titleIcon:I
  .line 42
    iput-object p3, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->title:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "type",
      "titleIcon",
      "title",
      "value"
    }
  .end annotation
  .registers 6
  .line 33
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 1
  .line 9
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->showLine:Z
  .line 34
    iput p1, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->type:I
  .line 35
    iput p2, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->titleIcon:I
  .line 36
    iput-object p3, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->title:Ljava/lang/String;
  .line 37
    iput-object p4, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->value:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "type",
      "titleIcon",
      "title",
      "value",
      "rightIcon"
    }
  .end annotation
  .registers 7
  .line 26
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 1
  .line 9
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->showLine:Z
  .line 27
    iput p1, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->type:I
  .line 28
    iput p2, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->titleIcon:I
  .line 29
    iput-object p3, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->title:Ljava/lang/String;
  .line 30
    iput-object p4, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->value:Ljava/lang/String;
  .line 31
    iput p5, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->rightIcon:I
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;IZ)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "type",
      "titleIcon",
      "title",
      "value",
      "rightIcon",
      "showLine"
    }
  .end annotation
  .registers 7
  .line 18
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 19
    iput p1, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->type:I
  .line 20
    iput p2, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->titleIcon:I
  .line 21
    iput-object p3, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->title:Ljava/lang/String;
  .line 22
    iput-object p4, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->value:Ljava/lang/String;
  .line 23
    iput p5, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->rightIcon:I
  .line 24
    iput-boolean p6, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->showLine:Z
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "type",
      "titleIcon",
      "title",
      "showLine"
    }
  .end annotation
  .registers 6
  .line 44
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 7
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->value:Ljava/lang/String;
  .line 45
    iput p1, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->type:I
  .line 46
    iput p2, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->titleIcon:I
  .line 47
    iput-object p3, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->title:Ljava/lang/String;
  .line 48
    iput-boolean p4, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->showLine:Z
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "title",
      "type"
    }
  .end annotation
  .registers 4
  .line 13
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 7
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->value:Ljava/lang/String;
    const/4 v0, 1
  .line 9
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->showLine:Z
  .line 14
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->title:Ljava/lang/String;
  .line 15
    iput p2, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->type:I
    return-void
.end method

.method public getRightIcon()I
  .registers 2
  .line 66
    iget v0, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->rightIcon:I
    return v0
.end method

.method public getTitle()Ljava/lang/String;
  .registers 2
  .line 84
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->title:Ljava/lang/String;
    return-object v0
.end method

.method public getTitleIcon()I
  .registers 2
  .line 58
    iget v0, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->titleIcon:I
    return v0
.end method

.method public getType()I
  .registers 2
  .line 92
    iget v0, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->type:I
    return v0
.end method

.method public getValue()Ljava/lang/String;
  .registers 2
  .line 74
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->value:Ljava/lang/String;
    return-object v0
.end method

.method public isShowLine()Z
  .registers 2
  .line 51
    iget-boolean v0, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->showLine:Z
    return v0
.end method

.method public setRightIcon(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rightIcon"
    }
  .end annotation
  .registers 2
  .line 70
    iput p1, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->rightIcon:I
    return-void
.end method

.method public setShowLine(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "showLine"
    }
  .end annotation
  .registers 2
  .line 55
    iput-boolean p1, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->showLine:Z
    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "title"
    }
  .end annotation
  .registers 2
  .line 88
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->title:Ljava/lang/String;
    return-void
.end method

.method public setTitleIcon(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "titleIcon"
    }
  .end annotation
  .registers 2
  .line 62
    iput p1, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->titleIcon:I
    return-void
.end method

.method public setType(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "type"
    }
  .end annotation
  .registers 2
  .line 96
    iput p1, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->type:I
    return-void
.end method

.method public setValue(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .registers 2
  .line 78
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/MenuBean;->value:Ljava/lang/String;
    return-void
.end method
