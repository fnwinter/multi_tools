.class public Lcom/kongzue/dialogx/util/DialogListBuilder;
.super Ljava/lang/Object;
.source "DialogListBuilder.java"

.field dialogs:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Lcom/kongzue/dialogx/interfaces/BaseDialog;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 1
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static varargs create([Lcom/kongzue/dialogx/interfaces/BaseDialog;)Lcom/kongzue/dialogx/util/DialogListBuilder;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogs"
    }
  .end annotation
  .registers 5
  .line 19
    new-instance v0, Lcom/kongzue/dialogx/util/DialogListBuilder;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/util/DialogListBuilder;-><init>()V
  .line 20
    array-length v1, p0
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L1
    aget-object v3, p0, v2
  .line 21
    invoke-virtual { v0, v3 }, Lcom/kongzue/dialogx/util/DialogListBuilder;->add(Lcom/kongzue/dialogx/interfaces/BaseDialog;)Lcom/kongzue/dialogx/util/DialogListBuilder;
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
    return-object v0
.end method

.method public add(Lcom/kongzue/dialogx/interfaces/BaseDialog;)Lcom/kongzue/dialogx/util/DialogListBuilder;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialog"
    }
  .end annotation
  .registers 3
  .line 27
    iget-object v0, p0, Lcom/kongzue/dialogx/util/DialogListBuilder;->dialogs:Ljava/util/ArrayList;
    if-nez v0, :L0
  .line 28
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/DialogListBuilder;->dialogs:Ljava/util/ArrayList;
  :L0
  .line 30
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->isShow()Z
    move-result v0
    if-nez v0, :L2
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->isPreShow()Z
    move-result v0
    if-eqz v0, :L1
    goto :L2
  :L1
  .line 33
    invoke-virtual { p1, p0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->setDialogListBuilder(Lcom/kongzue/dialogx/util/DialogListBuilder;)V
  .line 34
    iget-object v0, p0, Lcom/kongzue/dialogx/util/DialogListBuilder;->dialogs:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L2
    return-object p0
.end method

.method public isEmpty()Z
  .registers 2
  .line 57
    iget-object v0, p0, Lcom/kongzue/dialogx/util/DialogListBuilder;->dialogs:Ljava/util/ArrayList;
    if-nez v0, :L0
    const/4 v0, 1
    return v0
  :L0
  .line 60
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    return v0
.end method

.method public show()Lcom/kongzue/dialogx/util/DialogListBuilder;
  .registers 3
  .line 39
    iget-object v0, p0, Lcom/kongzue/dialogx/util/DialogListBuilder;->dialogs:Ljava/util/ArrayList;
    if-eqz v0, :L1
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 42
    iget-object v0, p0, Lcom/kongzue/dialogx/util/DialogListBuilder;->dialogs:Ljava/util/ArrayList;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->show()Lcom/kongzue/dialogx/interfaces/BaseDialog;
  :L1
    return-object p0
.end method

.method public showNext()V
  .registers 4
  .line 47
    iget-object v0, p0, Lcom/kongzue/dialogx/util/DialogListBuilder;->dialogs:Ljava/util/ArrayList;
    if-eqz v0, :L1
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 50
    iget-object v0, p0, Lcom/kongzue/dialogx/util/DialogListBuilder;->dialogs:Ljava/util/ArrayList;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  .line 51
    iget-object v0, p0, Lcom/kongzue/dialogx/util/DialogListBuilder;->dialogs:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L1
  .line 52
    iget-object v0, p0, Lcom/kongzue/dialogx/util/DialogListBuilder;->dialogs:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->show()Lcom/kongzue/dialogx/interfaces/BaseDialog;
  :L1
    return-void
.end method
