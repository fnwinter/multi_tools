.class public final Landroidx/window/embedding/SplitPairFilter;
.super Ljava/lang/Object;
.source "SplitPairFilter.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0007\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0007\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0002\u0010\u0007J\u0013\u0010\r\u001a\u00020\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0001H\u0096\u0002J\u0008\u0010\u0010\u001a\u00020\u0011H\u0016J\u0016\u0010\u0012\u001a\u00020\u000e2\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u0016J\u0016\u0010\u0017\u001a\u00020\u000e2\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0018\u001a\u00020\u0014J\u0008\u0010\u0019\u001a\u00020\u0006H\u0016R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\t\u00a8\u0006\u001a"
  }
  d2 = {
    "Landroidx/window/embedding/SplitPairFilter;",
    "",
    "primaryActivityName",
    "Landroid/content/ComponentName;",
    "secondaryActivityName",
    "secondaryActivityIntentAction",
    "",
    "(Landroid/content/ComponentName;Landroid/content/ComponentName;Ljava/lang/String;)V",
    "getPrimaryActivityName",
    "()Landroid/content/ComponentName;",
    "getSecondaryActivityIntentAction",
    "()Ljava/lang/String;",
    "getSecondaryActivityName",
    "equals",
    "",
    "other",
    "hashCode",
    "",
    "matchesActivityIntentPair",
    "primaryActivity",
    "Landroid/app/Activity;",
    "secondaryActivityIntent",
    "Landroid/content/Intent;",
    "matchesActivityPair",
    "secondaryActivity",
    "toString",
    "window_release"
  }
  k = 1
  mv = {
    1,
    6,
    0
  }
  xi = 48
.end annotation

.field private final primaryActivityName:Landroid/content/ComponentName;

.field private final secondaryActivityIntentAction:Ljava/lang/String;

.field private final secondaryActivityName:Landroid/content/ComponentName;

