.class Landroidx/transition/ViewGroupUtils;
.super Ljava/lang/Object;
.source "ViewGroupUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/transition/ViewGroupUtils$Api29Impl;
  }
.end annotation

.field private static sGetChildDrawingOrderMethod:Ljava/lang/reflect/Method;

.field private static sGetChildDrawingOrderMethodFetched:Z = false

.field private static sTryHiddenSuppressLayout:Z = true

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 98
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static getChildDrawingOrder(Landroid/view/ViewGroup;I)I
  .catch Ljava/lang/NoSuchMethodException; { :L1 .. :L2 } :L2
  .catch Ljava/lang/IllegalAccessException; { :L4 .. :L5 } :L6
  .catch Ljava/lang/reflect/InvocationTargetException; { :L4 .. :L5 } :L6
  .registers 8
  .line 71
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    if-lt v0, v1, :L0
  .line 72
    invoke-static { p0, p1 }, Landroidx/transition/ViewGroupUtils$Api29Impl;->getChildDrawingOrder(Landroid/view/ViewGroup;I)I
    move-result p0
    return p0
  :L0
  .line 74
    sget-boolean v0, Landroidx/transition/ViewGroupUtils;->sGetChildDrawingOrderMethodFetched:Z
    if-nez v0, :L3
    const/4 v0, 1
  :L1
  .line 76
    const-class v1, Landroid/view/ViewGroup;
    const-string v2, "getChildDrawingOrder"
    const/4 v3, 2
    new-array v3, v3, [Ljava/lang/Class;
    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    const/4 v5, 0
    aput-object v4, v3, v5
    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    aput-object v4, v3, v0
    invoke-virtual { v1, v2, v3 }, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
    sput-object v1, Landroidx/transition/ViewGroupUtils;->sGetChildDrawingOrderMethod:Ljava/lang/reflect/Method;
  .line 78
    invoke-virtual { v1, v0 }, Ljava/lang/reflect/Method;->setAccessible(Z)V
  :L2
  .line 82
    sput-boolean v0, Landroidx/transition/ViewGroupUtils;->sGetChildDrawingOrderMethodFetched:Z
  :L3
  .line 84
    sget-object v0, Landroidx/transition/ViewGroupUtils;->sGetChildDrawingOrderMethod:Ljava/lang/reflect/Method;
    if-eqz v0, :L6
  :L4
  .line 87
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    filled-new-array { v1, v2 }, [Ljava/lang/Object;
    move-result-object v1
  .line 86
    invoke-virtual { v0, p0, v1 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/Integer;
    invoke-virtual { p0 }, Ljava/lang/Integer;->intValue()I
    move-result p0
  :L5
    return p0
  :L6
    return p1
.end method

.method private static hiddenSuppressLayout(Landroid/view/ViewGroup;Z)V
  .catch Ljava/lang/NoSuchMethodError; { :L0 .. :L1 } :L2
  .registers 3
  .line 56
    sget-boolean v0, Landroidx/transition/ViewGroupUtils;->sTryHiddenSuppressLayout:Z
    if-eqz v0, :L3
  :L0
  .line 60
    invoke-static { p0, p1 }, Landroidx/transition/ViewGroupUtils$Api29Impl;->suppressLayout(Landroid/view/ViewGroup;Z)V
  :L1
    return-void
  :L2
    const/4 p0, 0
  .line 62
    sput-boolean p0, Landroidx/transition/ViewGroupUtils;->sTryHiddenSuppressLayout:Z
  :L3
    return-void
.end method

.method static suppressLayout(Landroid/view/ViewGroup;Z)V
  .registers 4
  .line 47
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    if-lt v0, v1, :L0
  .line 48
    invoke-static { p0, p1 }, Landroidx/transition/ViewGroupUtils$Api29Impl;->suppressLayout(Landroid/view/ViewGroup;Z)V
    return-void
  :L0
  .line 50
    invoke-static { p0, p1 }, Landroidx/transition/ViewGroupUtils;->hiddenSuppressLayout(Landroid/view/ViewGroup;Z)V
    return-void
.end method
