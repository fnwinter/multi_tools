.class Lcom/google/android/material/snackbar/SnackbarManager;
.super Ljava/lang/Object;
.source "SnackbarManager.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/snackbar/SnackbarManager$Callback;,
    Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
  }
.end annotation

.field private final static LONG_DURATION_MS:I = 2750

.field final static MSG_TIMEOUT:I = 0

.field private final static SHORT_DURATION_MS:I = 1500

.field private static snackbarManager:Lcom/google/android/material/snackbar/SnackbarManager;

.field private currentSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;

.field private final handler:Landroid/os/Handler;

.field private final lock:Ljava/lang/Object;

.field private nextSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;

.method private constructor <init>()V
  .registers 4
  .line 49
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 50
    new-instance v0, Ljava/lang/Object;
    invoke-direct { v0 }, Ljava/lang/Object;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/snackbar/SnackbarManager;->lock:Ljava/lang/Object;
  .line 51
    new-instance v0, Landroid/os/Handler;
  .line 53
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    new-instance v2, Lcom/google/android/material/snackbar/SnackbarManager$1;
    invoke-direct { v2, p0 }, Lcom/google/android/material/snackbar/SnackbarManager$1;-><init>(Lcom/google/android/material/snackbar/SnackbarManager;)V
    invoke-direct { v0, v1, v2 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V
    iput-object v0, p0, Lcom/google/android/material/snackbar/SnackbarManager;->handler:Landroid/os/Handler;
    return-void
.end method

.method private cancelSnackbarLocked(Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;I)Z
  .registers 5
  .line 205
    iget-object v0, p1, Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;->callback:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/snackbar/SnackbarManager$Callback;
    if-eqz v0, :L0
  .line 208
    iget-object v1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->handler:Landroid/os/Handler;
    invoke-virtual { v1, p1 }, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V
  .line 209
    invoke-interface { v0, p2 }, Lcom/google/android/material/snackbar/SnackbarManager$Callback;->dismiss(I)V
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method static getInstance()Lcom/google/android/material/snackbar/SnackbarManager;
  .registers 1
  .line 37
    sget-object v0, Lcom/google/android/material/snackbar/SnackbarManager;->snackbarManager:Lcom/google/android/material/snackbar/SnackbarManager;
    if-nez v0, :L0
  .line 38
    new-instance v0, Lcom/google/android/material/snackbar/SnackbarManager;
    invoke-direct { v0 }, Lcom/google/android/material/snackbar/SnackbarManager;-><init>()V
    sput-object v0, Lcom/google/android/material/snackbar/SnackbarManager;->snackbarManager:Lcom/google/android/material/snackbar/SnackbarManager;
  :L0
  .line 40
    sget-object v0, Lcom/google/android/material/snackbar/SnackbarManager;->snackbarManager:Lcom/google/android/material/snackbar/SnackbarManager;
    return-object v0
.end method

.method private isCurrentSnackbarLocked(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)Z
  .registers 3
  .line 216
    iget-object v0, p0, Lcom/google/android/material/snackbar/SnackbarManager;->currentSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    if-eqz v0, :L0
    invoke-virtual { v0, p1 }, Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;->isSnackbar(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method private isNextSnackbarLocked(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)Z
  .registers 3
  .line 220
    iget-object v0, p0, Lcom/google/android/material/snackbar/SnackbarManager;->nextSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    if-eqz v0, :L0
    invoke-virtual { v0, p1 }, Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;->isSnackbar(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method private scheduleTimeoutLocked(Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;)V
  .registers 6
  .line 224
    iget v0, p1, Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;->duration:I
    const/4 v1, -2
    if-ne v0, v1, :L0
    return-void
  :L0
  .line 230
    iget v0, p1, Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;->duration:I
    if-lez v0, :L1
  .line 231
    iget v0, p1, Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;->duration:I
    goto :L3
  :L1
  .line 232
    iget v0, p1, Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;->duration:I
    const/4 v1, -1
    if-ne v0, v1, :L2
    const/16 v0, 1500
    goto :L3
  :L2
    const/16 v0, 2750
  :L3
  .line 235
    iget-object v1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->handler:Landroid/os/Handler;
    invoke-virtual { v1, p1 }, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V
  .line 236
    iget-object v1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->handler:Landroid/os/Handler;
    const/4 v2, 0
    invoke-static { v1, v2, p1 }, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;
    move-result-object p1
    int-to-long v2, v0
    invoke-virtual { v1, p1, v2, v3 }, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
    return-void
.end method

.method private showNextSnackbarLocked()V
  .registers 3
  .line 190
    iget-object v0, p0, Lcom/google/android/material/snackbar/SnackbarManager;->nextSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    if-eqz v0, :L1
  .line 191
    iput-object v0, p0, Lcom/google/android/material/snackbar/SnackbarManager;->currentSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    const/4 v1, 0
  .line 192
    iput-object v1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->nextSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
  .line 194
    iget-object v0, v0, Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;->callback:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/snackbar/SnackbarManager$Callback;
    if-eqz v0, :L0
  .line 196
    invoke-interface { v0 }, Lcom/google/android/material/snackbar/SnackbarManager$Callback;->show()V
    goto :L1
  :L0
  .line 199
    iput-object v1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->currentSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
  :L1
    return-void
.end method

.method public dismiss(Lcom/google/android/material/snackbar/SnackbarManager$Callback;I)V
  .catchall { :L0 .. :L4 } :L3
  .registers 5
  .line 107
    iget-object v0, p0, Lcom/google/android/material/snackbar/SnackbarManager;->lock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 108
    invoke-direct { p0, p1 }, Lcom/google/android/material/snackbar/SnackbarManager;->isCurrentSnackbarLocked(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)Z
    move-result v1
    if-eqz v1, :L1
  .line 109
    iget-object p1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->currentSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/snackbar/SnackbarManager;->cancelSnackbarLocked(Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;I)Z
    goto :L2
  :L1
  .line 110
    invoke-direct { p0, p1 }, Lcom/google/android/material/snackbar/SnackbarManager;->isNextSnackbarLocked(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)Z
    move-result p1
    if-eqz p1, :L2
  .line 111
    iget-object p1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->nextSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/snackbar/SnackbarManager;->cancelSnackbarLocked(Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;I)Z
  :L2
  .line 113
    monitor-exit v0
    return-void
  :L3
    move-exception p1
    monitor-exit v0
  :L4
    throw p1
.end method

.method handleTimeout(Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;)V
  .catchall { :L0 .. :L4 } :L3
  .registers 4
  .line 240
    iget-object v0, p0, Lcom/google/android/material/snackbar/SnackbarManager;->lock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 241
    iget-object v1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->currentSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    if-eq v1, p1, :L1
    iget-object v1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->nextSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    if-ne v1, p1, :L2
  :L1
    const/4 v1, 2
  .line 242
    invoke-direct { p0, p1, v1 }, Lcom/google/android/material/snackbar/SnackbarManager;->cancelSnackbarLocked(Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;I)Z
  :L2
  .line 244
    monitor-exit v0
    return-void
  :L3
    move-exception p1
    monitor-exit v0
  :L4
    throw p1
.end method

.method public isCurrent(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)Z
  .catchall { :L0 .. :L2 } :L1
  .registers 3
  .line 163
    iget-object v0, p0, Lcom/google/android/material/snackbar/SnackbarManager;->lock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 164
    invoke-direct { p0, p1 }, Lcom/google/android/material/snackbar/SnackbarManager;->isCurrentSnackbarLocked(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)Z
    move-result p1
    monitor-exit v0
    return p1
  :L1
    move-exception p1
  .line 165
    monitor-exit v0
  :L2
    throw p1
.end method

.method public isCurrentOrNext(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)Z
  .catchall { :L0 .. :L5 } :L4
  .registers 4
  .line 169
    iget-object v0, p0, Lcom/google/android/material/snackbar/SnackbarManager;->lock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 170
    invoke-direct { p0, p1 }, Lcom/google/android/material/snackbar/SnackbarManager;->isCurrentSnackbarLocked(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)Z
    move-result v1
    if-nez v1, :L2
    invoke-direct { p0, p1 }, Lcom/google/android/material/snackbar/SnackbarManager;->isNextSnackbarLocked(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)Z
    move-result p1
    if-eqz p1, :L1
    goto :L2
  :L1
    const/4 p1, 0
    goto :L3
  :L2
    const/4 p1, 1
  :L3
    monitor-exit v0
    return p1
  :L4
    move-exception p1
  .line 171
    monitor-exit v0
  :L5
    throw p1
.end method

.method public onDismissed(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)V
  .catchall { :L0 .. :L3 } :L2
  .registers 3
  .line 121
    iget-object v0, p0, Lcom/google/android/material/snackbar/SnackbarManager;->lock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 122
    invoke-direct { p0, p1 }, Lcom/google/android/material/snackbar/SnackbarManager;->isCurrentSnackbarLocked(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)Z
    move-result p1
    if-eqz p1, :L1
    const/4 p1, 0
  .line 124
    iput-object p1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->currentSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
  .line 125
    iget-object p1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->nextSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    if-eqz p1, :L1
  .line 126
    invoke-direct { p0 }, Lcom/google/android/material/snackbar/SnackbarManager;->showNextSnackbarLocked()V
  :L1
  .line 129
    monitor-exit v0
    return-void
  :L2
    move-exception p1
    monitor-exit v0
  :L3
    throw p1
.end method

.method public onShown(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)V
  .catchall { :L0 .. :L3 } :L2
  .registers 3
  .line 137
    iget-object v0, p0, Lcom/google/android/material/snackbar/SnackbarManager;->lock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 138
    invoke-direct { p0, p1 }, Lcom/google/android/material/snackbar/SnackbarManager;->isCurrentSnackbarLocked(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)Z
    move-result p1
    if-eqz p1, :L1
  .line 139
    iget-object p1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->currentSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    invoke-direct { p0, p1 }, Lcom/google/android/material/snackbar/SnackbarManager;->scheduleTimeoutLocked(Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;)V
  :L1
  .line 141
    monitor-exit v0
    return-void
  :L2
    move-exception p1
    monitor-exit v0
  :L3
    throw p1
.end method

.method public pauseTimeout(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)V
  .catchall { :L0 .. :L3 } :L2
  .registers 4
  .line 145
    iget-object v0, p0, Lcom/google/android/material/snackbar/SnackbarManager;->lock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 146
    invoke-direct { p0, p1 }, Lcom/google/android/material/snackbar/SnackbarManager;->isCurrentSnackbarLocked(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)Z
    move-result p1
    if-eqz p1, :L1
    iget-object p1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->currentSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    iget-boolean p1, p1, Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;->paused:Z
    if-nez p1, :L1
  .line 147
    iget-object p1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->currentSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    const/4 v1, 1
    iput-boolean v1, p1, Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;->paused:Z
  .line 148
    iget-object p1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->handler:Landroid/os/Handler;
    iget-object v1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->currentSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    invoke-virtual { p1, v1 }, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V
  :L1
  .line 150
    monitor-exit v0
    return-void
  :L2
    move-exception p1
    monitor-exit v0
  :L3
    throw p1
.end method

.method public restoreTimeoutIfPaused(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)V
  .catchall { :L0 .. :L3 } :L2
  .registers 4
  .line 154
    iget-object v0, p0, Lcom/google/android/material/snackbar/SnackbarManager;->lock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 155
    invoke-direct { p0, p1 }, Lcom/google/android/material/snackbar/SnackbarManager;->isCurrentSnackbarLocked(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)Z
    move-result p1
    if-eqz p1, :L1
    iget-object p1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->currentSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    iget-boolean p1, p1, Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;->paused:Z
    if-eqz p1, :L1
  .line 156
    iget-object p1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->currentSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    const/4 v1, 0
    iput-boolean v1, p1, Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;->paused:Z
  .line 157
    iget-object p1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->currentSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    invoke-direct { p0, p1 }, Lcom/google/android/material/snackbar/SnackbarManager;->scheduleTimeoutLocked(Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;)V
  :L1
  .line 159
    monitor-exit v0
    return-void
  :L2
    move-exception p1
    monitor-exit v0
  :L3
    throw p1
.end method

.method public show(ILcom/google/android/material/snackbar/SnackbarManager$Callback;)V
  .catchall { :L0 .. :L6 } :L5
  .registers 5
  .line 75
    iget-object v0, p0, Lcom/google/android/material/snackbar/SnackbarManager;->lock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 76
    invoke-direct { p0, p2 }, Lcom/google/android/material/snackbar/SnackbarManager;->isCurrentSnackbarLocked(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)Z
    move-result v1
    if-eqz v1, :L1
  .line 78
    iget-object p2, p0, Lcom/google/android/material/snackbar/SnackbarManager;->currentSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    iput p1, p2, Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;->duration:I
  .line 82
    iget-object p1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->handler:Landroid/os/Handler;
    iget-object p2, p0, Lcom/google/android/material/snackbar/SnackbarManager;->currentSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    invoke-virtual { p1, p2 }, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V
  .line 83
    iget-object p1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->currentSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    invoke-direct { p0, p1 }, Lcom/google/android/material/snackbar/SnackbarManager;->scheduleTimeoutLocked(Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;)V
  .line 84
    monitor-exit v0
    return-void
  :L1
  .line 85
    invoke-direct { p0, p2 }, Lcom/google/android/material/snackbar/SnackbarManager;->isNextSnackbarLocked(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)Z
    move-result v1
    if-eqz v1, :L2
  .line 87
    iget-object p2, p0, Lcom/google/android/material/snackbar/SnackbarManager;->nextSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    iput p1, p2, Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;->duration:I
    goto :L3
  :L2
  .line 90
    new-instance v1, Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    invoke-direct { v1, p1, p2 }, Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;-><init>(ILcom/google/android/material/snackbar/SnackbarManager$Callback;)V
    iput-object v1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->nextSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
  :L3
  .line 93
    iget-object p1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->currentSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
    if-eqz p1, :L4
    const/4 p2, 4
  .line 94
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/snackbar/SnackbarManager;->cancelSnackbarLocked(Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;I)Z
    move-result p1
    if-eqz p1, :L4
  .line 96
    monitor-exit v0
    return-void
  :L4
    const/4 p1, 0
  .line 99
    iput-object p1, p0, Lcom/google/android/material/snackbar/SnackbarManager;->currentSnackbar:Lcom/google/android/material/snackbar/SnackbarManager$SnackbarRecord;
  .line 101
    invoke-direct { p0 }, Lcom/google/android/material/snackbar/SnackbarManager;->showNextSnackbarLocked()V
  .line 103
    monitor-exit v0
    return-void
  :L5
    move-exception p1
    monitor-exit v0
  :L6
    throw p1
.end method
