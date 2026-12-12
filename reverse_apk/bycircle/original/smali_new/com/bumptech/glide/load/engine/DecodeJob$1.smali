.class synthetic Lcom/bumptech/glide/load/engine/DecodeJob$1;
.super Ljava/lang/Object;
.source "DecodeJob.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/engine/DecodeJob;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4104
  name = null
.end annotation

.field final static synthetic $SwitchMap$com$bumptech$glide$load$EncodeStrategy:[I

.field final static synthetic $SwitchMap$com$bumptech$glide$load$engine$DecodeJob$RunReason:[I

.field final static synthetic $SwitchMap$com$bumptech$glide$load$engine$DecodeJob$Stage:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L1
  .catch Ljava/lang/NoSuchFieldError; { :L2 .. :L3 } :L3
  .catch Ljava/lang/NoSuchFieldError; { :L4 .. :L5 } :L5
  .catch Ljava/lang/NoSuchFieldError; { :L5 .. :L6 } :L6
  .catch Ljava/lang/NoSuchFieldError; { :L7 .. :L8 } :L8
  .catch Ljava/lang/NoSuchFieldError; { :L8 .. :L9 } :L9
  .catch Ljava/lang/NoSuchFieldError; { :L9 .. :L10 } :L10
  .catch Ljava/lang/NoSuchFieldError; { :L11 .. :L12 } :L12
  .catch Ljava/lang/NoSuchFieldError; { :L12 .. :L13 } :L13
  .catch Ljava/lang/NoSuchFieldError; { :L13 .. :L14 } :L14
  .registers 6
  .line 593
    invoke-static { }, Lcom/bumptech/glide/load/EncodeStrategy;->values()[Lcom/bumptech/glide/load/EncodeStrategy;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    sput-object v0, Lcom/bumptech/glide/load/engine/DecodeJob$1;->$SwitchMap$com$bumptech$glide$load$EncodeStrategy:[I
    const/4 v1, 1
  :L0
    sget-object v2, Lcom/bumptech/glide/load/EncodeStrategy;->SOURCE:Lcom/bumptech/glide/load/EncodeStrategy;
    invoke-virtual { v2 }, Lcom/bumptech/glide/load/EncodeStrategy;->ordinal()I
    move-result v2
    aput v1, v0, v2
  :L1
    const/4 v0, 2
  :L2
    sget-object v2, Lcom/bumptech/glide/load/engine/DecodeJob$1;->$SwitchMap$com$bumptech$glide$load$EncodeStrategy:[I
    sget-object v3, Lcom/bumptech/glide/load/EncodeStrategy;->TRANSFORMED:Lcom/bumptech/glide/load/EncodeStrategy;
    invoke-virtual { v3 }, Lcom/bumptech/glide/load/EncodeStrategy;->ordinal()I
    move-result v3
    aput v0, v2, v3
  :L3
  .line 291
    invoke-static { }, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;->values()[Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
    move-result-object v2
    array-length v2, v2
    new-array v2, v2, [I
    sput-object v2, Lcom/bumptech/glide/load/engine/DecodeJob$1;->$SwitchMap$com$bumptech$glide$load$engine$DecodeJob$Stage:[I
  :L4
    sget-object v3, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;->RESOURCE_CACHE:Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
    invoke-virtual { v3 }, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;->ordinal()I
    move-result v3
    aput v1, v2, v3
  :L5
    sget-object v2, Lcom/bumptech/glide/load/engine/DecodeJob$1;->$SwitchMap$com$bumptech$glide$load$engine$DecodeJob$Stage:[I
    sget-object v3, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;->DATA_CACHE:Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
    invoke-virtual { v3 }, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;->ordinal()I
    move-result v3
    aput v0, v2, v3
  :L6
    const/4 v2, 3
  :L7
    sget-object v3, Lcom/bumptech/glide/load/engine/DecodeJob$1;->$SwitchMap$com$bumptech$glide$load$engine$DecodeJob$Stage:[I
    sget-object v4, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;->SOURCE:Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
    invoke-virtual { v4 }, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;->ordinal()I
    move-result v4
    aput v2, v3, v4
  :L8
    sget-object v3, Lcom/bumptech/glide/load/engine/DecodeJob$1;->$SwitchMap$com$bumptech$glide$load$engine$DecodeJob$Stage:[I
    sget-object v4, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;->FINISHED:Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
    invoke-virtual { v4 }, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;->ordinal()I
    move-result v4
    const/4 v5, 4
    aput v5, v3, v4
  :L9
    sget-object v3, Lcom/bumptech/glide/load/engine/DecodeJob$1;->$SwitchMap$com$bumptech$glide$load$engine$DecodeJob$Stage:[I
    sget-object v4, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;->INITIALIZE:Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
    invoke-virtual { v4 }, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;->ordinal()I
    move-result v4
    const/4 v5, 5
    aput v5, v3, v4
  :L10
  .line 273
    invoke-static { }, Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;->values()[Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;
    move-result-object v3
    array-length v3, v3
    new-array v3, v3, [I
    sput-object v3, Lcom/bumptech/glide/load/engine/DecodeJob$1;->$SwitchMap$com$bumptech$glide$load$engine$DecodeJob$RunReason:[I
  :L11
    sget-object v4, Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;->INITIALIZE:Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;
    invoke-virtual { v4 }, Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;->ordinal()I
    move-result v4
    aput v1, v3, v4
  :L12
    sget-object v1, Lcom/bumptech/glide/load/engine/DecodeJob$1;->$SwitchMap$com$bumptech$glide$load$engine$DecodeJob$RunReason:[I
    sget-object v3, Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;->SWITCH_TO_SOURCE_SERVICE:Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;
    invoke-virtual { v3 }, Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;->ordinal()I
    move-result v3
    aput v0, v1, v3
  :L13
    sget-object v0, Lcom/bumptech/glide/load/engine/DecodeJob$1;->$SwitchMap$com$bumptech$glide$load$engine$DecodeJob$RunReason:[I
    sget-object v1, Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;->DECODE_DATA:Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;
    invoke-virtual { v1 }, Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;->ordinal()I
    move-result v1
    aput v2, v0, v1
  :L14
    return-void
.end method
