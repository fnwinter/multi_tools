.class abstract Lcom/google/gson/internal/ReflectionAccessFilterHelper$AccessChecker;
.super Ljava/lang/Object;
.source "ReflectionAccessFilterHelper.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/internal/ReflectionAccessFilterHelper;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1034
  name = "AccessChecker"
.end annotation

.field public final static INSTANCE:Lcom/google/gson/internal/ReflectionAccessFilterHelper$AccessChecker;

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchMethodException; { :L0 .. :L1 } :L2
  .registers 5
  .line 86
    invoke-static { }, Lcom/google/gson/internal/JavaVersion;->isJava9OrLater()Z
    move-result v0
    if-eqz v0, :L2
  :L0
  .line 88
    const-class v0, Ljava/lang/reflect/AccessibleObject;
    const-string v1, "canAccess"
    const/4 v2, 1
    new-array v2, v2, [Ljava/lang/Class;
    const-class v3, Ljava/lang/Object;
    const/4 v4, 0
    aput-object v3, v2, v4
  .line 89
    invoke-virtual { v0, v1, v2 }, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
  .line 90
    new-instance v1, Lcom/google/gson/internal/ReflectionAccessFilterHelper$AccessChecker$1;
    invoke-direct { v1, v0 }, Lcom/google/gson/internal/ReflectionAccessFilterHelper$AccessChecker$1;-><init>(Ljava/lang/reflect/Method;)V
  :L1
    goto :L3
  :L2
    const/4 v1, 0
  :L3
    if-nez v1, :L4
  .line 107
    new-instance v1, Lcom/google/gson/internal/ReflectionAccessFilterHelper$AccessChecker$2;
    invoke-direct { v1 }, Lcom/google/gson/internal/ReflectionAccessFilterHelper$AccessChecker$2;-><init>()V
  :L4
  .line 116
    sput-object v1, Lcom/google/gson/internal/ReflectionAccessFilterHelper$AccessChecker;->INSTANCE:Lcom/google/gson/internal/ReflectionAccessFilterHelper$AccessChecker;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 80
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/gson/internal/ReflectionAccessFilterHelper$1;)V
  .registers 2
  .line 80
    invoke-direct { p0 }, Lcom/google/gson/internal/ReflectionAccessFilterHelper$AccessChecker;-><init>()V
    return-void
.end method

.method public abstract canAccess(Ljava/lang/reflect/AccessibleObject;Ljava/lang/Object;)Z
.end method
