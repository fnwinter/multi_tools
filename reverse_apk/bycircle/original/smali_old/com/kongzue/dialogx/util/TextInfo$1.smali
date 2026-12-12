.class synthetic Lcom/kongzue/dialogx/util/TextInfo$1;
.super Ljava/lang/Object;
.source "TextInfo.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kongzue/dialogx/util/TextInfo;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4104
  name = null
.end annotation

.field final static synthetic $SwitchMap$com$kongzue$dialogx$util$TextInfo$FONT_SIZE_UNIT:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L1
  .catch Ljava/lang/NoSuchFieldError; { :L1 .. :L2 } :L2
  .registers 3
  .line 36
    invoke-static { }, Lcom/kongzue/dialogx/util/TextInfo$FONT_SIZE_UNIT;->values()[Lcom/kongzue/dialogx/util/TextInfo$FONT_SIZE_UNIT;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    sput-object v0, Lcom/kongzue/dialogx/util/TextInfo$1;->$SwitchMap$com$kongzue$dialogx$util$TextInfo$FONT_SIZE_UNIT:[I
  :L0
    sget-object v1, Lcom/kongzue/dialogx/util/TextInfo$FONT_SIZE_UNIT;->PX:Lcom/kongzue/dialogx/util/TextInfo$FONT_SIZE_UNIT;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/util/TextInfo$FONT_SIZE_UNIT;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sget-object v0, Lcom/kongzue/dialogx/util/TextInfo$1;->$SwitchMap$com$kongzue$dialogx$util$TextInfo$FONT_SIZE_UNIT:[I
    sget-object v1, Lcom/kongzue/dialogx/util/TextInfo$FONT_SIZE_UNIT;->SP:Lcom/kongzue/dialogx/util/TextInfo$FONT_SIZE_UNIT;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/util/TextInfo$FONT_SIZE_UNIT;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
  :L2
    return-void
.end method
