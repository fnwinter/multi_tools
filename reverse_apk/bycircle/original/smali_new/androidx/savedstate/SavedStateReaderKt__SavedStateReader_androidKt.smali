.class final synthetic Landroidx/savedstate/SavedStateReaderKt__SavedStateReader_androidKt;
.super Ljava/lang/Object;
.source "SavedStateReader.android.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0008\u0002\u001a!\u0010\u0000\u001a\u00020\u0001*\u00060\u0002j\u0002`\u00032\n\u0010\u0004\u001a\u00060\u0002j\u0002`\u0003H\u0002\u00a2\u0006\u0002\u0008\u0005\u001a\u0015\u0010\u0006\u001a\u00020\u0007*\u00060\u0002j\u0002`\u0003H\u0002\u00a2\u0006\u0002\u0008\u0008\u001a3\u0010\t\u001a\u00020\n*\u00060\u0002j\u0002`\u00032\n\u0010\u000b\u001a\u00060\u000cj\u0002`\r2\u0010\u0010\u000e\u001a\u000c\u0012\u0008\u0012\u00060\u0002j\u0002`\u00030\u000fH\u0002\u00a2\u0006\u0002\u0008\u0010\u00a8\u0006\u0011"
  }
  d2 = {
    "contentDeepEquals",
    "",
    "Landroid/os/Bundle;",
    "Landroidx/savedstate/SavedState;",
    "other",
    "contentDeepEquals$SavedStateReaderKt__SavedStateReader_androidKt",
    "contentDeepHashCode",
    "",
    "contentDeepHashCode$SavedStateReaderKt__SavedStateReader_androidKt",
    "contentDeepToString",
    "",
    "result",
    "Ljava/lang/StringBuilder;",
    "Lkotlin/text/StringBuilder;",
    "processed",
    "",
    "contentDeepToString$SavedStateReaderKt__SavedStateReader_androidKt",
    "savedstate_release"
  }
  k = 5
  mv = {
    2,
    0,
    0
  }
  xi = 48
  xs = "androidx/savedstate/SavedStateReaderKt"
.end annotation

.method public final static synthetic access$contentDeepEquals(Landroid/os/Bundle;Landroid/os/Bundle;)Z
  .registers 2
  .line 1
    invoke-static { p0, p1 }, Landroidx/savedstate/SavedStateReaderKt__SavedStateReader_androidKt;->contentDeepEquals$SavedStateReaderKt__SavedStateReader_androidKt(Landroid/os/Bundle;Landroid/os/Bundle;)Z
    move-result p0
    return p0
.end method

.method public final static synthetic access$contentDeepHashCode(Landroid/os/Bundle;)I
  .registers 1
  .line 1
    invoke-static { p0 }, Landroidx/savedstate/SavedStateReaderKt__SavedStateReader_androidKt;->contentDeepHashCode$SavedStateReaderKt__SavedStateReader_androidKt(Landroid/os/Bundle;)I
    move-result p0
    return p0
.end method

.method public final static synthetic access$contentDeepToString(Landroid/os/Bundle;Ljava/lang/StringBuilder;Ljava/util/List;)V
  .registers 3
  .line 1
    invoke-static { p0, p1, p2 }, Landroidx/savedstate/SavedStateReaderKt__SavedStateReader_androidKt;->contentDeepToString$SavedStateReaderKt__SavedStateReader_androidKt(Landroid/os/Bundle;Ljava/lang/StringBuilder;Ljava/util/List;)V
    return-void
.end method

