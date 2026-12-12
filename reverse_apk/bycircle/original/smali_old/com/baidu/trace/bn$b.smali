.class final Lcom/baidu/trace/bn$b;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/bn;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "b"
.end annotation

.field private synthetic a:Lcom/baidu/trace/bn;

.method private constructor <init>(Lcom/baidu/trace/bn;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/baidu/trace/bn;Lcom/baidu/trace/bn$b-IA;)V
  .registers 3
    invoke-direct { p0, p1 }, Lcom/baidu/trace/bn$b;-><init>(Lcom/baidu/trace/bn;)V
    return-void
.end method

.method public final run()V
  .registers 7
    sget-boolean v0, Lcom/baidu/trace/bn;->d:Z
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v0 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fgett(Lcom/baidu/trace/bn;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { }, Lcom/baidu/trace/bn;->\u002d$$Nest$sfgetn()Landroid/os/Handler;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/trace/bn;->a(Landroid/os/Handler;)V
  :L0
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    iget-object v0, v0, Lcom/baidu/trace/bn;->a:Lcom/baidu/trace/az;
    if-eqz v0, :L1
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iget-object v2, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v2 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fgetu(Lcom/baidu/trace/bn;)J
    move-result-wide v2
    sub-long/2addr v0, v2
    sget v2, Lcom/baidu/trace/az;->b:I
    int-to-long v2, v2
    cmp-long v0, v0, v2
    if-ltz v0, :L1
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v1
    invoke-static { v0, v1, v2 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fputu(Lcom/baidu/trace/bn;J)V
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    iget-object v0, v0, Lcom/baidu/trace/bn;->a:Lcom/baidu/trace/az;
    invoke-virtual { v0 }, Lcom/baidu/trace/az;->a()V
  :L1
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v0 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fgets(Lcom/baidu/trace/bn;)Z
    move-result v0
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L10
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v0 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fgeto(Lcom/baidu/trace/bn;)I
    move-result v3
    add-int/2addr v3, v1
    invoke-static { v0, v3 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fputo(Lcom/baidu/trace/bn;I)V
    sget-object v0, Lcom/baidu/trace/bn;->c:Ljava/util/Deque;
    if-eqz v0, :L2
    sget-object v0, Lcom/baidu/trace/bn;->c:Ljava/util/Deque;
    invoke-interface { v0 }, Ljava/util/Deque;->size()I
    move-result v0
    goto :L3
  :L2
    move v0, v2
  :L3
    if-lez v0, :L5
    iget-object v3, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v3 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fgeto(Lcom/baidu/trace/bn;)I
    move-result v3
    sget v4, Lcom/baidu/trace/az;->b:I
    mul-int/2addr v3, v4
    const v4, 60000
    if-eq v4, v3, :L4
    sget v3, Lcom/baidu/trace/az;->b:I
    div-int/2addr v4, v3
    if-lt v0, v4, :L6
  :L4
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v0, v2 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fputo(Lcom/baidu/trace/bn;I)V
    invoke-static { v2 }, Lcom/baidu/trace/bn;->a(Z)V
    invoke-static { v2 }, Lcom/baidu/trace/as;->a(Z)V
    sput-boolean v1, Lcom/baidu/trace/bn;->g:Z
    sput-boolean v1, Lcom/baidu/trace/bn;->h:Z
    goto :L6
  :L5
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v0, v2 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fputo(Lcom/baidu/trace/bn;I)V
  :L6
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v0 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fgetp(Lcom/baidu/trace/bn;)J
    move-result-wide v0
    const-wide/16 v2, 0
    cmp-long v0, v2, v0
    if-nez v0, :L7
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result v1
    int-to-long v1, v1
    invoke-static { v0, v1, v2 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fputp(Lcom/baidu/trace/bn;J)V
  :L7
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result v0
    int-to-long v0, v0
    iget-object v2, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v2 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fgetp(Lcom/baidu/trace/bn;)J
    move-result-wide v2
    sub-long/2addr v0, v2
    const-wide/16 v2, 900
    cmp-long v0, v0, v2
    if-ltz v0, :L8
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v0 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fgetj(Lcom/baidu/trace/bn;)Landroid/content/Context;
    move-result-object v0
    if-eqz v0, :L8
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result v1
    int-to-long v1, v1
    invoke-static { v0, v1, v2 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fputp(Lcom/baidu/trace/bn;J)V
    new-instance v0, Landroid/content/Intent;
    const-string v1, "com.baidu.trace.action.SOCKET_RECONNECT"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v1 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fgetj(Lcom/baidu/trace/bn;)Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
  :L8
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v0 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fgetl(Lcom/baidu/trace/bn;)Lcom/baidu/trace/bn$a;
    move-result-object v0
    if-eqz v0, :L9
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v0 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fgetl(Lcom/baidu/trace/bn;)Lcom/baidu/trace/bn$a;
    move-result-object v0
    sget v1, Lcom/baidu/trace/bn;->b:I
    int-to-long v1, v1
    invoke-virtual { v0, p0, v1, v2 }, Lcom/baidu/trace/bn$a;->postDelayed(Ljava/lang/Runnable;J)Z
  :L9
    return-void
  :L10
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v0 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fgett(Lcom/baidu/trace/bn;)Z
    move-result v0
    if-eqz v0, :L20
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v0, v2 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fputo(Lcom/baidu/trace/bn;I)V
    invoke-static { v1 }, Lcom/baidu/trace/bn;->a(Z)V
    invoke-static { }, Lcom/baidu/trace/bn;->e()I
    move-result v0
    sget v1, Lcom/baidu/trace/bn;->b:I
    sget-boolean v2, Lcom/baidu/trace/bn;->g:Z
    if-nez v2, :L11
    sget-boolean v2, Lcom/baidu/trace/bn;->d:Z
    if-nez v2, :L12
    sget-boolean v2, Lcom/baidu/trace/bn;->h:Z
    if-eqz v2, :L12
  :L11
    const/16 v1, 2000
  :L12
    sget v2, Lcom/baidu/trace/bn;->i:I
    sget v3, Lcom/baidu/trace/az;->b:I
    div-int/2addr v2, v3
    if-ge v0, v2, :L17
    sget-boolean v2, Lcom/baidu/trace/bn;->d:Z
    if-nez v2, :L13
    sget-boolean v2, Lcom/baidu/trace/bn;->h:Z
    if-eqz v2, :L13
    goto :L17
  :L13
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    iget-object v4, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v4 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fgetv(Lcom/baidu/trace/bn;)J
    move-result-wide v4
    sub-long/2addr v2, v4
    sget v4, Lcom/baidu/trace/bn;->i:I
    int-to-long v4, v4
    cmp-long v2, v2, v4
    if-ltz v2, :L15
    iget-object v2, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v3
    invoke-static { v2, v3, v4 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fputv(Lcom/baidu/trace/bn;J)V
    if-lez v0, :L14
    invoke-static { }, Lcom/baidu/trace/bn;->\u002d$$Nest$smg()Z
    move-result v0
    if-nez v0, :L19
    goto :L16
  :L14
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v0 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fgetw(Lcom/baidu/trace/bn;)J
    move-result-wide v4
    sub-long/2addr v2, v4
    sget-byte v0, Lcom/baidu/trace/ab;->p:B
    mul-int/lit16 v0, v0, 1000
    int-to-long v4, v0
    cmp-long v0, v2, v4
    if-ltz v0, :L19
    goto :L16
  :L15
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v0 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fgetw(Lcom/baidu/trace/bn;)J
    move-result-wide v4
    sub-long/2addr v2, v4
    sget-byte v0, Lcom/baidu/trace/ab;->p:B
    mul-int/lit16 v0, v0, 1000
    int-to-long v4, v0
    cmp-long v0, v2, v4
    if-ltz v0, :L19
  :L16
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    invoke-static { v0, v2, v3 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fputw(Lcom/baidu/trace/bn;J)V
    invoke-static { }, Lcom/baidu/trace/bn;->\u002d$$Nest$smf()V
    goto :L19
  :L17
    invoke-static { }, Lcom/baidu/trace/bn;->\u002d$$Nest$smg()Z
    move-result v0
    if-nez v0, :L18
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v0 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fgetw(Lcom/baidu/trace/bn;)J
    move-result-wide v4
    sub-long/2addr v2, v4
    sget-byte v0, Lcom/baidu/trace/ab;->p:B
    mul-int/lit16 v0, v0, 1000
    int-to-long v4, v0
    cmp-long v0, v2, v4
    if-ltz v0, :L18
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    invoke-static { v0, v2, v3 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fputw(Lcom/baidu/trace/bn;J)V
    invoke-static { }, Lcom/baidu/trace/bn;->\u002d$$Nest$smf()V
  :L18
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    invoke-static { v0, v2, v3 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fputv(Lcom/baidu/trace/bn;J)V
  :L19
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v0 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fgetl(Lcom/baidu/trace/bn;)Lcom/baidu/trace/bn$a;
    move-result-object v0
    int-to-long v1, v1
    invoke-virtual { v0, p0, v1, v2 }, Lcom/baidu/trace/bn$a;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
  :L20
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    iget-boolean v0, v0, Lcom/baidu/trace/bn;->e:Z
    if-eqz v0, :L29
    invoke-static { v1 }, Lcom/baidu/trace/bn;->a(Z)V
    invoke-static { }, Lcom/baidu/trace/bn;->e()I
    move-result v0
    const/16 v1, 141
    if-gtz v0, :L23
    sget-boolean v3, Lcom/baidu/trace/bn;->h:Z
    if-eqz v3, :L21
    goto :L23
  :L21
    const/16 v0, 12
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result v2
    invoke-static { v0, v2 }, Lcom/baidu/trace/bg;->a(SI)[B
    move-result-object v0
    if-eqz v0, :L22
    iget-object v2, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v2 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fgetj(Lcom/baidu/trace/bn;)Landroid/content/Context;
    move-result-object v2
    invoke-static { v2 }, Lcom/baidu/trace/a/d;->a(Landroid/content/Context;)Z
    move-result v2
    if-eqz v2, :L22
    invoke-static { }, Lcom/baidu/trace/a/a;->d()Z
    move-result v2
    if-eqz v2, :L22
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result v1
    sput v1, Lcom/baidu/trace/bn;->f:I
    invoke-static { }, Lcom/baidu/trace/bn;->\u002d$$Nest$sfgetn()Landroid/os/Handler;
    move-result-object v1
    invoke-static { v1 }, Lcom/baidu/trace/bi;->a(Landroid/os/Handler;)V
    invoke-static { }, Lcom/baidu/trace/bn;->\u002d$$Nest$sfgetn()Landroid/os/Handler;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/baidu/trace/a/a;->a([BLandroid/os/Handler;)V
    return-void
  :L22
    invoke-static { }, Lcom/baidu/trace/bn;->\u002d$$Nest$sfgetn()Landroid/os/Handler;
    move-result-object v0
    if-eqz v0, :L29
    invoke-static { }, Lcom/baidu/trace/bn;->\u002d$$Nest$sfgetn()Landroid/os/Handler;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v0
    iput v1, v0, Landroid/os/Message;->arg1:I
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
    goto :L29
  :L23
    iget-object v3, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v3 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fgetj(Lcom/baidu/trace/bn;)Landroid/content/Context;
    move-result-object v3
    invoke-static { v3 }, Lcom/baidu/trace/a/d;->a(Landroid/content/Context;)Z
    move-result v3
    if-eqz v3, :L25
    invoke-static { }, Lcom/baidu/trace/a/a;->d()Z
    move-result v3
    if-eqz v3, :L25
    invoke-static { }, Lcom/baidu/trace/bn;->\u002d$$Nest$smg()Z
    move-result v0
    if-nez v0, :L24
    invoke-static { }, Lcom/baidu/trace/bn;->\u002d$$Nest$smf()V
  :L24
    iget-object v0, p0, Lcom/baidu/trace/bn$b;->a:Lcom/baidu/trace/bn;
    invoke-static { v0 }, Lcom/baidu/trace/bn;->\u002d$$Nest$fgetl(Lcom/baidu/trace/bn;)Lcom/baidu/trace/bn$a;
    move-result-object v0
    const-wide/16 v1, 2000
    invoke-virtual { v0, p0, v1, v2 }, Lcom/baidu/trace/bn$a;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
  :L25
    invoke-static { v2 }, Lcom/baidu/trace/as;->a(Z)V
    invoke-static { }, Lcom/baidu/trace/bn;->\u002d$$Nest$sfgetn()Landroid/os/Handler;
    move-result-object v2
    if-eqz v2, :L29
    invoke-static { }, Lcom/baidu/trace/bn;->\u002d$$Nest$sfgetn()Landroid/os/Handler;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v2
    if-gtz v0, :L27
    sget-boolean v0, Lcom/baidu/trace/bn;->h:Z
    if-eqz v0, :L26
    goto :L27
  :L26
    iput v1, v2, Landroid/os/Message;->arg1:I
    goto :L28
  :L27
    const/16 v0, 143
    iput v0, v2, Landroid/os/Message;->arg1:I
  :L28
    invoke-virtual { v2 }, Landroid/os/Message;->sendToTarget()V
  :L29
    return-void
.end method
