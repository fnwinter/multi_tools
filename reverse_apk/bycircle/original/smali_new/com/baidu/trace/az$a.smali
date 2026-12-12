.class public final Lcom/baidu/trace/az$a;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/az;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "a"
.end annotation

.field public a:Ljava/lang/String;

.field public b:[B

.field public c:J

.method public constructor <init>(Ljava/lang/String;[BJ)V
  .registers 5
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/az$a;->a:Ljava/lang/String;
    iput-object p2, p0, Lcom/baidu/trace/az$a;->b:[B
    iput-wide p3, p0, Lcom/baidu/trace/az$a;->c:J
    return-void
.end method
