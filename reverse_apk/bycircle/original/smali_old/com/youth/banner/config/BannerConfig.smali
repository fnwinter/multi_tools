.class public Lcom/youth/banner/config/BannerConfig;
.super Ljava/lang/Object;
.source "BannerConfig.java"

.field public final static INCREASE_COUNT:I = 2

.field public final static INDICATOR_HEIGHT:I = 0

.field public final static INDICATOR_MARGIN:I = 0

.field public final static INDICATOR_NORMAL_COLOR:I = -1996488705

.field public final static INDICATOR_NORMAL_WIDTH:I = 0

.field public final static INDICATOR_RADIUS:I = 0

.field public final static INDICATOR_SELECTED_COLOR:I = -2013265920

.field public final static INDICATOR_SELECTED_WIDTH:I = 0

.field public final static INDICATOR_SPACE:I = 0

.field public final static IS_AUTO_LOOP:Z = true

.field public final static IS_INFINITE_LOOP:Z = true

.field public final static LOOP_TIME:I = 3000

.field public final static SCROLL_TIME:I = 600

.method static constructor <clinit>()V
  .registers 2
    const/high16 v0, 16544
  .line 35
    invoke-static { v0 }, Lcom/youth/banner/util/BannerUtils;->dp2px(F)I
    move-result v1
    sput v1, Lcom/youth/banner/config/BannerConfig;->INDICATOR_NORMAL_WIDTH:I
    const/high16 v1, 16608
  .line 36
    invoke-static { v1 }, Lcom/youth/banner/util/BannerUtils;->dp2px(F)I
    move-result v1
    sput v1, Lcom/youth/banner/config/BannerConfig;->INDICATOR_SELECTED_WIDTH:I
  .line 37
    invoke-static { v0 }, Lcom/youth/banner/util/BannerUtils;->dp2px(F)I
    move-result v1
    sput v1, Lcom/youth/banner/config/BannerConfig;->INDICATOR_SPACE:I
  .line 38
    invoke-static { v0 }, Lcom/youth/banner/util/BannerUtils;->dp2px(F)I
    move-result v0
    sput v0, Lcom/youth/banner/config/BannerConfig;->INDICATOR_MARGIN:I
    const/high16 v0, 16448
  .line 40
    invoke-static { v0 }, Lcom/youth/banner/util/BannerUtils;->dp2px(F)I
    move-result v1
    sput v1, Lcom/youth/banner/config/BannerConfig;->INDICATOR_HEIGHT:I
  .line 41
    invoke-static { v0 }, Lcom/youth/banner/util/BannerUtils;->dp2px(F)I
    move-result v0
    sput v0, Lcom/youth/banner/config/BannerConfig;->INDICATOR_RADIUS:I
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 27
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
