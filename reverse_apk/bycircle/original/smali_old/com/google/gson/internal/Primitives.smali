.class public final Lcom/google/gson/internal/Primitives;
.super Ljava/lang/Object;
.source "Primitives.java"

.method private constructor <init>()V
  .registers 1
  .line 28
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static isPrimitive(Ljava/lang/reflect/Type;)Z
  .registers 2
  .line 32
    instance-of v0, p0, Ljava/lang/Class;
    if-eqz v0, :L0
    check-cast p0, Ljava/lang/Class;
    invoke-virtual { p0 }, Ljava/lang/Class;->isPrimitive()Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static isWrapperType(Ljava/lang/reflect/Type;)Z
  .registers 2
  .line 42
    const-class v0, Ljava/lang/Integer;
    if-eq p0, v0, :L1
    const-class v0, Ljava/lang/Float;
    if-eq p0, v0, :L1
    const-class v0, Ljava/lang/Byte;
    if-eq p0, v0, :L1
    const-class v0, Ljava/lang/Double;
    if-eq p0, v0, :L1
    const-class v0, Ljava/lang/Long;
    if-eq p0, v0, :L1
    const-class v0, Ljava/lang/Character;
    if-eq p0, v0, :L1
    const-class v0, Ljava/lang/Boolean;
    if-eq p0, v0, :L1
    const-class v0, Ljava/lang/Short;
    if-eq p0, v0, :L1
    const-class v0, Ljava/lang/Void;
    if-ne p0, v0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method public static unwrap(Ljava/lang/Class;)Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TT;>;)",
      "Ljava/lang/Class<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 89
    const-class v0, Ljava/lang/Integer;
    if-ne p0, v0, :L0
    sget-object p0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    return-object p0
  :L0
  .line 90
    const-class v0, Ljava/lang/Float;
    if-ne p0, v0, :L1
    sget-object p0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;
    return-object p0
  :L1
  .line 91
    const-class v0, Ljava/lang/Byte;
    if-ne p0, v0, :L2
    sget-object p0, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;
    return-object p0
  :L2
  .line 92
    const-class v0, Ljava/lang/Double;
    if-ne p0, v0, :L3
    sget-object p0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;
    return-object p0
  :L3
  .line 93
    const-class v0, Ljava/lang/Long;
    if-ne p0, v0, :L4
    sget-object p0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;
    return-object p0
  :L4
  .line 94
    const-class v0, Ljava/lang/Character;
    if-ne p0, v0, :L5
    sget-object p0, Ljava/lang/Character;->TYPE:Ljava/lang/Class;
    return-object p0
  :L5
  .line 95
    const-class v0, Ljava/lang/Boolean;
    if-ne p0, v0, :L6
    sget-object p0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    return-object p0
  :L6
  .line 96
    const-class v0, Ljava/lang/Short;
    if-ne p0, v0, :L7
    sget-object p0, Ljava/lang/Short;->TYPE:Ljava/lang/Class;
    return-object p0
  :L7
  .line 97
    const-class v0, Ljava/lang/Void;
    if-ne p0, v0, :L8
    sget-object p0, Ljava/lang/Void;->TYPE:Ljava/lang/Class;
  :L8
    return-object p0
.end method

.method public static wrap(Ljava/lang/Class;)Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TT;>;)",
      "Ljava/lang/Class<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 65
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    if-ne p0, v0, :L0
    const-class p0, Ljava/lang/Integer;
    return-object p0
  :L0
  .line 66
    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;
    if-ne p0, v0, :L1
    const-class p0, Ljava/lang/Float;
    return-object p0
  :L1
  .line 67
    sget-object v0, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;
    if-ne p0, v0, :L2
    const-class p0, Ljava/lang/Byte;
    return-object p0
  :L2
  .line 68
    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;
    if-ne p0, v0, :L3
    const-class p0, Ljava/lang/Double;
    return-object p0
  :L3
  .line 69
    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;
    if-ne p0, v0, :L4
    const-class p0, Ljava/lang/Long;
    return-object p0
  :L4
  .line 70
    sget-object v0, Ljava/lang/Character;->TYPE:Ljava/lang/Class;
    if-ne p0, v0, :L5
    const-class p0, Ljava/lang/Character;
    return-object p0
  :L5
  .line 71
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    if-ne p0, v0, :L6
    const-class p0, Ljava/lang/Boolean;
    return-object p0
  :L6
  .line 72
    sget-object v0, Ljava/lang/Short;->TYPE:Ljava/lang/Class;
    if-ne p0, v0, :L7
    const-class p0, Ljava/lang/Short;
    return-object p0
  :L7
  .line 73
    sget-object v0, Ljava/lang/Void;->TYPE:Ljava/lang/Class;
    if-ne p0, v0, :L8
    const-class p0, Ljava/lang/Void;
  :L8
    return-object p0
.end method
