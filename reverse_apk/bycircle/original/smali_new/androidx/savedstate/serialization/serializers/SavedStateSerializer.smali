.class public final Landroidx/savedstate/serialization/serializers/SavedStateSerializer;
.super Ljava/lang/Object;
.implements Lkotlinx/serialization/KSerializer;
.source "BuiltInSerializer.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lkotlinx/serialization/KSerializer<",
    "Landroid/os/Bundle;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nBuiltInSerializer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BuiltInSerializer.kt\nandroidx/savedstate/serialization/serializers/SavedStateSerializer\n+ 2 SavedState.kt\nandroidx/savedstate/SavedStateKt__SavedStateKt\n*L\n1#1,87:1\n106#2:88\n106#2:89\n90#2:90\n*S KotlinDebug\n*F\n+ 1 BuiltInSerializer.kt\nandroidx/savedstate/serialization/serializers/SavedStateSerializer\n*L\n55#1:88\n57#1:89\n70#1:90\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u000c\u0012\u0008\u0012\u00060\u0002j\u0002`\u00030\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J!\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\n\u0010\u000e\u001a\u00060\u0002j\u0002`\u0003H\u0016\u00a2\u0006\u0002\u0010\u000fJ\u0019\u0010\u0010\u001a\u00060\u0002j\u0002`\u00032\u0006\u0010\u0011\u001a\u00020\u0012H\u0016\u00a2\u0006\u0002\u0010\u0013R\u0014\u0010\u0006\u001a\u00020\u0007X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\t\u00a8\u0006\u0014"
  }
  d2 = {
    "Landroidx/savedstate/serialization/serializers/SavedStateSerializer;",
    "Lkotlinx/serialization/KSerializer;",
    "Landroid/os/Bundle;",
    "Landroidx/savedstate/SavedState;",
    "<init>",
    "()V",
    "descriptor",
    "Lkotlinx/serialization/descriptors/SerialDescriptor;",
    "getDescriptor",
    "()Lkotlinx/serialization/descriptors/SerialDescriptor;",
    "serialize",
    "",
    "encoder",
    "Lkotlinx/serialization/encoding/Encoder;",
    "value",
    "(Lkotlinx/serialization/encoding/Encoder;Landroid/os/Bundle;)V",
    "deserialize",
    "decoder",
    "Lkotlinx/serialization/encoding/Decoder;",
    "(Lkotlinx/serialization/encoding/Decoder;)Landroid/os/Bundle;",
    "savedstate_release"
  }
  k = 1
  mv = {
    2,
    0,
    0
  }
  xi = 48
.end annotation

.field public final static INSTANCE:Landroidx/savedstate/serialization/serializers/SavedStateSerializer;

.field private final static descriptor:Lkotlinx/serialization/descriptors/SerialDescriptor;

