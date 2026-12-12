.class synthetic Lcom/kongzue/dialogx/interfaces/BaseDialog$8;
.super Ljava/lang/Object;
.source "BaseDialog.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kongzue/dialogx/interfaces/BaseDialog;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4104
  name = null
.end annotation

.field final static synthetic $SwitchMap$com$kongzue$dialogx$DialogX$IMPL_MODE:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L1
  .catch Ljava/lang/NoSuchFieldError; { :L1 .. :L2 } :L2
  .catch Ljava/lang/NoSuchFieldError; { :L2 .. :L3 } :L3
  .registers 3
  .line 163
    invoke-static { }, Lcom/kongzue/dialogx/DialogX$IMPL_MODE;->values()[Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    sput-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog$8;->$SwitchMap$com$kongzue$dialogx$DialogX$IMPL_MODE:[I
  :L0
    sget-object v1, Lcom/kongzue/dialogx/DialogX$IMPL_MODE;->WINDOW:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/DialogX$IMPL_MODE;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog$8;->$SwitchMap$com$kongzue$dialogx$DialogX$IMPL_MODE:[I
    sget-object v1, Lcom/kongzue/dialogx/DialogX$IMPL_MODE;->DIALOG_FRAGMENT:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/DialogX$IMPL_MODE;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
  :L2
    sget-object v0, Lcom/kongzue/dialogx/interfaces/BaseDialog$8;->$SwitchMap$com$kongzue$dialogx$DialogX$IMPL_MODE:[I
    sget-object v1, Lcom/kongzue/dialogx/DialogX$IMPL_MODE;->FLOATING_ACTIVITY:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/DialogX$IMPL_MODE;->ordinal()I
    move-result v1
    const/4 v2, 3
    aput v2, v0, v1
  :L3
    return-void
.end method
