.class final synthetic Lcom/baidu/trace/b/k;
.super Ljava/lang/Object;

.field final static synthetic a:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L1
  .catch Ljava/lang/NoSuchFieldError; { :L1 .. :L2 } :L2
  .catch Ljava/lang/NoSuchFieldError; { :L2 .. :L3 } :L3
  .catch Ljava/lang/NoSuchFieldError; { :L3 .. :L4 } :L4
  .registers 3
    invoke-static { }, Lcom/baidu/trace/b/j$b;->a()[Lcom/baidu/trace/b/j$b;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    sput-object v0, Lcom/baidu/trace/b/k;->a:[I
  :L0
    sget-object v1, Lcom/baidu/trace/b/j$b;->a:Lcom/baidu/trace/b/j$b;
    invoke-virtual { v1 }, Lcom/baidu/trace/b/j$b;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sget-object v0, Lcom/baidu/trace/b/k;->a:[I
    sget-object v1, Lcom/baidu/trace/b/j$b;->b:Lcom/baidu/trace/b/j$b;
    invoke-virtual { v1 }, Lcom/baidu/trace/b/j$b;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
  :L2
    sget-object v0, Lcom/baidu/trace/b/k;->a:[I
    sget-object v1, Lcom/baidu/trace/b/j$b;->c:Lcom/baidu/trace/b/j$b;
    invoke-virtual { v1 }, Lcom/baidu/trace/b/j$b;->ordinal()I
    move-result v1
    const/4 v2, 3
    aput v2, v0, v1
  :L3
    sget-object v0, Lcom/baidu/trace/b/k;->a:[I
    sget-object v1, Lcom/baidu/trace/b/j$b;->d:Lcom/baidu/trace/b/j$b;
    invoke-virtual { v1 }, Lcom/baidu/trace/b/j$b;->ordinal()I
    move-result v1
    const/4 v2, 4
    aput v2, v0, v1
  :L4
    return-void
.end method
