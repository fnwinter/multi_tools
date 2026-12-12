.class public Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
.super Ljava/lang/Object;
.source "SpinnerStyle.java"

.field public final static FixedBehind:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;

.field public final static FixedFront:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;

.field public final static MatchLayout:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;

.field public final static Scale:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
.end field

.field public final static Translate:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;

.field public final static values:[Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;

.field public final front:Z

.field public final ordinal:I

.field public final scale:Z

.method static constructor <clinit>()V
  .registers 8
  .line 10
    new-instance v0, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    const/4 v1, 0
    const/4 v2, 1
    invoke-direct { v0, v1, v2, v1 }, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;-><init>(IZZ)V
    sput-object v0, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->Translate:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
  .line 18
    new-instance v3, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    invoke-direct { v3, v2, v2, v2 }, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;-><init>(IZZ)V
    sput-object v3, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->Scale:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
  .line 19
    new-instance v4, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    const/4 v5, 2
    invoke-direct { v4, v5, v1, v1 }, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;-><init>(IZZ)V
    sput-object v4, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->FixedBehind:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
  .line 20
    new-instance v5, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    const/4 v6, 3
    invoke-direct { v5, v6, v2, v1 }, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;-><init>(IZZ)V
    sput-object v5, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->FixedFront:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
  .line 21
    new-instance v6, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    const/4 v7, 4
    invoke-direct { v6, v7, v2, v1 }, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;-><init>(IZZ)V
    sput-object v6, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->MatchLayout:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
  .line 23
    filled-new-array { v0, v3, v4, v5, v6 }, [Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object v0
    sput-object v0, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->values:[Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    return-void
.end method

.method protected constructor <init>(IZZ)V
  .registers 4
  .line 35
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 36
    iput p1, p0, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->ordinal:I
  .line 37
    iput-boolean p2, p0, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->front:Z
  .line 38
    iput-boolean p3, p0, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->scale:Z
    return-void
.end method
