.class public Lcom/kongzue/dialogx/util/DialogXImplModeAgent;
.super Ljava/lang/Object;
.source "DialogXImplModeAgent.java"

.field private dialogWeakReference:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/kongzue/dialogx/interfaces/BaseDialog;",
      ">;"
    }
  .end annotation
.end field

.field private implMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;

.method public constructor <init>(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "implMode",
      "dialog"
    }
  .end annotation
  .registers 3
  .line 20
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 21
    iput-object p1, p0, Lcom/kongzue/dialogx/util/DialogXImplModeAgent;->implMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
  .line 22
    new-instance p1, Ljava/lang/ref/WeakReference;
    invoke-direct { p1, p2 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object p1, p0, Lcom/kongzue/dialogx/util/DialogXImplModeAgent;->dialogWeakReference:Ljava/lang/ref/WeakReference;
    return-void
.end method

.method public getDialog()Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .registers 2
  .line 35
    iget-object v0, p0, Lcom/kongzue/dialogx/util/DialogXImplModeAgent;->dialogWeakReference:Ljava/lang/ref/WeakReference;
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 38
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/interfaces/BaseDialog;
    return-object v0
.end method

.method public getImplMode()Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
  .registers 2
  .line 26
    iget-object v0, p0, Lcom/kongzue/dialogx/util/DialogXImplModeAgent;->implMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    return-object v0
.end method

.method public recycle()V
  .registers 2
  .line 47
    iget-object v0, p0, Lcom/kongzue/dialogx/util/DialogXImplModeAgent;->dialogWeakReference:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->clear()V
  :L0
    const/4 v0, 0
  .line 48
    iput-object v0, p0, Lcom/kongzue/dialogx/util/DialogXImplModeAgent;->dialogWeakReference:Ljava/lang/ref/WeakReference;
  .line 49
    iput-object v0, p0, Lcom/kongzue/dialogx/util/DialogXImplModeAgent;->implMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    return-void
.end method

.method public setDialogWeakReference(Lcom/kongzue/dialogx/interfaces/BaseDialog;)Lcom/kongzue/dialogx/util/DialogXImplModeAgent;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialog"
    }
  .end annotation
  .registers 3
  .line 42
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/DialogXImplModeAgent;->dialogWeakReference:Ljava/lang/ref/WeakReference;
    return-object p0
.end method

.method public setImplMode(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;)Lcom/kongzue/dialogx/util/DialogXImplModeAgent;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "implMode"
    }
  .end annotation
  .registers 2
  .line 30
    iput-object p1, p0, Lcom/kongzue/dialogx/util/DialogXImplModeAgent;->implMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    return-object p0
.end method
