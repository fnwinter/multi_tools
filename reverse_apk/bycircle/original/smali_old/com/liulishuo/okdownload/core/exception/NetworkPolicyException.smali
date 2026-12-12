.class public Lcom/liulishuo/okdownload/core/exception/NetworkPolicyException;
.super Ljava/io/IOException;
.source "NetworkPolicyException.java"

.method public constructor <init>()V
  .registers 2
  .line 27
    const-string v0, "Only allows downloading this task on the wifi network type!"
    invoke-direct { p0, v0 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    return-void
.end method
