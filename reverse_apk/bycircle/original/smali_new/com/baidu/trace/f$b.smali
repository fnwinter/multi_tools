.class public final Lcom/baidu/trace/f$b;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/f;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1
  name = "b"
.end annotation

.field public a:Ljava/lang/String;

.field private b:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroid/net/wifi/ScanResult;",
      ">;"
    }
  .end annotation
.end field

.field private c:J

.field private d:Ljava/lang/String;

.field private synthetic e:Lcom/baidu/trace/f;

.method static bridge synthetic \u002d$$Nest$mc(Lcom/baidu/trace/f$b;)Z
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/f$b;->c()Z
    move-result p0
    return p0
.end method

.method public constructor <init>(Lcom/baidu/trace/f;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroid/net/wifi/ScanResult;",
      ">;)V"
    }
  .end annotation
  .registers 5
    iput-object p1, p0, Lcom/baidu/trace/f$b;->e:Lcom/baidu/trace/f;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const-wide/16 v0, 0
    iput-wide v0, p0, Lcom/baidu/trace/f$b;->c:J
    const/4 p1, 0
    iput-object p1, p0, Lcom/baidu/trace/f$b;->a:Ljava/lang/String;
    iput-object p1, p0, Lcom/baidu/trace/f$b;->d:Ljava/lang/String;
    iput-object p2, p0, Lcom/baidu/trace/f$b;->b:Ljava/util/List;
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide p1
    iput-wide p1, p0, Lcom/baidu/trace/f$b;->c:J
    invoke-direct { p0 }, Lcom/baidu/trace/f$b;->b()V
    return-void
.end method

.method private a()I
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/f$b;->b:Ljava/util/List;
    if-nez v0, :L0
    const/4 v0, 0
    return v0
  :L0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    return v0
.end method

