.class Lcom/google/android/material/color/DynamicColors$2;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/color/DynamicColors$DeviceSupportCondition;
.source "DynamicColors.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/color/DynamicColors;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field private version:Ljava/lang/Long;

.method constructor <init>()V
  .registers 1
  .line 60
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public isSupported()Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 8
  .line 65
    iget-object v0, p0, Lcom/google/android/material/color/DynamicColors$2;->version:Ljava/lang/Long;
    const/4 v1, 0
    const/4 v2, 1
    if-nez v0, :L3
  :L0
  .line 67
    const-class v0, Landroid/os/Build;
    const-string v3, "getLong"
    new-array v4, v2, [Ljava/lang/Class;
    const-class v5, Ljava/lang/String;
    aput-object v5, v4, v1
    invoke-virtual { v0, v3, v4 }, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
  .line 68
    invoke-virtual { v0, v2 }, Ljava/lang/reflect/Method;->setAccessible(Z)V
  .line 69
    const-string v3, "ro.build.version.oneui"
    filled-new-array { v3 }, [Ljava/lang/Object;
    move-result-object v3
    const/4 v4, 0
    invoke-virtual { v0, v4, v3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Long;
    invoke-virtual { v0 }, Ljava/lang/Long;->longValue()J
    move-result-wide v3
    invoke-static { v3, v4 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/color/DynamicColors$2;->version:Ljava/lang/Long;
  :L1
    goto :L3
  :L2
    const-wide/16 v3, -1
  .line 71
    invoke-static { v3, v4 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/color/DynamicColors$2;->version:Ljava/lang/Long;
  :L3
  .line 74
    iget-object v0, p0, Lcom/google/android/material/color/DynamicColors$2;->version:Ljava/lang/Long;
    invoke-virtual { v0 }, Ljava/lang/Long;->longValue()J
    move-result-wide v3
    const-wide/32 v5, 40100
    cmp-long v0, v3, v5
    if-ltz v0, :L4
    move v1, v2
  :L4
    return v1
.end method
