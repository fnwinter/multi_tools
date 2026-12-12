.class public Lcom/baidu/bbalbscesium/c;
.super Ljava/lang/Object;
.source ""

.field public a:Landroid/content/pm/ApplicationInfo;

.field public b:I

.field public c:Z

.field public d:Z

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput v0, p0, Lcom/baidu/bbalbscesium/c;->b:I
    iput-boolean v0, p0, Lcom/baidu/bbalbscesium/c;->c:Z
    iput-boolean v0, p0, Lcom/baidu/bbalbscesium/c;->d:Z
    return-void
.end method
