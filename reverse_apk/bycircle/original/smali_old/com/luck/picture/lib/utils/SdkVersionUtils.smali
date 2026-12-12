.class public Lcom/luck/picture/lib/utils/SdkVersionUtils;
.super Ljava/lang/Object;
.source "SdkVersionUtils.java"

.method public constructor <init>()V
  .registers 1
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static isMaxN()Z
  .registers 1
    const/4 v0, 1
    return v0
.end method

.method public static isMinM()Z
  .registers 1
    const/4 v0, 0
    return v0
.end method

.method public static isN()Z
  .registers 1
    const/4 v0, 0
    return v0
.end method

.method public static isO()Z
  .registers 1
    const/4 v0, 1
    return v0
.end method

.method public static isP()Z
  .registers 2
  .line 46
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 28
    if-lt v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public static isQ()Z
  .registers 2
  .line 53
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    if-lt v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public static isR()Z
  .registers 2
  .line 60
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 30
    if-lt v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public static isTIRAMISU()Z
  .registers 2
  .line 67
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 33
    if-lt v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public static isUPSIDE_DOWN_CAKE()Z
  .registers 2
  .line 74
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 34
    if-lt v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method
