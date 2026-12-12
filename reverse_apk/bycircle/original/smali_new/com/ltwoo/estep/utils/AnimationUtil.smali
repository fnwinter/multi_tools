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
  .registers 9
  .line 39
    new-instance v0, Landroid/view/animation/TranslateAnimation;
    const/4 v7, 1
    const/4 v8, 0
    const/4 v1, 1
    const/4 v2, 0
    const/4 v3, 1
    const/4 v4, 0
    const/4 v5, 1
    const/high16 v6, 16256
    invoke-direct/range { v0 .. v8 }, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V
    const-wide/16 v1, 500
  .line 42
    invoke-virtual { v0, v1, v2 }, Landroid/view/animation/TranslateAnimation;->setDuration(J)V
    return-object v0
.end method

.method public static moveToViewBottom()Landroid/view/animation/TranslateAnimation;
  .registers 9
  .line 13
    new-instance v0, Landroid/view/animation/TranslateAnimation;
    const/4 v7, 1
    const/high16 v8, 16256
    const/4 v1, 1
    const/4 v2, 0
    const/4 v3, 1
    const/4 v4, 0
    const/4 v5, 1
    const/4 v6, 0
    invoke-direct/range { v0 .. v8 }, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V
    const-wide/16 v1, 500
  .line 16
    invoke-virtual { v0, v1, v2 }, Landroid/view/animation/TranslateAnimation;->setDuration(J)V
    return-object v0
.end method

.method public static moveToViewTop()Landroid/view/animation/TranslateAnimation;
  .registers 9
  .line 26
    new-instance v0, Landroid/view/animation/TranslateAnimation;
    const/4 v7, 1
    const/high16 v8, -16512
    const/4 v1, 1
    const/4 v2, 0
    const/4 v3, 1
    const/4 v4, 0
    const/4 v5, 1
    const/4 v6, 0
    invoke-direct/range { v0 .. v8 }, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V
    const-wide/16 v1, 500
  .line 29
    invoke-virtual { v0, v1, v2 }, Landroid/view/animation/TranslateAnimation;->setDuration(J)V
    return-object v0
.end method

.method public static moveTopToViewLocation()Landroid/view/animation/TranslateAnimation;
  .registers 9
  .line 52
    new-instance v0, Landroid/view/animation/TranslateAnimation;
    const/4 v7, 1
    const/4 v8, 0
    const/4 v1, 1
    const/4 v2, 0
    const/4 v3, 1
    const/4 v4, 0
    const/4 v5, 1
    const/high16 v6, -16512
    invoke-direct/range { v0 .. v8 }, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V
    const-wide/16 v1, 500
  .line 55
    invoke-virtual { v0, v1, v2 }, Landroid/view/animation/TranslateAnimation;->setDuration(J)V
    return-object v0
.end method
