.class Landroidx/transition/GhostViewPlatform;
.super Ljava/lang/Object;
.implements Landroidx/transition/GhostView;
.source "GhostViewPlatform.java"

.field private final static TAG:Ljava/lang/String; = "GhostViewApi21"

.field private static sAddGhostMethod:Ljava/lang/reflect/Method;

.field private static sAddGhostMethodFetched:Z

.field private static sGhostViewClass:Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
.end field

.field private static sGhostViewClassFetched:Z

.field private static sRemoveGhostMethod:Ljava/lang/reflect/Method;

.field private static sRemoveGhostMethodFetched:Z

.field private final mGhostView:Landroid/view/View;

.method private constructor <init>(Landroid/view/View;)V
  .registers 2
  .line 76
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 77
    iput-object p1, p0, Landroidx/transition/GhostViewPlatform;->mGhostView:Landroid/view/View;
    return-void
.end method

.method static addGhost(Landroid/view/View;Landroid/view/ViewGroup;Landroid/graphics/Matrix;)Landroidx/transition/GhostView;
  .catch Ljava/lang/IllegalAccessException; { :L0 .. :L1 } :L3
  .catch Ljava/lang/reflect/InvocationTargetException; { :L0 .. :L1 } :L2
  .registers 6
  .line 45
    invoke-static { }, Landroidx/transition/GhostViewPlatform;->fetchAddGhostMethod()V
  .line 46
    sget-object v0, Landroidx/transition/GhostViewPlatform;->sAddGhostMethod:Ljava/lang/reflect/Method;
    const/4 v1, 0
    if-eqz v0, :L3
  :L0
  .line 48
    new-instance v2, Landroidx/transition/GhostViewPlatform;
    filled-new-array { p0, p1, p2 }, [Ljava/lang/Object;
    move-result-object p0
  .line 49
    invoke-virtual { v0, v1, p0 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/view/View;
    invoke-direct { v2, p0 }, Landroidx/transition/GhostViewPlatform;-><init>(Landroid/view/View;)V
  :L1
    return-object v2
  :L2
    move-exception p0
  .line 53
    new-instance p1, Ljava/lang/RuntimeException;
    invoke-virtual { p0 }, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;
    move-result-object p0
    invoke-direct { p1, p0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V
    throw p1
  :L3
    return-object v1
.end method

.method private static fetchAddGhostMethod()V
  .catch Ljava/lang/NoSuchMethodException; { :L0 .. :L1 } :L2
  .registers 6
  .line 102
    sget-boolean v0, Landroidx/transition/GhostViewPlatform;->sAddGhostMethodFetched:Z
    if-nez v0, :L4
    const/4 v0, 1
  :L0
  .line 104
    invoke-static { }, Landroidx/transition/GhostViewPlatform;->fetchGhostViewClass()V
  .line 105
    sget-object v1, Landroidx/transition/GhostViewPlatform;->sGhostViewClass:Ljava/lang/Class;
    const-string v2, "addGhost"
    const/4 v3, 3
    new-array v3, v3, [Ljava/lang/Class;
    const-class v4, Landroid/view/View;
    const/4 v5, 0
    aput-object v4, v3, v5
    const-class v4, Landroid/view/ViewGroup;
    aput-object v4, v3, v0
    const-class v4, Landroid/graphics/Matrix;
    const/4 v5, 2
    aput-object v4, v3, v5
    invoke-virtual { v1, v2, v3 }, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
    sput-object v1, Landroidx/transition/GhostViewPlatform;->sAddGhostMethod:Ljava/lang/reflect/Method;
  .line 107
    invoke-virtual { v1, v0 }, Ljava/lang/reflect/Method;->setAccessible(Z)V
  :L1
    goto :L3
  :L2
    move-exception v1
  .line 109
    const-string v2, "GhostViewApi21"
    const-string v3, "Failed to retrieve addGhost method"
    invoke-static { v2, v3, v1 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L3
  .line 111
    sput-boolean v0, Landroidx/transition/GhostViewPlatform;->sAddGhostMethodFetched:Z
  :L4
    return-void
.end method

.method private static fetchGhostViewClass()V
  .catch Ljava/lang/ClassNotFoundException; { :L0 .. :L1 } :L2
  .registers 3
  .line 91
    sget-boolean v0, Landroidx/transition/GhostViewPlatform;->sGhostViewClassFetched:Z
    if-nez v0, :L4
  :L0
  .line 93
    const-string v0, "android.view.GhostView"
    invoke-static { v0 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v0
    sput-object v0, Landroidx/transition/GhostViewPlatform;->sGhostViewClass:Ljava/lang/Class;
  :L1
    goto :L3
  :L2
    move-exception v0
  .line 95
    const-string v1, "GhostViewApi21"
    const-string v2, "Failed to retrieve GhostView class"
    invoke-static { v1, v2, v0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L3
    const/4 v0, 1
  .line 97
    sput-boolean v0, Landroidx/transition/GhostViewPlatform;->sGhostViewClassFetched:Z
  :L4
    return-void
.end method

.method private static fetchRemoveGhostMethod()V
  .catch Ljava/lang/NoSuchMethodException; { :L0 .. :L1 } :L2
  .registers 6
  .line 116
    sget-boolean v0, Landroidx/transition/GhostViewPlatform;->sRemoveGhostMethodFetched:Z
    if-nez v0, :L4
    const/4 v0, 1
  :L0
  .line 118
    invoke-static { }, Landroidx/transition/GhostViewPlatform;->fetchGhostViewClass()V
  .line 119
    sget-object v1, Landroidx/transition/GhostViewPlatform;->sGhostViewClass:Ljava/lang/Class;
    const-string v2, "removeGhost"
    new-array v3, v0, [Ljava/lang/Class;
    const-class v4, Landroid/view/View;
    const/4 v5, 0
    aput-object v4, v3, v5
    invoke-virtual { v1, v2, v3 }, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
    sput-object v1, Landroidx/transition/GhostViewPlatform;->sRemoveGhostMethod:Ljava/lang/reflect/Method;
  .line 120
    invoke-virtual { v1, v0 }, Ljava/lang/reflect/Method;->setAccessible(Z)V
  :L1
    goto :L3
  :L2
    move-exception v1
  .line 122
    const-string v2, "GhostViewApi21"
    const-string v3, "Failed to retrieve removeGhost method"
    invoke-static { v2, v3, v1 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L3
  .line 124
    sput-boolean v0, Landroidx/transition/GhostViewPlatform;->sRemoveGhostMethodFetched:Z
  :L4
    return-void
.end method

.method static removeGhost(Landroid/view/View;)V
  .catch Ljava/lang/IllegalAccessException; { :L0 .. :L1 } :L3
  .catch Ljava/lang/reflect/InvocationTargetException; { :L0 .. :L1 } :L2
  .registers 3
  .line 61
    invoke-static { }, Landroidx/transition/GhostViewPlatform;->fetchRemoveGhostMethod()V
  .line 62
    sget-object v0, Landroidx/transition/GhostViewPlatform;->sRemoveGhostMethod:Ljava/lang/reflect/Method;
    if-eqz v0, :L3
  :L0
  .line 64
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    const/4 v1, 0
    invoke-virtual { v0, v1, p0 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    return-void
  :L2
    move-exception p0
  .line 68
    new-instance v0, Ljava/lang/RuntimeException;
    invoke-virtual { p0 }, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V
    throw v0
  :L3
    return-void
.end method

.method public reserveEndViewTransition(Landroid/view/ViewGroup;Landroid/view/View;)V
  .registers 3
    return-void
.end method

.method public setVisibility(I)V
  .registers 3
  .line 82
    iget-object v0, p0, Landroidx/transition/GhostViewPlatform;->mGhostView:Landroid/view/View;
    invoke-virtual { v0, p1 }, Landroid/view/View;->setVisibility(I)V
    return-void
.end method