.method static constructor <clinit>()V
  .registers 4
    new-instance v0, Landroidx/savedstate/serialization/serializers/SavedStateSerializer;
    invoke-direct { v0 }, Landroidx/savedstate/serialization/serializers/SavedStateSerializer;-><init>()V
    sput-object v0, Landroidx/savedstate/serialization/serializers/SavedStateSerializer;->INSTANCE:Landroidx/savedstate/serialization/serializers/SavedStateSerializer;
    const/4 v0, 0
  .line 47
    new-array v0, v0, [Lkotlinx/serialization/descriptors/SerialDescriptor;
    const/4 v1, 0
    const/4 v2, 4
    const-string v3, "androidx.savedstate.SavedState"
    invoke-static { v3, v0, v1, v2, v1 }, Lkotlinx/serialization/descriptors/SerialDescriptorsKt;->buildClassSerialDescriptor$default(Ljava/lang/String;[Lkotlinx/serialization/descriptors/SerialDescriptor;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lkotlinx/serialization/descriptors/SerialDescriptor;
    move-result-object v0
    sput-object v0, Landroidx/savedstate/serialization/serializers/SavedStateSerializer;->descriptor:Lkotlinx/serialization/descriptors/SerialDescriptor;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 44
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public deserialize(Lkotlinx/serialization/encoding/Decoder;)Landroid/os/Bundle;
  .registers 4
    const-string v0, "decoder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 63
    instance-of v0, p1, Landroidx/savedstate/serialization/SavedStateDecoder;
    if-eqz v0, :L1
  .line 66
    check-cast p1, Landroidx/savedstate/serialization/SavedStateDecoder;
  .line 67
    invoke-virtual { p1 }, Landroidx/savedstate/serialization/SavedStateDecoder;->getKey$savedstate_release()Ljava/lang/String;
    move-result-object v0
    const-string v1, ""
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 68
    invoke-virtual { p1 }, Landroidx/savedstate/serialization/SavedStateDecoder;->getSavedState$savedstate_release()Landroid/os/Bundle;
    move-result-object p1
    return-object p1
  :L0
  .line 70
    invoke-virtual { p1 }, Landroidx/savedstate/serialization/SavedStateDecoder;->getSavedState$savedstate_release()Landroid/os/Bundle;
    move-result-object v0
  .line 90
    invoke-static { v0 }, Landroidx/savedstate/SavedStateReader;->constructor\u002dimpl(Landroid/os/Bundle;)Landroid/os/Bundle;
    move-result-object v0
  .line 70
    invoke-virtual { p1 }, Landroidx/savedstate/serialization/SavedStateDecoder;->getKey$savedstate_release()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1 }, Landroidx/savedstate/SavedStateReader;->getSavedState\u002dimpl(Landroid/os/Bundle;Ljava/lang/String;)Landroid/os/Bundle;
    move-result-object p1
    return-object p1
  :L1
  .line 64
    sget-object v0, Landroidx/savedstate/serialization/serializers/SavedStateSerializer;->INSTANCE:Landroidx/savedstate/serialization/serializers/SavedStateSerializer;
    invoke-virtual { v0 }, Landroidx/savedstate/serialization/serializers/SavedStateSerializer;->getDescriptor()Lkotlinx/serialization/descriptors/SerialDescriptor;
    move-result-object v0
    invoke-interface { v0 }, Lkotlinx/serialization/descriptors/SerialDescriptor;->getSerialName()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/savedstate/serialization/serializers/BuiltInSerializerKt;->decoderErrorMessage(Ljava/lang/String;Lkotlinx/serialization/encoding/Decoder;)Ljava/lang/String;
    move-result-object p1
  .line 63
    new-instance v0, Ljava/lang/IllegalArgumentException;
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public bridge synthetic deserialize(Lkotlinx/serialization/encoding/Decoder;)Ljava/lang/Object;
  .registers 2
  .line 44
    invoke-virtual { p0, p1 }, Landroidx/savedstate/serialization/serializers/SavedStateSerializer;->deserialize(Lkotlinx/serialization/encoding/Decoder;)Landroid/os/Bundle;
    move-result-object p1
    return-object p1
.end method

.method public getDescriptor()Lkotlinx/serialization/descriptors/SerialDescriptor;
  .registers 2
  .line 46
    sget-object v0, Landroidx/savedstate/serialization/serializers/SavedStateSerializer;->descriptor:Lkotlinx/serialization/descriptors/SerialDescriptor;
    return-object v0
.end method

.method public serialize(Lkotlinx/serialization/encoding/Encoder;Landroid/os/Bundle;)V
  .registers 5
    const-string v0, "encoder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string/jumbo v0, "value"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 50
    instance-of v0, p1, Landroidx/savedstate/serialization/SavedStateEncoder;
    if-eqz v0, :L1
  .line 53
    check-cast p1, Landroidx/savedstate/serialization/SavedStateEncoder;
  .line 54
    invoke-virtual { p1 }, Landroidx/savedstate/serialization/SavedStateEncoder;->getKey$savedstate_release()Ljava/lang/String;
    move-result-object v0
    const-string v1, ""
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 55
    invoke-virtual { p1 }, Landroidx/savedstate/serialization/SavedStateEncoder;->getSavedState$savedstate_release()Landroid/os/Bundle;
    move-result-object p1
  .line 88
    invoke-static { p1 }, Landroidx/savedstate/SavedStateWriter;->constructor\u002dimpl(Landroid/os/Bundle;)Landroid/os/Bundle;
    move-result-object p1
  .line 55
    invoke-static { p1, p2 }, Landroidx/savedstate/SavedStateWriter;->putAll\u002dimpl(Landroid/os/Bundle;Landroid/os/Bundle;)V
    return-void
  :L0
  .line 57
    invoke-virtual { p1 }, Landroidx/savedstate/serialization/SavedStateEncoder;->getSavedState$savedstate_release()Landroid/os/Bundle;
    move-result-object v0
  .line 89
    invoke-static { v0 }, Landroidx/savedstate/SavedStateWriter;->constructor\u002dimpl(Landroid/os/Bundle;)Landroid/os/Bundle;
    move-result-object v0
  .line 57
    invoke-virtual { p1 }, Landroidx/savedstate/serialization/SavedStateEncoder;->getKey$savedstate_release()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1, p2 }, Landroidx/savedstate/SavedStateWriter;->putSavedState\u002dimpl(Landroid/os/Bundle;Ljava/lang/String;Landroid/os/Bundle;)V
    return-void
  :L1
  .line 51
    sget-object p2, Landroidx/savedstate/serialization/serializers/SavedStateSerializer;->INSTANCE:Landroidx/savedstate/serialization/serializers/SavedStateSerializer;
    invoke-virtual { p2 }, Landroidx/savedstate/serialization/serializers/SavedStateSerializer;->getDescriptor()Lkotlinx/serialization/descriptors/SerialDescriptor;
    move-result-object p2
    invoke-interface { p2 }, Lkotlinx/serialization/descriptors/SerialDescriptor;->getSerialName()Ljava/lang/String;
    move-result-object p2
    invoke-static { p2, p1 }, Landroidx/savedstate/serialization/serializers/BuiltInSerializerKt;->encoderErrorMessage(Ljava/lang/String;Lkotlinx/serialization/encoding/Encoder;)Ljava/lang/String;
    move-result-object p1
  .line 50
    new-instance p2, Ljava/lang/IllegalArgumentException;
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p2
.end method

.method public bridge synthetic serialize(Lkotlinx/serialization/encoding/Encoder;Ljava/lang/Object;)V
  .registers 3
  .line 44
    check-cast p2, Landroid/os/Bundle;
    invoke-virtual { p0, p1, p2 }, Landroidx/savedstate/serialization/serializers/SavedStateSerializer;->serialize(Lkotlinx/serialization/encoding/Encoder;Landroid/os/Bundle;)V
    return-void
.end method
