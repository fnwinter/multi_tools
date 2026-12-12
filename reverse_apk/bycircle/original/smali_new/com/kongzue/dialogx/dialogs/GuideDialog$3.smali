.class synthetic Lcom/kongzue/dialogx/dialogs/GuideDialog$3;
.super Ljava/lang/Object;
.source "GuideDialog.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kongzue/dialogx/dialogs/GuideDialog;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4104
  name = null
.end annotation

.field final static synthetic $SwitchMap$com$kongzue$dialogx$dialogs$GuideDialog$STAGE_LIGHT_TYPE:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L1
  .catch Ljava/lang/NoSuchFieldError; { :L1 .. :L2 } :L2
  .catch Ljava/lang/NoSuchFieldError; { :L2 .. :L3 } :L3
  .catch Ljava/lang/NoSuchFieldError; { :L3 .. :L4 } :L4
  .catch Ljava/lang/NoSuchFieldError; { :L4 .. :L5 } :L5
  .registers 3
  .line 597
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;->values()[Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    sput-object v0, Lcom/kongzue/dialogx/dialogs/GuideDialog$3;->$SwitchMap$com$kongzue$dialogx$dialogs$GuideDialog$STAGE_LIGHT_TYPE:[I
  :L0
    sget-object v1, Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;->CIRCLE_OUTSIDE:Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sget-object v0, Lcom/kongzue/dialogx/dialogs/GuideDialog$3;->$SwitchMap$com$kongzue$dialogx$dialogs$GuideDialog$STAGE_LIGHT_TYPE:[I
    sget-object v1, Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;->CIRCLE_INSIDE:Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
  :L2
    sget-object v0, Lcom/kongzue/dialogx/dialogs/GuideDialog$3;->$SwitchMap$com$kongzue$dialogx$dialogs$GuideDialog$STAGE_LIGHT_TYPE:[I
    sget-object v1, Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;->RECTANGLE:Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;->ordinal()I
    move-result v1
    const/4 v2, 3
    aput v2, v0, v1
  :L3
    sget-object v0, Lcom/kongzue/dialogx/dialogs/GuideDialog$3;->$SwitchMap$com$kongzue$dialogx$dialogs$GuideDialog$STAGE_LIGHT_TYPE:[I
    sget-object v1, Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;->SQUARE_INSIDE:Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;->ordinal()I
    move-result v1
    const/4 v2, 4
    aput v2, v0, v1
  :L4
    sget-object v0, Lcom/kongzue/dialogx/dialogs/GuideDialog$3;->$SwitchMap$com$kongzue$dialogx$dialogs$GuideDialog$STAGE_LIGHT_TYPE:[I
    sget-object v1, Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;->SQUARE_OUTSIDE:Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog$STAGE_LIGHT_TYPE;->ordinal()I
    move-result v1
    const/4 v2, 5
    aput v2, v0, v1
  :L5
    return-void
.end method
