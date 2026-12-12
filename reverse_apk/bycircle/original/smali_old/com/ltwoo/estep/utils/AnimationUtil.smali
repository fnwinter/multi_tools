.class public Lcom/ltwoo/estep/utils/AnimationUtil;
.super Ljava/lang/Object;
.source "AnimationUtil.java"

.method public constructor <init>()V
  .registers 1
  .line 6
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static moveBottomToViewLocation()Landroid/view/animation/TranslateAnimation;
  .registers 10
  .line 39
    new-instance v9, Landroid/view/animation/TranslateAnimation;
    const/4 v7, 1
    const/4 v8, 0
    const/4 v1, 1
    const/4 v2, 0
    const/4 v3, 1
    const/4 v4, 0
    const/4 v5, 1
    const/high16 v6, 16256
    move-object v0, v9
    invoke-direct/range { v0 .. v8 }, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V
    const-wide/16 v0, 500
  .line 42
    invoke-virtual { v9, v0, v1 }, Landroid/view/animation/TranslateAnimation;->setDuration(J)V
    return-object v9
.end method

.method public static moveToViewBottom()Landroid/view/animation/TranslateAnimation;
  .registers 10
  .line 13
    new-instance v9, Landroid/view/animation/TranslateAnimation;
    const/4 v7, 1
    const/high16 v8, 16256
    const/4 v1, 1
    const/4 v2, 0
    const/4 v3, 1
    const/4 v4, 0
    const/4 v5, 1
    const/4 v6, 0
    move-object v0, v9
    invoke-direct/range { v0 .. v8 }, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V
    const-wide/16 v0, 500
  .line 16
    invoke-virtual { v9, v0, v1 }, Landroid/view/animation/TranslateAnimation;->setDuration(J)V
    return-object v9
.end method

.method public static moveToViewTop()Landroid/view/animation/TranslateAnimation;
  .registers 10
  .line 26
    new-instance v9, Landroid/view/animation/TranslateAnimation;
    const/4 v7, 1
    const/high16 v8, -16512
    const/4 v1, 1
    const/4 v2, 0
    const/4 v3, 1
    const/4 v4, 0
    const/4 v5, 1
    const/4 v6, 0
    move-object v0, v9
    invoke-direct/range { v0 .. v8 }, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V
    const-wide/16 v0, 500
  .line 29
    invoke-virtual { v9, v0, v1 }, Landroid/view/animation/TranslateAnimation;->setDuration(J)V
    return-object v9
.end method

.method public static moveTopToViewLocation()Landroid/view/animation/TranslateAnimation;
  .registers 10
  .line 52
    new-instance v9, Landroid/view/animation/TranslateAnimation;
    const/4 v7, 1
    const/4 v8, 0
    const/4 v1, 1
    const/4 v2, 0
    const/4 v3, 1
    const/4 v4, 0
    const/4 v5, 1
    const/high16 v6, -16512
    move-object v0, v9
    invoke-direct/range { v0 .. v8 }, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V
    const-wide/16 v0, 500
  .line 55
    invoke-virtual { v9, v0, v1 }, Landroid/view/animation/TranslateAnimation;->setDuration(J)V
    return-object v9
.end method
