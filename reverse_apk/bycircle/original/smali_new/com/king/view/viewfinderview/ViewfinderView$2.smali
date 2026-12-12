.class synthetic Lcom/king/view/viewfinderview/ViewfinderView$2;
.super Ljava/lang/Object;
.source "ViewfinderView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/king/view/viewfinderview/ViewfinderView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4104
  name = null
.end annotation

.field final static synthetic $SwitchMap$com$king$view$viewfinderview$ViewfinderView$FrameGravity:[I

.field final static synthetic $SwitchMap$com$king$view$viewfinderview$ViewfinderView$LaserStyle:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L1
  .catch Ljava/lang/NoSuchFieldError; { :L2 .. :L3 } :L3
  .catch Ljava/lang/NoSuchFieldError; { :L4 .. :L5 } :L5
  .catch Ljava/lang/NoSuchFieldError; { :L6 .. :L7 } :L7
  .catch Ljava/lang/NoSuchFieldError; { :L7 .. :L8 } :L8
  .catch Ljava/lang/NoSuchFieldError; { :L8 .. :L9 } :L9
  .catch Ljava/lang/NoSuchFieldError; { :L9 .. :L10 } :L10
  .registers 5
  .line 744
    invoke-static { }, Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;->values()[Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    sput-object v0, Lcom/king/view/viewfinderview/ViewfinderView$2;->$SwitchMap$com$king$view$viewfinderview$ViewfinderView$LaserStyle:[I
    const/4 v1, 1
  :L0
    sget-object v2, Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;->LINE:Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;
    invoke-virtual { v2 }, Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;->ordinal()I
    move-result v2
    aput v1, v0, v2
  :L1
    const/4 v0, 2
  :L2
    sget-object v2, Lcom/king/view/viewfinderview/ViewfinderView$2;->$SwitchMap$com$king$view$viewfinderview$ViewfinderView$LaserStyle:[I
    sget-object v3, Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;->GRID:Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;
    invoke-virtual { v3 }, Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;->ordinal()I
    move-result v3
    aput v0, v2, v3
  :L3
    const/4 v2, 3
  :L4
    sget-object v3, Lcom/king/view/viewfinderview/ViewfinderView$2;->$SwitchMap$com$king$view$viewfinderview$ViewfinderView$LaserStyle:[I
    sget-object v4, Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;->IMAGE:Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;
    invoke-virtual { v4 }, Lcom/king/view/viewfinderview/ViewfinderView$LaserStyle;->ordinal()I
    move-result v4
    aput v2, v3, v4
  :L5
  .line 570
    invoke-static { }, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->values()[Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    move-result-object v3
    array-length v3, v3
    new-array v3, v3, [I
    sput-object v3, Lcom/king/view/viewfinderview/ViewfinderView$2;->$SwitchMap$com$king$view$viewfinderview$ViewfinderView$FrameGravity:[I
  :L6
    sget-object v4, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->LEFT:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    invoke-virtual { v4 }, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->ordinal()I
    move-result v4
    aput v1, v3, v4
  :L7
    sget-object v1, Lcom/king/view/viewfinderview/ViewfinderView$2;->$SwitchMap$com$king$view$viewfinderview$ViewfinderView$FrameGravity:[I
    sget-object v3, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->TOP:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    invoke-virtual { v3 }, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->ordinal()I
    move-result v3
    aput v0, v1, v3
  :L8
    sget-object v0, Lcom/king/view/viewfinderview/ViewfinderView$2;->$SwitchMap$com$king$view$viewfinderview$ViewfinderView$FrameGravity:[I
    sget-object v1, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->RIGHT:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    invoke-virtual { v1 }, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->ordinal()I
    move-result v1
    aput v2, v0, v1
  :L9
    sget-object v0, Lcom/king/view/viewfinderview/ViewfinderView$2;->$SwitchMap$com$king$view$viewfinderview$ViewfinderView$FrameGravity:[I
    sget-object v1, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->BOTTOM:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    invoke-virtual { v1 }, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->ordinal()I
    move-result v1
    const/4 v2, 4
    aput v2, v0, v1
  :L10
    return-void
.end method
