.class public final enum Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
.super Ljava/lang/Enum;
.source "ViewfinderView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/king/view/viewfinderview/ViewfinderView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "FrameGravity"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;

.field public final static enum BOTTOM:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;

.field public final static enum CENTER:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;

.field public final static enum LEFT:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;

.field public final static enum RIGHT:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;

.field public final static enum TOP:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;

.field private final mValue:I

.method private static synthetic $values()[Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
  .registers 5
  .line 377
    sget-object v0, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->CENTER:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    sget-object v1, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->LEFT:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    sget-object v2, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->TOP:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    sget-object v3, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->RIGHT:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    sget-object v4, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->BOTTOM:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    filled-new-array { v0, v1, v2, v3, v4 }, [Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    move-result-object v0
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .line 378
    new-instance v0, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    const-string v1, "CENTER"
    const/4 v2, 0
    invoke-direct { v0, v1, v2, v2 }, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;-><init>(Ljava/lang/String;II)V
    sput-object v0, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->CENTER:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    new-instance v0, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    const-string v1, "LEFT"
    const/4 v2, 1
    invoke-direct { v0, v1, v2, v2 }, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;-><init>(Ljava/lang/String;II)V
    sput-object v0, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->LEFT:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    new-instance v0, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    const-string v1, "TOP"
    const/4 v2, 2
    invoke-direct { v0, v1, v2, v2 }, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;-><init>(Ljava/lang/String;II)V
    sput-object v0, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->TOP:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    new-instance v0, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    const-string v1, "RIGHT"
    const/4 v2, 3
    invoke-direct { v0, v1, v2, v2 }, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;-><init>(Ljava/lang/String;II)V
    sput-object v0, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->RIGHT:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    new-instance v0, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    const-string v1, "BOTTOM"
    const/4 v2, 4
    invoke-direct { v0, v1, v2, v2 }, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;-><init>(Ljava/lang/String;II)V
    sput-object v0, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->BOTTOM:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
  .line 377
    invoke-static { }, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->$values()[Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    move-result-object v0
    sput-object v0, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->$VALUES:[Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)V"
    }
  .end annotation
  .registers 4
  .line 382
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
  .line 383
    iput p3, p0, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->mValue:I
    return-void
.end method

.method static synthetic access$000(Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;)I
  .registers 1
  .line 377
    iget p0, p0, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->mValue:I
    return p0
.end method

.method static synthetic access$100(I)Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
  .registers 1
  .line 377
    invoke-static { p0 }, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->getFromInt(I)Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    move-result-object p0
    return-object p0
.end method

.method private static getFromInt(I)Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
  .registers 6
  .line 387
    invoke-static { }, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->values()[Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    move-result-object v0
    array-length v1, v0
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L2
    aget-object v3, v0, v2
  .line 388
    iget v4, v3, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->mValue:I
    if-ne v4, p0, :L1
    return-object v3
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
  .line 392
    sget-object p0, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->CENTER:Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
  .registers 2
  .line 377
    const-class v0, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    return-object p0
.end method

.method public static values()[Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
  .registers 1
  .line 377
    sget-object v0, Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->$VALUES:[Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    invoke-virtual { v0 }, [Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/king/view/viewfinderview/ViewfinderView$FrameGravity;
    return-object v0
.end method