.method private b()V
  .registers 8
    invoke-direct { p0 }, Lcom/baidu/trace/f$b;->a()I
    move-result v0
    if-gtz v0, :L0
    goto :L5
  :L0
    iget-object v0, p0, Lcom/baidu/trace/f$b;->b:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 1
    sub-int/2addr v0, v1
    move v2, v1
  :L1
    if-lez v0, :L5
    if-eqz v2, :L5
    const/4 v2, 0
    move v3, v2
  :L2
    if-ge v2, v0, :L4
    iget-object v4, p0, Lcom/baidu/trace/f$b;->b:Ljava/util/List;
    invoke-interface { v4, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Landroid/net/wifi/ScanResult;
    iget v4, v4, Landroid/net/wifi/ScanResult;->level:I
    iget-object v5, p0, Lcom/baidu/trace/f$b;->b:Ljava/util/List;
    add-int/lit8 v6, v2, 1
    invoke-interface { v5, v6 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Landroid/net/wifi/ScanResult;
    iget v5, v5, Landroid/net/wifi/ScanResult;->level:I
    if-ge v4, v5, :L3
    iget-object v3, p0, Lcom/baidu/trace/f$b;->b:Ljava/util/List;
    invoke-interface { v3, v6 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroid/net/wifi/ScanResult;
    iget-object v4, p0, Lcom/baidu/trace/f$b;->b:Ljava/util/List;
    invoke-interface { v4, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Landroid/net/wifi/ScanResult;
    invoke-interface { v4, v6, v5 }, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
    iget-object v4, p0, Lcom/baidu/trace/f$b;->b:Ljava/util/List;
    invoke-interface { v4, v2, v3 }, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
    move v3, v1
  :L3
    move v2, v6
    goto :L2
  :L4
    add-int/lit8 v0, v0, -1
    move v2, v3
    goto :L1
  :L5
    return-void
.end method

.method private c()Z
  .registers 5
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/baidu/trace/f$b;->c:J
    sub-long/2addr v0, v2
    const-wide/16 v2, 0
    cmp-long v2, v0, v2
    if-ltz v2, :L1
    const-wide/16 v2, 500
    cmp-long v0, v0, v2
    if-lez v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    return v0
  :L1
    const/4 v0, 1
    return v0
.end method

.method public final a(I)Ljava/lang/String;
  .registers 20
    move-object/from16 v0, p0
    invoke-direct { v0 }, Lcom/baidu/trace/f$b;->a()I
    move-result v1
    const/4 v2, 0
    if-gtz v1, :L0
    return-object v2
  :L0
    iget-object v1, v0, Lcom/baidu/trace/f$b;->e:Lcom/baidu/trace/f;
    invoke-static { v1 }, Lcom/baidu/trace/f;->\u002d$$Nest$mc(Lcom/baidu/trace/f;)Z
    move-result v1
    if-eqz v1, :L1
    add-int/lit8 v5, p1, -1
    const/4 v6, 0
    goto :L2
  :L1
    move/from16 v5, p1
    const/4 v6, 1
  :L2
    new-instance v7, Ljava/lang/StringBuffer;
    const/16 v8, 512
    invoke-direct { v7, v8 }, Ljava/lang/StringBuffer;-><init>(I)V
    new-instance v9, Ljava/lang/StringBuffer;
    invoke-direct { v9, v8 }, Ljava/lang/StringBuffer;-><init>(I)V
    iget-object v8, v0, Lcom/baidu/trace/f$b;->b:Ljava/util/List;
    invoke-interface { v8 }, Ljava/util/List;->size()I
    move-result v8
    const/4 v10, 0
    const/4 v11, 0
    const/4 v12, 1
  :L3
    const-string v13, "h"
    if-ge v10, v8, :L10
    iget-object v14, v0, Lcom/baidu/trace/f$b;->b:Ljava/util/List;
    invoke-interface { v14, v10 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v14
    check-cast v14, Landroid/net/wifi/ScanResult;
    iget v14, v14, Landroid/net/wifi/ScanResult;->level:I
    if-eqz v14, :L8
    iget-object v14, v0, Lcom/baidu/trace/f$b;->b:Ljava/util/List;
    invoke-interface { v14, v10 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v14
    check-cast v14, Landroid/net/wifi/ScanResult;
    iget-object v14, v14, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;
    iget-object v15, v0, Lcom/baidu/trace/f$b;->b:Ljava/util/List;
    invoke-interface { v15, v10 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v15
    check-cast v15, Landroid/net/wifi/ScanResult;
    iget v15, v15, Landroid/net/wifi/ScanResult;->level:I
    iget-object v2, v0, Lcom/baidu/trace/f$b;->b:Ljava/util/List;
    invoke-interface { v2, v10 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/net/wifi/ScanResult;
    iget-object v2, v2, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v16
    const-string v3, ";"
    if-nez v16, :L4
    const-string v4, "&"
    move/from16 v17, v1
    const-string v1, " "
    invoke-virtual { v2, v4, v1 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2, v3, v1 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    goto :L5
  :L4
    move/from16 v17, v1
  :L5
    const-string v1, ":"
    const-string v2, ""
    invoke-virtual { v14, v1, v2 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v1
    iget-object v2, v0, Lcom/baidu/trace/f$b;->e:Lcom/baidu/trace/f;
    invoke-static { v2 }, Lcom/baidu/trace/f;->\u002d$$Nest$fgetj(Lcom/baidu/trace/f;)Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :L6
    iget-object v2, v0, Lcom/baidu/trace/f$b;->e:Lcom/baidu/trace/f;
    invoke-static { v2 }, Lcom/baidu/trace/f;->\u002d$$Nest$fgetj(Lcom/baidu/trace/f;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L6
    iget-object v1, v0, Lcom/baidu/trace/f$b;->e:Lcom/baidu/trace/f;
    invoke-static { v15 }, Ljava/lang/StrictMath;->abs(I)I
    move-result v2
    invoke-static { v1, v2 }, Lcom/baidu/trace/f;->\u002d$$Nest$fputk(Lcom/baidu/trace/f;I)V
    iput-object v3, v0, Lcom/baidu/trace/f$b;->d:Ljava/lang/String;
    const/4 v6, 1
    goto :L9
  :L6
    if-ge v11, v5, :L7
    invoke-virtual { v7, v13 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    invoke-virtual { v7, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    const-string v1, "m"
    invoke-virtual { v7, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    invoke-static { v15 }, Ljava/lang/StrictMath;->abs(I)I
    move-result v1
    invoke-virtual { v7, v1 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    invoke-virtual { v9, v3 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    add-int/lit8 v11, v11, 1
    const/4 v12, 0
  :L7
    if-le v11, v5, :L9
    if-nez v6, :L11
    goto :L9
  :L8
    move/from16 v17, v1
  :L9
    add-int/lit8 v10, v10, 1
    move/from16 v1, v17
    const/4 v2, 0
    goto/16 :L3
  :L10
    move/from16 v17, v1
  :L11
    if-eqz v17, :L12
    iget-object v1, v0, Lcom/baidu/trace/f$b;->d:Ljava/lang/String;
    iput-object v1, v0, Lcom/baidu/trace/f$b;->a:Ljava/lang/String;
    iget-object v1, v0, Lcom/baidu/trace/f$b;->e:Lcom/baidu/trace/f;
    invoke-static { v1 }, Lcom/baidu/trace/f;->\u002d$$Nest$fgetj(Lcom/baidu/trace/f;)Ljava/lang/String;
    move-result-object v1
    iget-object v2, v0, Lcom/baidu/trace/f$b;->e:Lcom/baidu/trace/f;
    invoke-static { v2 }, Lcom/baidu/trace/f;->\u002d$$Nest$fgetk(Lcom/baidu/trace/f;)I
    move-result v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v13 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, "km"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    goto :L13
  :L12
    const/4 v2, 0
  :L13
    if-nez v12, :L16
    iget-object v1, v0, Lcom/baidu/trace/f$b;->a:Ljava/lang/String;
    if-nez v1, :L14
    invoke-virtual { v9 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v1
    goto :L15
  :L14
    invoke-virtual { v9 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  :L15
    iput-object v1, v0, Lcom/baidu/trace/f$b;->a:Ljava/lang/String;
    invoke-virtual { v7 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    return-object v1
  :L16
    return-object v2
.end method
