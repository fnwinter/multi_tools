.class synthetic Lcom/bumptech/glide/RequestBuilder$1;
.super Ljava/lang/Object;
.source "RequestBuilder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/RequestBuilder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4104
  name = null
.end annotation

.field final static synthetic $SwitchMap$android$widget$ImageView$ScaleType:[I

.field final static synthetic $SwitchMap$com$bumptech$glide$Priority:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L1
  .catch Ljava/lang/NoSuchFieldError; { :L2 .. :L3 } :L3
  .catch Ljava/lang/NoSuchFieldError; { :L4 .. :L5 } :L5
  .catch Ljava/lang/NoSuchFieldError; { :L6 .. :L7 } :L7
  .catch Ljava/lang/NoSuchFieldError; { :L8 .. :L9 } :L9
  .catch Ljava/lang/NoSuchFieldError; { :L9 .. :L10 } :L10
  .catch Ljava/lang/NoSuchFieldError; { :L10 .. :L11 } :L11
  .catch Ljava/lang/NoSuchFieldError; { :L11 .. :L12 } :L12
  .catch Ljava/lang/NoSuchFieldError; { :L12 .. :L13 } :L13
  .catch Ljava/lang/NoSuchFieldError; { :L13 .. :L14 } :L14
  .catch Ljava/lang/NoSuchFieldError; { :L14 .. :L15 } :L15
  .catch Ljava/lang/NoSuchFieldError; { :L15 .. :L16 } :L16
  .registers 6
  .line 931
    invoke-static { }, Lcom/bumptech/glide/Priority;->values()[Lcom/bumptech/glide/Priority;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    sput-object v0, Lcom/bumptech/glide/RequestBuilder$1;->$SwitchMap$com$bumptech$glide$Priority:[I
    const/4 v1, 1
  :L0
    sget-object v2, Lcom/bumptech/glide/Priority;->LOW:Lcom/bumptech/glide/Priority;
    invoke-virtual { v2 }, Lcom/bumptech/glide/Priority;->ordinal()I
    move-result v2
    aput v1, v0, v2
  :L1
    const/4 v0, 2
  :L2
    sget-object v2, Lcom/bumptech/glide/RequestBuilder$1;->$SwitchMap$com$bumptech$glide$Priority:[I
    sget-object v3, Lcom/bumptech/glide/Priority;->NORMAL:Lcom/bumptech/glide/Priority;
    invoke-virtual { v3 }, Lcom/bumptech/glide/Priority;->ordinal()I
    move-result v3
    aput v0, v2, v3
  :L3
    const/4 v2, 3
  :L4
    sget-object v3, Lcom/bumptech/glide/RequestBuilder$1;->$SwitchMap$com$bumptech$glide$Priority:[I
    sget-object v4, Lcom/bumptech/glide/Priority;->HIGH:Lcom/bumptech/glide/Priority;
    invoke-virtual { v4 }, Lcom/bumptech/glide/Priority;->ordinal()I
    move-result v4
    aput v2, v3, v4
  :L5
    const/4 v3, 4
  :L6
    sget-object v4, Lcom/bumptech/glide/RequestBuilder$1;->$SwitchMap$com$bumptech$glide$Priority:[I
    sget-object v5, Lcom/bumptech/glide/Priority;->IMMEDIATE:Lcom/bumptech/glide/Priority;
    invoke-virtual { v5 }, Lcom/bumptech/glide/Priority;->ordinal()I
    move-result v5
    aput v3, v4, v5
  :L7
  .line 777
    invoke-static { }, Landroid/widget/ImageView$ScaleType;->values()[Landroid/widget/ImageView$ScaleType;
    move-result-object v4
    array-length v4, v4
    new-array v4, v4, [I
    sput-object v4, Lcom/bumptech/glide/RequestBuilder$1;->$SwitchMap$android$widget$ImageView$ScaleType:[I
  :L8
    sget-object v5, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v5 }, Landroid/widget/ImageView$ScaleType;->ordinal()I
    move-result v5
    aput v1, v4, v5
  :L9
    sget-object v1, Lcom/bumptech/glide/RequestBuilder$1;->$SwitchMap$android$widget$ImageView$ScaleType:[I
    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v4 }, Landroid/widget/ImageView$ScaleType;->ordinal()I
    move-result v4
    aput v0, v1, v4
  :L10
    sget-object v0, Lcom/bumptech/glide/RequestBuilder$1;->$SwitchMap$android$widget$ImageView$ScaleType:[I
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v1 }, Landroid/widget/ImageView$ScaleType;->ordinal()I
    move-result v1
    aput v2, v0, v1
  :L11
    sget-object v0, Lcom/bumptech/glide/RequestBuilder$1;->$SwitchMap$android$widget$ImageView$ScaleType:[I
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_START:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v1 }, Landroid/widget/ImageView$ScaleType;->ordinal()I
    move-result v1
    aput v3, v0, v1
  :L12
    sget-object v0, Lcom/bumptech/glide/RequestBuilder$1;->$SwitchMap$android$widget$ImageView$ScaleType:[I
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_END:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v1 }, Landroid/widget/ImageView$ScaleType;->ordinal()I
    move-result v1
    const/4 v2, 5
    aput v2, v0, v1
  :L13
    sget-object v0, Lcom/bumptech/glide/RequestBuilder$1;->$SwitchMap$android$widget$ImageView$ScaleType:[I
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v1 }, Landroid/widget/ImageView$ScaleType;->ordinal()I
    move-result v1
    const/4 v2, 6
    aput v2, v0, v1
  :L14
    sget-object v0, Lcom/bumptech/glide/RequestBuilder$1;->$SwitchMap$android$widget$ImageView$ScaleType:[I
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v1 }, Landroid/widget/ImageView$ScaleType;->ordinal()I
    move-result v1
    const/4 v2, 7
    aput v2, v0, v1
  :L15
    sget-object v0, Lcom/bumptech/glide/RequestBuilder$1;->$SwitchMap$android$widget$ImageView$ScaleType:[I
    sget-object v1, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v1 }, Landroid/widget/ImageView$ScaleType;->ordinal()I
    move-result v1
    const/16 v2, 8
    aput v2, v0, v1
  :L16
    return-void
.end method