.method public constructor <init>(Landroid/content/ComponentName;Landroid/content/ComponentName;Ljava/lang/String;)V
  .registers 21
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    const-string v3, "primaryActivityName"
    invoke-static { v1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v3, "secondaryActivityName"
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 31
    invoke-direct { v0 }, Ljava/lang/Object;-><init>()V
  .line 39
    iput-object v1, v0, Landroidx/window/embedding/SplitPairFilter;->primaryActivityName:Landroid/content/ComponentName;
  .line 49
    iput-object v2, v0, Landroidx/window/embedding/SplitPairFilter;->secondaryActivityName:Landroid/content/ComponentName;
    move-object/from16 v3, p3
  .line 53
    iput-object v3, v0, Landroidx/window/embedding/SplitPairFilter;->secondaryActivityIntentAction:Ljava/lang/String;
  .line 104
    invoke-virtual { v1 }, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;
    move-result-object v3
    const-string v4, "primaryActivityName.packageName"
    invoke-static { v3, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 105
    invoke-virtual { v1 }, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;
    move-result-object v1
    const-string v4, "primaryActivityName.className"
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 106
    invoke-virtual { v2 }, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;
    move-result-object v4
    const-string v5, "secondaryActivityName.packageName"
    invoke-static { v4, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 107
    invoke-virtual { v2 }, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;
    move-result-object v2
    const-string v5, "secondaryActivityName.className"
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 109
    move-object v6, v3
    check-cast v6, Ljava/lang/CharSequence;
    invoke-interface { v6 }, Ljava/lang/CharSequence;->length()I
    move-result v5
    if-eqz v5, :L10
    move-object v5, v4
    check-cast v5, Ljava/lang/CharSequence;
    invoke-interface { v5 }, Ljava/lang/CharSequence;->length()I
    move-result v5
    if-eqz v5, :L10
  .line 112
    move-object v5, v1
    check-cast v5, Ljava/lang/CharSequence;
    invoke-interface { v5 }, Ljava/lang/CharSequence;->length()I
    move-result v7
    if-eqz v7, :L9
    move-object v7, v2
    check-cast v7, Ljava/lang/CharSequence;
    invoke-interface { v7 }, Ljava/lang/CharSequence;->length()I
    move-result v7
    if-eqz v7, :L9
  .line 116
    const-string v13, "*"
    move-object v7, v13
    check-cast v7, Ljava/lang/CharSequence;
    const/4 v14, 0
    const/4 v15, 2
    const/4 v12, 0
    invoke-static { v6, v7, v14, v15, v12 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v7
    const-string v16, "Wildcard in package name is only allowed at the end."
    if-eqz v7, :L1
    const/4 v10, 6
    const/4 v11, 0
  .line 117
    const-string v7, "*"
    const/4 v8, 0
    const/4 v9, 0
    invoke-static/range { v6 .. v11 }, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I
    move-result v6
    invoke-virtual { v3 }, Ljava/lang/String;->length()I
    move-result v3
    add-int/lit8 v3, v3, -1
    if-ne v6, v3, :L0
    goto :L1
  :L0
  .line 114
    new-instance v1, Ljava/lang/IllegalArgumentException;
    invoke-virtual/range { v16 .. v16 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v1, v2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1
  :L1
  .line 122
    move-object v3, v13
    check-cast v3, Ljava/lang/CharSequence;
    invoke-static { v5, v3, v14, v15, v12 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v3
    const-string v6, "Wildcard in class name is only allowed at the end."
    if-eqz v3, :L3
    const/4 v11, 6
    move-object v3, v12
    const/4 v12, 0
  .line 123
    const-string v8, "*"
    const/4 v9, 0
    const/4 v10, 0
    move-object v7, v5
    invoke-static/range { v7 .. v12 }, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I
    move-result v5
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v1
    add-int/lit8 v1, v1, -1
    if-ne v5, v1, :L2
    goto :L4
  :L2
  .line 120
    new-instance v1, Ljava/lang/IllegalArgumentException;
    invoke-virtual { v6 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v1, v2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1
  :L3
    move-object v3, v12
  :L4
  .line 128
    move-object v7, v4
    check-cast v7, Ljava/lang/CharSequence;
    move-object v1, v13
    check-cast v1, Ljava/lang/CharSequence;
    invoke-static { v7, v1, v14, v15, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L6
    const/4 v11, 6
    const/4 v12, 0
  .line 129
    const-string v8, "*"
    const/4 v9, 0
    const/4 v10, 0
    invoke-static/range { v7 .. v12 }, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I
    move-result v1
    invoke-virtual { v4 }, Ljava/lang/String;->length()I
    move-result v4
    add-int/lit8 v4, v4, -1
    if-ne v1, v4, :L5
    goto :L6
  :L5
  .line 126
    new-instance v1, Ljava/lang/IllegalArgumentException;
    invoke-virtual/range { v16 .. v16 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v1, v2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1
  :L6
  .line 134
    move-object v7, v2
    check-cast v7, Ljava/lang/CharSequence;
    check-cast v13, Ljava/lang/CharSequence;
    invoke-static { v7, v13, v14, v15, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L8
    const/4 v11, 6
    const/4 v12, 0
  .line 135
    const-string v8, "*"
    const/4 v9, 0
    const/4 v10, 0
    invoke-static/range { v7 .. v12 }, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I
    move-result v1
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result v2
    add-int/lit8 v2, v2, -1
    if-ne v1, v2, :L7
    goto :L8
  :L7
  .line 132
    new-instance v1, Ljava/lang/IllegalArgumentException;
    invoke-virtual { v6 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v1, v2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1
  :L8
    return-void
  :L9
  .line 111
    new-instance v1, Ljava/lang/IllegalArgumentException;
    const-string v2, "Activity class name must not be empty."
    invoke-virtual { v2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v1, v2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1
  :L10
  .line 108
    new-instance v1, Ljava/lang/IllegalArgumentException;
    const-string v2, "Package name must not be empty"
    invoke-virtual { v2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v1, v2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 6
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
  .line 142
    instance-of v1, p1, Landroidx/window/embedding/SplitPairFilter;
    const/4 v2, 0
    if-nez v1, :L1
    return v2
  :L1
  .line 144
    iget-object v1, p0, Landroidx/window/embedding/SplitPairFilter;->primaryActivityName:Landroid/content/ComponentName;
    check-cast p1, Landroidx/window/embedding/SplitPairFilter;
    iget-object v3, p1, Landroidx/window/embedding/SplitPairFilter;->primaryActivityName:Landroid/content/ComponentName;
    invoke-static { v1, v3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L2
    return v2
  :L2
  .line 145
    iget-object v1, p0, Landroidx/window/embedding/SplitPairFilter;->secondaryActivityName:Landroid/content/ComponentName;
    iget-object v3, p1, Landroidx/window/embedding/SplitPairFilter;->secondaryActivityName:Landroid/content/ComponentName;
    invoke-static { v1, v3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L3
    return v2
  :L3
  .line 146
    iget-object v1, p0, Landroidx/window/embedding/SplitPairFilter;->secondaryActivityIntentAction:Ljava/lang/String;
    iget-object p1, p1, Landroidx/window/embedding/SplitPairFilter;->secondaryActivityIntentAction:Ljava/lang/String;
    invoke-static { v1, p1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L4
    return v2
  :L4
    return v0
.end method

.method public final getPrimaryActivityName()Landroid/content/ComponentName;
  .registers 2
  .line 39
    iget-object v0, p0, Landroidx/window/embedding/SplitPairFilter;->primaryActivityName:Landroid/content/ComponentName;
    return-object v0
.end method

.method public final getSecondaryActivityIntentAction()Ljava/lang/String;
  .registers 2
  .line 53
    iget-object v0, p0, Landroidx/window/embedding/SplitPairFilter;->secondaryActivityIntentAction:Ljava/lang/String;
    return-object v0
.end method

.method public final getSecondaryActivityName()Landroid/content/ComponentName;
  .registers 2
  .line 49
    iget-object v0, p0, Landroidx/window/embedding/SplitPairFilter;->secondaryActivityName:Landroid/content/ComponentName;
    return-object v0
.end method

.method public hashCode()I
  .registers 3
  .line 152
    iget-object v0, p0, Landroidx/window/embedding/SplitPairFilter;->primaryActivityName:Landroid/content/ComponentName;
    invoke-virtual { v0 }, Landroid/content/ComponentName;->hashCode()I
    move-result v0
    mul-int/lit8 v0, v0, 31
  .line 153
    iget-object v1, p0, Landroidx/window/embedding/SplitPairFilter;->secondaryActivityName:Landroid/content/ComponentName;
    invoke-virtual { v1 }, Landroid/content/ComponentName;->hashCode()I
    move-result v1
    add-int/2addr v0, v1
    mul-int/lit8 v0, v0, 31
  .line 154
    iget-object v1, p0, Landroidx/window/embedding/SplitPairFilter;->secondaryActivityIntentAction:Ljava/lang/String;
    if-nez v1, :L0
    const/4 v1, 0
    goto :L1
  :L0
    invoke-virtual { v1 }, Ljava/lang/String;->hashCode()I
    move-result v1
  :L1
    add-int/2addr v0, v1
    return v0
.end method

.method public final matchesActivityIntentPair(Landroid/app/Activity;Landroid/content/Intent;)Z
  .registers 6
    const-string v0, "primaryActivity"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "secondaryActivityIntent"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 79
    invoke-virtual { p1 }, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;
    move-result-object p1
  .line 81
    sget-object v0, Landroidx/window/embedding/MatcherUtils;->INSTANCE:Landroidx/window/embedding/MatcherUtils;
    iget-object v1, p0, Landroidx/window/embedding/SplitPairFilter;->primaryActivityName:Landroid/content/ComponentName;
    invoke-virtual { v0, p1, v1 }, Landroidx/window/embedding/MatcherUtils;->areComponentsMatching$window_release(Landroid/content/ComponentName;Landroid/content/ComponentName;)Z
    move-result p1
    const/4 v0, 0
    if-nez p1, :L0
    return v0
  :L0
  .line 85
    sget-object p1, Landroidx/window/embedding/MatcherUtils;->INSTANCE:Landroidx/window/embedding/MatcherUtils;
    invoke-virtual { p2 }, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;
    move-result-object v1
    iget-object v2, p0, Landroidx/window/embedding/SplitPairFilter;->secondaryActivityName:Landroid/content/ComponentName;
    invoke-virtual { p1, v1, v2 }, Landroidx/window/embedding/MatcherUtils;->areComponentsMatching$window_release(Landroid/content/ComponentName;Landroid/content/ComponentName;)Z
    move-result p1
    if-nez p1, :L1
    return v0
  :L1
  .line 89
    iget-object p1, p0, Landroidx/window/embedding/SplitPairFilter;->secondaryActivityIntentAction:Ljava/lang/String;
    if-eqz p1, :L3
  .line 90
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object p2
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L2
    goto :L3
  :L2
    return v0
  :L3
    const/4 p1, 1
    return p1
.end method

.method public final matchesActivityPair(Landroid/app/Activity;Landroid/app/Activity;)Z
  .registers 8
    const-string v0, "primaryActivity"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "secondaryActivity"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 57
    sget-object v0, Landroidx/window/embedding/MatcherUtils;->INSTANCE:Landroidx/window/embedding/MatcherUtils;
    invoke-virtual { p1 }, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;
    move-result-object v1
    iget-object v2, p0, Landroidx/window/embedding/SplitPairFilter;->primaryActivityName:Landroid/content/ComponentName;
    invoke-virtual { v0, v1, v2 }, Landroidx/window/embedding/MatcherUtils;->areComponentsMatching$window_release(Landroid/content/ComponentName;Landroid/content/ComponentName;)Z
    move-result v0
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L0
  .line 58
    sget-object v0, Landroidx/window/embedding/MatcherUtils;->INSTANCE:Landroidx/window/embedding/MatcherUtils;
    invoke-virtual { p2 }, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;
    move-result-object v3
    iget-object v4, p0, Landroidx/window/embedding/SplitPairFilter;->secondaryActivityName:Landroid/content/ComponentName;
    invoke-virtual { v0, v3, v4 }, Landroidx/window/embedding/MatcherUtils;->areComponentsMatching$window_release(Landroid/content/ComponentName;Landroid/content/ComponentName;)Z
    move-result v0
    if-eqz v0, :L0
    move v0, v1
    goto :L1
  :L0
    move v0, v2
  :L1
  .line 60
    invoke-virtual { p2 }, Landroid/app/Activity;->getIntent()Landroid/content/Intent;
    move-result-object v3
    if-eqz v3, :L3
    if-eqz v0, :L2
  .line 61
    invoke-virtual { p2 }, Landroid/app/Activity;->getIntent()Landroid/content/Intent;
    move-result-object p2
    const-string v0, "secondaryActivity.intent"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p0, p1, p2 }, Landroidx/window/embedding/SplitPairFilter;->matchesActivityIntentPair(Landroid/app/Activity;Landroid/content/Intent;)Z
    move-result p1
    if-eqz p1, :L2
    return v1
  :L2
    return v2
  :L3
    return v0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 159
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "SplitPairFilter{primaryActivityName="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Landroidx/window/embedding/SplitPairFilter;->primaryActivityName:Landroid/content/ComponentName;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", secondaryActivityName="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 160
    iget-object v1, p0, Landroidx/window/embedding/SplitPairFilter;->secondaryActivityName:Landroid/content/ComponentName;
  .line 159
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 160
    const-string v1, ", secondaryActivityAction="
  .line 159
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 161
    iget-object v1, p0, Landroidx/window/embedding/SplitPairFilter;->secondaryActivityIntentAction:Ljava/lang/String;
  .line 159
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 125
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
