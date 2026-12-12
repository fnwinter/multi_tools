.class synthetic Lcom/kongzue/dialogx/dialogs/BottomMenu$5;
.super Ljava/lang/Object;
.source "BottomMenu.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kongzue/dialogx/dialogs/BottomMenu;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4104
  name = null
.end annotation

.field final static synthetic $SwitchMap$com$kongzue$dialogx$dialogs$BottomMenu$SELECT_MODE:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L1
  .catch Ljava/lang/NoSuchFieldError; { :L1 .. :L2 } :L2
  .catch Ljava/lang/NoSuchFieldError; { :L2 .. :L3 } :L3
  .registers 3
  .line 528
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->values()[Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    sput-object v0, Lcom/kongzue/dialogx/dialogs/BottomMenu$5;->$SwitchMap$com$kongzue$dialogx$dialogs$BottomMenu$SELECT_MODE:[I
  :L0
    sget-object v1, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->NONE:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sget-object v0, Lcom/kongzue/dialogx/dialogs/BottomMenu$5;->$SwitchMap$com$kongzue$dialogx$dialogs$BottomMenu$SELECT_MODE:[I
    sget-object v1, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->SINGLE:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
  :L2
    sget-object v0, Lcom/kongzue/dialogx/dialogs/BottomMenu$5;->$SwitchMap$com$kongzue$dialogx$dialogs$BottomMenu$SELECT_MODE:[I
    sget-object v1, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->MULTIPLE:Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu$SELECT_MODE;->ordinal()I
    move-result v1
    const/4 v2, 3
    aput v2, v0, v1
  :L3
    return-void
.end method
