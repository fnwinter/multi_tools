.class public final Landroidx/savedstate/serialization/SavedStateEncoder_androidKt;
.super Ljava/lang/Object;
.source "SavedStateEncoder.android.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0016\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u001a-\u0010\u0000\u001a\u00020\u0001\"\u0004\u0008\u0000\u0010\u0002*\u00020\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u0002H\u00020\u00052\u0006\u0010\u0006\u001a\u0002H\u0002H\u0000\u00a2\u0006\u0002\u0010\u0007\u00a8\u0006\u0008"
  }
  d2 = {
    "encodeFormatSpecificTypesOnPlatform",
    "",
    "T",
    "Landroidx/savedstate/serialization/SavedStateEncoder;",
    "strategy",
    "Lkotlinx/serialization/SerializationStrategy;",
    "value",
    "(Landroidx/savedstate/serialization/SavedStateEncoder;Lkotlinx/serialization/SerializationStrategy;Ljava/lang/Object;)Z",
    "savedstate_release"
  }
  k = 2
  mv = {
    2,
    0,
    0
  }
  xi = 48
.end annotation

.method public final static encodeFormatSpecificTypesOnPlatform(Landroidx/savedstate/serialization/SavedStateEncoder;Lkotlinx/serialization/SerializationStrategy;Ljava/lang/Object;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Landroidx/savedstate/serialization/SavedStateEncoder;",
      "Lkotlinx/serialization/SerializationStrategy<",
      "-TT;>;TT;)Z"
    }
  .end annotation
  .registers 4
    const-string v0, "<this>"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "strategy"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 38
    invoke-interface { p1 }, Lkotlinx/serialization/SerializationStrategy;->getDescriptor()Lkotlinx/serialization/descriptors/SerialDescriptor;
    move-result-object p1
  .line 39
    invoke-static { }, Landroidx/savedstate/serialization/SavedStateCodecUtils_androidKt;->getPolymorphicCharSequenceDescriptor()Lkotlinx/serialization/descriptors/SerialDescriptor;
    move-result-object v0
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 40
    sget-object p1, Landroidx/savedstate/serialization/serializers/CharSequenceSerializer;->INSTANCE:Landroidx/savedstate/serialization/serializers/CharSequenceSerializer;
    check-cast p0, Lkotlinx/serialization/encoding/Encoder;
    const-string v0, "null cannot be cast to non-null type kotlin.CharSequence"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p2, Ljava/lang/CharSequence;
    invoke-virtual { p1, p0, p2 }, Landroidx/savedstate/serialization/serializers/CharSequenceSerializer;->serialize(Lkotlinx/serialization/encoding/Encoder;Ljava/lang/CharSequence;)V
    goto/16 :L14
  :L0
  .line 41
    invoke-static { }, Landroidx/savedstate/serialization/SavedStateCodecUtils_androidKt;->getPolymorphicParcelableDescriptor()Lkotlinx/serialization/descriptors/SerialDescriptor;
    move-result-object v0
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 42
    sget-object p1, Landroidx/savedstate/serialization/serializers/DefaultParcelableSerializer;->INSTANCE:Landroidx/savedstate/serialization/serializers/DefaultParcelableSerializer;
    check-cast p0, Lkotlinx/serialization/encoding/Encoder;
    const-string v0, "null cannot be cast to non-null type android.os.Parcelable"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p2, Landroid/os/Parcelable;
    invoke-virtual { p1, p0, p2 }, Landroidx/savedstate/serialization/serializers/DefaultParcelableSerializer;->serialize(Lkotlinx/serialization/encoding/Encoder;Landroid/os/Parcelable;)V
    goto/16 :L14
  :L1
  .line 43
    invoke-static { }, Landroidx/savedstate/serialization/SavedStateCodecUtils_androidKt;->getPolymorphicJavaSerializableDescriptor()Lkotlinx/serialization/descriptors/SerialDescriptor;
    move-result-object v0
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
  .line 44
    sget-object p1, Landroidx/savedstate/serialization/serializers/DefaultJavaSerializableSerializer;->INSTANCE:Landroidx/savedstate/serialization/serializers/DefaultJavaSerializableSerializer;
    check-cast p0, Lkotlinx/serialization/encoding/Encoder;
    const-string v0, "null cannot be cast to non-null type java.io.Serializable"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p2, Ljava/io/Serializable;
    invoke-virtual { p1, p0, p2 }, Landroidx/savedstate/serialization/serializers/DefaultJavaSerializableSerializer;->serialize(Lkotlinx/serialization/encoding/Encoder;Ljava/io/Serializable;)V
    goto/16 :L14
  :L2
  .line 45
    invoke-static { }, Landroidx/savedstate/serialization/SavedStateCodecUtils_androidKt;->getPolymorphicIBinderDescriptor()Lkotlinx/serialization/descriptors/SerialDescriptor;
    move-result-object v0
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
    sget-object p1, Landroidx/savedstate/serialization/serializers/IBinderSerializer;->INSTANCE:Landroidx/savedstate/serialization/serializers/IBinderSerializer;
    check-cast p0, Lkotlinx/serialization/encoding/Encoder;
    const-string v0, "null cannot be cast to non-null type android.os.IBinder"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p2, Landroid/os/IBinder;
    invoke-virtual { p1, p0, p2 }, Landroidx/savedstate/serialization/serializers/IBinderSerializer;->serialize(Lkotlinx/serialization/encoding/Encoder;Landroid/os/IBinder;)V
    goto/16 :L14
  :L3
  .line 46
    invoke-static { }, Landroidx/savedstate/serialization/SavedStateCodecUtils_androidKt;->getCharSequenceArrayDescriptor()Lkotlinx/serialization/descriptors/SerialDescriptor;
    move-result-object v0
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L13
  .line 47
    invoke-static { }, Landroidx/savedstate/serialization/SavedStateCodecUtils_androidKt;->getPolymorphicCharSequenceArrayDescriptor()Lkotlinx/serialization/descriptors/SerialDescriptor;
    move-result-object v0
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L4
    goto/16 :L13
  :L4
  .line 49
    invoke-static { }, Landroidx/savedstate/serialization/SavedStateCodecUtils_androidKt;->getCharSequenceListDescriptor()Lkotlinx/serialization/descriptors/SerialDescriptor;
    move-result-object v0
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L12
  .line 50
    invoke-static { }, Landroidx/savedstate/serialization/SavedStateCodecUtils_androidKt;->getPolymorphicCharSequenceListDescriptor()Lkotlinx/serialization/descriptors/SerialDescriptor;
    move-result-object v0
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L5
    goto/16 :L12
  :L5
  .line 52
    invoke-static { }, Landroidx/savedstate/serialization/SavedStateCodecUtils_androidKt;->getParcelableArrayDescriptor()Lkotlinx/serialization/descriptors/SerialDescriptor;
    move-result-object v0
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L11
  .line 53
    invoke-static { }, Landroidx/savedstate/serialization/SavedStateCodecUtils_androidKt;->getPolymorphicParcelableArrayDescriptor()Lkotlinx/serialization/descriptors/SerialDescriptor;
    move-result-object v0
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L6
    goto :L11
  :L6
  .line 55
    invoke-static { }, Landroidx/savedstate/serialization/SavedStateCodecUtils_androidKt;->getParcelableListDescriptor()Lkotlinx/serialization/descriptors/SerialDescriptor;
    move-result-object v0
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L10
  .line 56
    invoke-static { }, Landroidx/savedstate/serialization/SavedStateCodecUtils_androidKt;->getPolymorphicParcelableListDescriptor()Lkotlinx/serialization/descriptors/SerialDescriptor;
    move-result-object v0
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L7
    goto :L10
  :L7
  .line 58
    invoke-static { }, Landroidx/savedstate/serialization/SavedStateCodecUtils_androidKt;->getSparseParcelableArrayDescriptor()Lkotlinx/serialization/descriptors/SerialDescriptor;
    move-result-object v0
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L9
  .line 59
    invoke-static { }, Landroidx/savedstate/serialization/SavedStateCodecUtils_androidKt;->getPolymorphicSparseParcelableArrayDescriptor()Lkotlinx/serialization/descriptors/SerialDescriptor;
    move-result-object v0
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L9
  .line 60
    invoke-static { }, Landroidx/savedstate/serialization/SavedStateCodecUtils_androidKt;->getNullablePolymorphicSparseParcelableArrayDescriptor()Lkotlinx/serialization/descriptors/SerialDescriptor;
    move-result-object v0
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L8
    goto :L9
  :L8
    const/4 p0, 0
    return p0
  :L9
  .line 61
    sget-object p1, Landroidx/savedstate/serialization/serializers/SparseParcelableArraySerializer;->INSTANCE:Landroidx/savedstate/serialization/serializers/SparseParcelableArraySerializer;
  .line 62
    check-cast p0, Lkotlinx/serialization/encoding/Encoder;
  .line 63
    const-string v0, "null cannot be cast to non-null type android.util.SparseArray<android.os.Parcelable>"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p2, Landroid/util/SparseArray;
  .line 61
    invoke-virtual { p1, p0, p2 }, Landroidx/savedstate/serialization/serializers/SparseParcelableArraySerializer;->serialize(Lkotlinx/serialization/encoding/Encoder;Landroid/util/SparseArray;)V
    goto :L14
  :L10
  .line 57
    sget-object p1, Landroidx/savedstate/serialization/serializers/ParcelableListSerializer;->INSTANCE:Landroidx/savedstate/serialization/serializers/ParcelableListSerializer;
    check-cast p0, Lkotlinx/serialization/encoding/Encoder;
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<android.os.Parcelable>"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p2, Ljava/util/List;
    invoke-virtual { p1, p0, p2 }, Landroidx/savedstate/serialization/serializers/ParcelableListSerializer;->serialize(Lkotlinx/serialization/encoding/Encoder;Ljava/util/List;)V
    goto :L14
  :L11
  .line 54
    sget-object p1, Landroidx/savedstate/serialization/serializers/ParcelableArraySerializer;->INSTANCE:Landroidx/savedstate/serialization/serializers/ParcelableArraySerializer;
    check-cast p0, Lkotlinx/serialization/encoding/Encoder;
    const-string v0, "null cannot be cast to non-null type kotlin.Array<android.os.Parcelable>"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p2, [Landroid/os/Parcelable;
    invoke-virtual { p1, p0, p2 }, Landroidx/savedstate/serialization/serializers/ParcelableArraySerializer;->serialize(Lkotlinx/serialization/encoding/Encoder;[Landroid/os/Parcelable;)V
    goto :L14
  :L12
  .line 51
    sget-object p1, Landroidx/savedstate/serialization/serializers/CharSequenceListSerializer;->INSTANCE:Landroidx/savedstate/serialization/serializers/CharSequenceListSerializer;
    check-cast p0, Lkotlinx/serialization/encoding/Encoder;
    const-string v0, "null cannot be cast to non-null type kotlin.collections.List<kotlin.CharSequence>"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p2, Ljava/util/List;
    invoke-virtual { p1, p0, p2 }, Landroidx/savedstate/serialization/serializers/CharSequenceListSerializer;->serialize(Lkotlinx/serialization/encoding/Encoder;Ljava/util/List;)V
    goto :L14
  :L13
  .line 48
    sget-object p1, Landroidx/savedstate/serialization/serializers/CharSequenceArraySerializer;->INSTANCE:Landroidx/savedstate/serialization/serializers/CharSequenceArraySerializer;
    check-cast p0, Lkotlinx/serialization/encoding/Encoder;
    const-string v0, "null cannot be cast to non-null type kotlin.Array<kotlin.CharSequence>"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p2, [Ljava/lang/CharSequence;
    invoke-virtual { p1, p0, p2 }, Landroidx/savedstate/serialization/serializers/CharSequenceArraySerializer;->serialize(Lkotlinx/serialization/encoding/Encoder;[Ljava/lang/CharSequence;)V
  :L14
    const/4 p0, 1
    return p0
.end method