.method private final static contentDeepEquals$SavedStateReaderKt__SavedStateReader_androidKt(Landroid/os/Bundle;Landroid/os/Bundle;)Z
  .registers 8
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
  .line 814
    invoke-virtual { p0 }, Landroid/os/Bundle;->size()I
    move-result v1
    invoke-virtual { p1 }, Landroid/os/Bundle;->size()I
    move-result v2
    const/4 v3, 0
    if-eq v1, v2, :L1
    return v3
  :L1
  .line 816
    invoke-virtual { p0 }, Landroid/os/Bundle;->keySet()Ljava/util/Set;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L15
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
  .line 817
    invoke-virtual { p0, v2 }, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v4
  .line 818
    invoke-virtual { p1, v2 }, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    if-eq v4, v2, :L2
  .line 822
    invoke-static { v4, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v5
    if-nez v5, :L2
    if-eqz v4, :L14
    if-nez v2, :L3
    goto/16 :L14
  :L3
  .line 826
    instance-of v5, v4, Landroid/os/Bundle;
    if-eqz v5, :L4
    instance-of v5, v2, Landroid/os/Bundle;
    if-eqz v5, :L4
    check-cast v4, Landroid/os/Bundle;
    check-cast v2, Landroid/os/Bundle;
    invoke-static { v4, v2 }, Landroidx/savedstate/SavedStateReaderKt__SavedStateReader_androidKt;->contentDeepEquals$SavedStateReaderKt__SavedStateReader_androidKt(Landroid/os/Bundle;Landroid/os/Bundle;)Z
    move-result v2
    if-nez v2, :L2
    return v3
  :L4
  .line 827
    instance-of v5, v4, [Ljava/lang/Object;
    if-eqz v5, :L5
    instance-of v5, v2, [Ljava/lang/Object;
    if-eqz v5, :L5
    check-cast v4, [Ljava/lang/Object;
    check-cast v2, [Ljava/lang/Object;
    invoke-static { v4, v2 }, Lkotlin/collections/ArraysKt;->contentDeepEquals([Ljava/lang/Object;[Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L2
    return v3
  :L5
  .line 830
    instance-of v5, v4, [B
    if-eqz v5, :L6
    instance-of v5, v2, [B
    if-eqz v5, :L6
    check-cast v4, [B
    check-cast v2, [B
    invoke-static { v4, v2 }, Ljava/util/Arrays;->equals([B[B)Z
    move-result v2
    if-nez v2, :L2
    return v3
  :L6
  .line 831
    instance-of v5, v4, [S
    if-eqz v5, :L7
    instance-of v5, v2, [S
    if-eqz v5, :L7
    check-cast v4, [S
    check-cast v2, [S
    invoke-static { v4, v2 }, Ljava/util/Arrays;->equals([S[S)Z
    move-result v2
    if-nez v2, :L2
    return v3
  :L7
  .line 832
    instance-of v5, v4, [I
    if-eqz v5, :L8
    instance-of v5, v2, [I
    if-eqz v5, :L8
    check-cast v4, [I
    check-cast v2, [I
    invoke-static { v4, v2 }, Ljava/util/Arrays;->equals([I[I)Z
    move-result v2
    if-nez v2, :L2
    return v3
  :L8
  .line 833
    instance-of v5, v4, [J
    if-eqz v5, :L9
    instance-of v5, v2, [J
    if-eqz v5, :L9
    check-cast v4, [J
    check-cast v2, [J
    invoke-static { v4, v2 }, Ljava/util/Arrays;->equals([J[J)Z
    move-result v2
    if-nez v2, :L2
    return v3
  :L9
  .line 834
    instance-of v5, v4, [F
    if-eqz v5, :L10
    instance-of v5, v2, [F
    if-eqz v5, :L10
    check-cast v4, [F
    check-cast v2, [F
    invoke-static { v4, v2 }, Ljava/util/Arrays;->equals([F[F)Z
    move-result v2
    if-nez v2, :L2
    return v3
  :L10
  .line 835
    instance-of v5, v4, [D
    if-eqz v5, :L11
    instance-of v5, v2, [D
    if-eqz v5, :L11
    check-cast v4, [D
    check-cast v2, [D
    invoke-static { v4, v2 }, Ljava/util/Arrays;->equals([D[D)Z
    move-result v2
    if-nez v2, :L2
    return v3
  :L11
  .line 836
    instance-of v5, v4, [C
    if-eqz v5, :L12
    instance-of v5, v2, [C
    if-eqz v5, :L12
    check-cast v4, [C
    check-cast v2, [C
    invoke-static { v4, v2 }, Ljava/util/Arrays;->equals([C[C)Z
    move-result v2
    if-nez v2, :L2
    return v3
  :L12
  .line 837
    instance-of v5, v4, [Z
    if-eqz v5, :L13
    instance-of v5, v2, [Z
    if-eqz v5, :L13
    check-cast v4, [Z
    check-cast v2, [Z
    invoke-static { v4, v2 }, Ljava/util/Arrays;->equals([Z[Z)Z
    move-result v2
    if-nez v2, :L2
    return v3
  :L13
  .line 840
    invoke-static { v4, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L2
  :L14
    return v3
  :L15
    return v0
.end method

.method private final static contentDeepHashCode$SavedStateReaderKt__SavedStateReader_androidKt(Landroid/os/Bundle;)I
  .registers 5
  .line 849
    invoke-virtual { p0 }, Landroid/os/Bundle;->keySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
    const/4 v1, 1
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L13
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
  .line 851
    invoke-virtual { p0, v2 }, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
  .line 853
    instance-of v3, v2, Landroid/os/Bundle;
    if-eqz v3, :L1
    check-cast v2, Landroid/os/Bundle;
    invoke-static { v2 }, Landroidx/savedstate/SavedStateReaderKt__SavedStateReader_androidKt;->contentDeepHashCode$SavedStateReaderKt__SavedStateReader_androidKt(Landroid/os/Bundle;)I
    move-result v2
    goto/16 :L12
  :L1
  .line 854
    instance-of v3, v2, [Ljava/lang/Object;
    if-eqz v3, :L2
    check-cast v2, [Ljava/lang/Object;
    invoke-static { v2 }, Lkotlin/collections/ArraysKt;->contentDeepHashCode([Ljava/lang/Object;)I
    move-result v2
    goto :L12
  :L2
  .line 857
    instance-of v3, v2, [B
    if-eqz v3, :L3
    check-cast v2, [B
    invoke-static { v2 }, Ljava/util/Arrays;->hashCode([B)I
    move-result v2
    goto :L12
  :L3
  .line 858
    instance-of v3, v2, [S
    if-eqz v3, :L4
    check-cast v2, [S
    invoke-static { v2 }, Ljava/util/Arrays;->hashCode([S)I
    move-result v2
    goto :L12
  :L4
  .line 859
    instance-of v3, v2, [I
    if-eqz v3, :L5
    check-cast v2, [I
    invoke-static { v2 }, Ljava/util/Arrays;->hashCode([I)I
    move-result v2
    goto :L12
  :L5
  .line 860
    instance-of v3, v2, [J
    if-eqz v3, :L6
    check-cast v2, [J
    invoke-static { v2 }, Ljava/util/Arrays;->hashCode([J)I
    move-result v2
    goto :L12
  :L6
  .line 861
    instance-of v3, v2, [F
    if-eqz v3, :L7
    check-cast v2, [F
    invoke-static { v2 }, Ljava/util/Arrays;->hashCode([F)I
    move-result v2
    goto :L12
  :L7
  .line 862
    instance-of v3, v2, [D
    if-eqz v3, :L8
    check-cast v2, [D
    invoke-static { v2 }, Ljava/util/Arrays;->hashCode([D)I
    move-result v2
    goto :L12
  :L8
  .line 863
    instance-of v3, v2, [C
    if-eqz v3, :L9
    check-cast v2, [C
    invoke-static { v2 }, Ljava/util/Arrays;->hashCode([C)I
    move-result v2
    goto :L12
  :L9
  .line 864
    instance-of v3, v2, [Z
    if-eqz v3, :L10
    check-cast v2, [Z
    invoke-static { v2 }, Ljava/util/Arrays;->hashCode([Z)I
    move-result v2
    goto :L12
  :L10
    if-eqz v2, :L11
  .line 867
    invoke-virtual { v2 }, Ljava/lang/Object;->hashCode()I
    move-result v2
    goto :L12
  :L11
    const/4 v2, 0
  :L12
    mul-int/lit8 v1, v1, 31
    add-int/2addr v1, v2
    goto/16 :L0
  :L13
    return v1
.end method

.method private final static contentDeepToString$SavedStateReaderKt__SavedStateReader_androidKt(Landroid/os/Bundle;Ljava/lang/StringBuilder;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/os/Bundle;",
      "Ljava/lang/StringBuilder;",
      "Ljava/util/List<",
      "Landroid/os/Bundle;",
      ">;)V"
    }
  .end annotation
  .registers 8
  .line 879
    invoke-interface { p2, p0 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 880
    const-string p0, "[...]"
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    return-void
  :L0
  .line 883
    move-object v0, p2
    check-cast v0, Ljava/util/Collection;
    invoke-interface { v0, p0 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    const/16 v0, 91
  .line 884
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 886
    invoke-virtual { p0 }, Landroid/os/Bundle;->keySet()Ljava/util/Set;
    move-result-object v0
    check-cast v0, Ljava/lang/Iterable;
    invoke-interface { v0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v0
    const/4 v1, 0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L15
    add-int/lit8 v2, v1, 1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    if-eqz v1, :L2
  .line 888
    const-string v1, ", "
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L2
  .line 890
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const/16 v4, 61
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 891
    invoke-virtual { p0, v3 }, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    if-nez v1, :L3
  .line 892
    const-string v1, "null"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto/16 :L14
  :L3
  .line 894
    instance-of v3, v1, Landroid/os/Bundle;
    if-eqz v3, :L4
    check-cast v1, Landroid/os/Bundle;
    invoke-static { v1, p1, p2 }, Landroidx/savedstate/SavedStateReaderKt__SavedStateReader_androidKt;->contentDeepToString$SavedStateReaderKt__SavedStateReader_androidKt(Landroid/os/Bundle;Ljava/lang/StringBuilder;Ljava/util/List;)V
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    goto/16 :L14
  :L4
  .line 895
    instance-of v3, v1, [Ljava/lang/Object;
    if-eqz v3, :L5
    check-cast v1, [Ljava/lang/Object;
    invoke-static { v1 }, Lkotlin/collections/ArraysKt;->contentDeepToString([Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto/16 :L14
  :L5
  .line 898
    instance-of v3, v1, [B
    const-string/jumbo v4, "toString(...)"
    if-eqz v3, :L6
    check-cast v1, [B
    invoke-static { v1 }, Ljava/util/Arrays;->toString([B)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto/16 :L14
  :L6
  .line 899
    instance-of v3, v1, [S
    if-eqz v3, :L7
    check-cast v1, [S
    invoke-static { v1 }, Ljava/util/Arrays;->toString([S)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto/16 :L14
  :L7
  .line 900
    instance-of v3, v1, [I
    if-eqz v3, :L8
    check-cast v1, [I
    invoke-static { v1 }, Ljava/util/Arrays;->toString([I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L14
  :L8
  .line 901
    instance-of v3, v1, [J
    if-eqz v3, :L9
    check-cast v1, [J
    invoke-static { v1 }, Ljava/util/Arrays;->toString([J)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L14
  :L9
  .line 902
    instance-of v3, v1, [F
    if-eqz v3, :L10
    check-cast v1, [F
    invoke-static { v1 }, Ljava/util/Arrays;->toString([F)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L14
  :L10
  .line 903
    instance-of v3, v1, [D
    if-eqz v3, :L11
    check-cast v1, [D
    invoke-static { v1 }, Ljava/util/Arrays;->toString([D)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L14
  :L11
  .line 904
    instance-of v3, v1, [C
    if-eqz v3, :L12
    check-cast v1, [C
    invoke-static { v1 }, Ljava/util/Arrays;->toString([C)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L14
  :L12
  .line 905
    instance-of v3, v1, [Z
    if-eqz v3, :L13
    check-cast v1, [Z
    invoke-static { v1 }, Ljava/util/Arrays;->toString([Z)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L14
  :L13
  .line 908
    invoke-virtual { v1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L14
    move v1, v2
    goto/16 :L1
  :L15
    const/16 p0, 93
  .line 912
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 913
    invoke-static { p2 }, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I
    move-result p0
    invoke-interface { p2, p0 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
    return-void
.end method
