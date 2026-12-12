.class public final enum Lcom/lxj/xpopup/widget/BubbleLayout$Look;
.super Ljava/lang/Enum;
.source "BubbleLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/lxj/xpopup/widget/BubbleLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "Look"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/lxj/xpopup/widget/BubbleLayout$Look;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/lxj/xpopup/widget/BubbleLayout$Look;

.field public final static enum BOTTOM:Lcom/lxj/xpopup/widget/BubbleLayout$Look;

.field public final static enum LEFT:Lcom/lxj/xpopup/widget/BubbleLayout$Look;

.field public final static enum RIGHT:Lcom/lxj/xpopup/widget/BubbleLayout$Look;

.field public final static enum TOP:Lcom/lxj/xpopup/widget/BubbleLayout$Look;

.field value:I

.method static constructor <clinit>()V
  .registers 7
  .line 75
    new-instance v0, Lcom/lxj/xpopup/widget/BubbleLayout$Look;
    const-string v1, "LEFT"
    const/4 v2, 0
    const/4 v3, 1
    invoke-direct { v0, v1, v2, v3 }, Lcom/lxj/xpopup/widget/BubbleLayout$Look;-><init>(Ljava/lang/String;II)V
    sput-object v0, Lcom/lxj/xpopup/widget/BubbleLayout$Look;->LEFT:Lcom/lxj/xpopup/widget/BubbleLayout$Look;
    new-instance v1, Lcom/lxj/xpopup/widget/BubbleLayout$Look;
    const-string v2, "TOP"
    const/4 v4, 2
    invoke-direct { v1, v2, v3, v4 }, Lcom/lxj/xpopup/widget/BubbleLayout$Look;-><init>(Ljava/lang/String;II)V
    sput-object v1, Lcom/lxj/xpopup/widget/BubbleLayout$Look;->TOP:Lcom/lxj/xpopup/widget/BubbleLayout$Look;
    new-instance v2, Lcom/lxj/xpopup/widget/BubbleLayout$Look;
    const-string v3, "RIGHT"
    const/4 v5, 3
    invoke-direct { v2, v3, v4, v5 }, Lcom/lxj/xpopup/widget/BubbleLayout$Look;-><init>(Ljava/lang/String;II)V
    sput-object v2, Lcom/lxj/xpopup/widget/BubbleLayout$Look;->RIGHT:Lcom/lxj/xpopup/widget/BubbleLayout$Look;
    new-instance v3, Lcom/lxj/xpopup/widget/BubbleLayout$Look;
    const-string v4, "BOTTOM"
    const/4 v6, 4
    invoke-direct { v3, v4, v5, v6 }, Lcom/lxj/xpopup/widget/BubbleLayout$Look;-><init>(Ljava/lang/String;II)V
    sput-object v3, Lcom/lxj/xpopup/widget/BubbleLayout$Look;->BOTTOM:Lcom/lxj/xpopup/widget/BubbleLayout$Look;
  .line 71
    filled-new-array { v0, v1, v2, v3 }, [Lcom/lxj/xpopup/widget/BubbleLayout$Look;
    move-result-object v0
    sput-object v0, Lcom/lxj/xpopup/widget/BubbleLayout$Look;->$VALUES:[Lcom/lxj/xpopup/widget/BubbleLayout$Look;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      0
    }
    names = {
      "$enum$name",
      "$enum$ordinal",
      "v"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)V"
    }
  .end annotation
  .registers 4
  .line 78
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
  .line 79
    iput p3, p0, Lcom/lxj/xpopup/widget/BubbleLayout$Look;->value:I
    return-void
.end method

.method public static getType(I)Lcom/lxj/xpopup/widget/BubbleLayout$Look;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .registers 3
  .line 83
    sget-object v0, Lcom/lxj/xpopup/widget/BubbleLayout$Look;->BOTTOM:Lcom/lxj/xpopup/widget/BubbleLayout$Look;
    const/4 v1, 1
    if-eq p0, v1, :L2
    const/4 v1, 2
    if-eq p0, v1, :L1
    const/4 v1, 3
    if-eq p0, v1, :L0
    goto :L3
  :L0
  .line 92
    sget-object v0, Lcom/lxj/xpopup/widget/BubbleLayout$Look;->RIGHT:Lcom/lxj/xpopup/widget/BubbleLayout$Look;
    goto :L3
  :L1
  .line 89
    sget-object v0, Lcom/lxj/xpopup/widget/BubbleLayout$Look;->TOP:Lcom/lxj/xpopup/widget/BubbleLayout$Look;
    goto :L3
  :L2
  .line 86
    sget-object v0, Lcom/lxj/xpopup/widget/BubbleLayout$Look;->LEFT:Lcom/lxj/xpopup/widget/BubbleLayout$Look;
  :L3
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/lxj/xpopup/widget/BubbleLayout$Look;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32768
    }
    names = {
      "name"
    }
  .end annotation
  .registers 2
  .line 71
    const-class v0, Lcom/lxj/xpopup/widget/BubbleLayout$Look;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/lxj/xpopup/widget/BubbleLayout$Look;
    return-object p0
.end method

.method public static values()[Lcom/lxj/xpopup/widget/BubbleLayout$Look;
  .registers 1
  .line 71
    sget-object v0, Lcom/lxj/xpopup/widget/BubbleLayout$Look;->$VALUES:[Lcom/lxj/xpopup/widget/BubbleLayout$Look;
    invoke-virtual { v0 }, [Lcom/lxj/xpopup/widget/BubbleLayout$Look;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/lxj/xpopup/widget/BubbleLayout$Look;
    return-object v0
.end method
