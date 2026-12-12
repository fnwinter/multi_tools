.class public final Lcom/baidu/trace/api/bos/BosGetObjectRequest;
.super Lcom/baidu/trace/api/bos/BosObjectRequest;

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/api/bos/BosObjectRequest;-><init>()V
    return-void
.end method

.method public constructor <init>(IJ)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/api/bos/BosObjectRequest;-><init>(IJ)V
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;Lcom/baidu/trace/api/bos/BosObjectType;)V
  .registers 6
    invoke-direct/range { p0 .. p5 }, Lcom/baidu/trace/api/bos/BosObjectRequest;-><init>(IJLjava/lang/String;Lcom/baidu/trace/api/bos/BosObjectType;)V
    return-void
.end method
