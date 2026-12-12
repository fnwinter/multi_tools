.class public final Lcom/clj/fastble/utils/BleLog;
.super Ljava/lang/Object;
.source "BleLog.java"

.field private final static defaultTag:Ljava/lang/String; = "FastBle"

.field public static isPrint:Z = true

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 6
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static d(Ljava/lang/String;)V
  .registers 2
  .line 12
    sget-boolean v0, Lcom/clj/fastble/utils/BleLog;->isPrint:Z
    if-eqz v0, :L0
    if-eqz p0, :L0
  .line 13
    const-string v0, "FastBle"
    invoke-static { v0, p0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method public static e(Ljava/lang/String;)V
  .registers 2
  .line 27
    sget-boolean v0, Lcom/clj/fastble/utils/BleLog;->isPrint:Z
    if-eqz v0, :L0
    if-eqz p0, :L0
  .line 28
    const-string v0, "FastBle"
    invoke-static { v0, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method public static i(Ljava/lang/String;)V
  .registers 2
  .line 17
    sget-boolean v0, Lcom/clj/fastble/utils/BleLog;->isPrint:Z
    if-eqz v0, :L0
    if-eqz p0, :L0
  .line 18
    const-string v0, "FastBle"
    invoke-static { v0, p0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method public static w(Ljava/lang/String;)V
  .registers 2
  .line 22
    sget-boolean v0, Lcom/clj/fastble/utils/BleLog;->isPrint:Z
    if-eqz v0, :L0
    if-eqz p0, :L0
  .line 23
    const-string v0, "FastBle"
    invoke-static { v0, p0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method
