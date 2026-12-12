.class public interface abstract Lcom/aigestudio/wheelpicker/IWheelPicker;
.super Ljava/lang/Object;
.source "IWheelPicker.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/aigestudio/wheelpicker/IWheelPicker$Companion;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0007\n\u0002\u0010 \n\u0002\u0008\u000b\n\u0002\u0010\u000b\n\u0002\u0008\u0018\n\u0002\u0010\u000e\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008f\u0018\u0000 P2\u00020\u0001:\u0001PJ\u0008\u0010G\u001a\u00020\u0017H&J\u0012\u0010H\u001a\u00020I2\u0008\u0010J\u001a\u0004\u0018\u00010KH&J\u0012\u0010L\u001a\u00020I2\u0008\u0010J\u001a\u0004\u0018\u00010MH&J\u0010\u0010N\u001a\u00020I2\u0006\u0010O\u001a\u00020\u0017H&R\u0012\u0010\u0002\u001a\u00020\u0003X\u00a6\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0004\u0010\u0005R\u0018\u0010\u0006\u001a\u00020\u0003X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0007\u0010\u0005\"\u0004\u0008\u0008\u0010\tR\u001e\u0010\n\u001a\u0008\u0012\u0002\u0008\u0003\u0018\u00010\u000bX\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000fR\u0018\u0010\u0010\u001a\u00020\u0003X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0011\u0010\u0005\"\u0004\u0008\u0012\u0010\tR\u0018\u0010\u0013\u001a\u00020\u0003X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0014\u0010\u0005\"\u0004\u0008\u0015\u0010\tR\u0018\u0010\u0016\u001a\u00020\u0017X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0016\u0010\u0018\"\u0004\u0008\u0019\u0010\u001aR\u0018\u0010\u001b\u001a\u00020\u0017X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u001b\u0010\u0018\"\u0004\u0008\u001c\u0010\u001aR\u0018\u0010\u001d\u001a\u00020\u0017X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u001d\u0010\u0018\"\u0004\u0008\u001e\u0010\u001aR\u0018\u0010\u001f\u001a\u00020\u0017X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u001f\u0010\u0018\"\u0004\u0008 \u0010\u001aR\u0018\u0010!\u001a\u00020\u0017X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008!\u0010\u0018\"\u0004\u0008\"\u0010\u001aR\u0018\u0010#\u001a\u00020\u0003X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008$\u0010\u0005\"\u0004\u0008%\u0010\tR\u0018\u0010&\u001a\u00020\u0003X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008'\u0010\u0005\"\u0004\u0008(\u0010\tR\u0018\u0010)\u001a\u00020\u0003X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008*\u0010\u0005\"\u0004\u0008+\u0010\tR\u0018\u0010,\u001a\u00020\u0003X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008-\u0010\u0005\"\u0004\u0008.\u0010\tR\u001a\u0010/\u001a\u0004\u0018\u000100X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u00081\u00102\"\u0004\u00083\u00104R\u0018\u00105\u001a\u00020\u0003X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u00086\u0010\u0005\"\u0004\u00087\u0010\tR\u0018\u00108\u001a\u00020\u0003X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u00089\u0010\u0005\"\u0004\u0008:\u0010\tR\u0018\u0010;\u001a\u00020\u0003X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008<\u0010\u0005\"\u0004\u0008=\u0010\tR\u001a\u0010>\u001a\u0004\u0018\u00010?X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008@\u0010A\"\u0004\u0008B\u0010CR\u0018\u0010D\u001a\u00020\u0003X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008E\u0010\u0005\"\u0004\u0008F\u0010\t\u00a8\u0006Q"
  }
  d2 = {
    "Lcom/aigestudio/wheelpicker/IWheelPicker;",
    "",
    "currentItemPosition",
    "",
    "getCurrentItemPosition",
    "()I",
    "curtainColor",
    "getCurtainColor",
    "setCurtainColor",
    "(I)V",
    "data",
    "",
    "getData",
    "()Ljava/util/List;",
    "setData",
    "(Ljava/util/List;)V",
    "indicatorColor",
    "getIndicatorColor",
    "setIndicatorColor",
    "indicatorSize",
    "getIndicatorSize",
    "setIndicatorSize",
    "isAtmospheric",
    "",
    "()Z",
    "setAtmospheric",
    "(Z)V",
    "isCurtain",
    "setCurtain",
    "isCurved",
    "setCurved",
    "isCyclic",
    "setCyclic",
    "isIndicator",
    "setIndicator",
    "itemAlign",
    "getItemAlign",
    "setItemAlign",
    "itemSpace",
    "getItemSpace",
    "setItemSpace",
    "itemTextColor",
    "getItemTextColor",
    "setItemTextColor",
    "itemTextSize",
    "getItemTextSize",
    "setItemTextSize",
    "maximumWidthText",
    "",
    "getMaximumWidthText",
    "()Ljava/lang/String;",
    "setMaximumWidthText",
    "(Ljava/lang/String;)V",
    "maximumWidthTextPosition",
    "getMaximumWidthTextPosition",
    "setMaximumWidthTextPosition",
    "selectedItemPosition",
    "getSelectedItemPosition",
    "setSelectedItemPosition",
    "selectedItemTextColor",
    "getSelectedItemTextColor",
    "setSelectedItemTextColor",
    "typeface",
    "Landroid/graphics/Typeface;",
    "getTypeface",
    "()Landroid/graphics/Typeface;",
    "setTypeface",
    "(Landroid/graphics/Typeface;)V",
    "visibleItemCount",
    "getVisibleItemCount",
    "setVisibleItemCount",
    "hasSameWidth",
    "setOnItemSelectedListener",
    "",
    "listener",
    "Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;",
    "setOnWheelChangeListener",
    "Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;",
    "setSameWidth",
    "hasSameSize",
    "Companion",
    "WheelPicker_release"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field public final static ALIGN_CENTER:I = 0

.field public final static ALIGN_LEFT:I = 1

.field public final static ALIGN_RIGHT:I = 2

.field public final static Companion:Lcom/aigestudio/wheelpicker/IWheelPicker$Companion;

.method static constructor <clinit>()V
  .registers 1
    sget-object v0, Lcom/aigestudio/wheelpicker/IWheelPicker$Companion;->$$INSTANCE:Lcom/aigestudio/wheelpicker/IWheelPicker$Companion;
    sput-object v0, Lcom/aigestudio/wheelpicker/IWheelPicker;->Companion:Lcom/aigestudio/wheelpicker/IWheelPicker$Companion;
    return-void
.end method

.method public abstract getCurrentItemPosition()I
.end method

.method public abstract getCurtainColor()I
.end method

.method public abstract getData()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "*>;"
    }
  .end annotation
.end method

.method public abstract getIndicatorColor()I
.end method

.method public abstract getIndicatorSize()I
.end method

.method public abstract getItemAlign()I
.end method

.method public abstract getItemSpace()I
.end method

.method public abstract getItemTextColor()I
.end method

.method public abstract getItemTextSize()I
.end method

.method public abstract getMaximumWidthText()Ljava/lang/String;
.end method

.method public abstract getMaximumWidthTextPosition()I
.end method

.method public abstract getSelectedItemPosition()I
.end method

.method public abstract getSelectedItemTextColor()I
.end method

.method public abstract getTypeface()Landroid/graphics/Typeface;
.end method

.method public abstract getVisibleItemCount()I
.end method

.method public abstract hasSameWidth()Z
.end method

.method public abstract isAtmospheric()Z
.end method

.method public abstract isCurtain()Z
.end method

.method public abstract isCurved()Z
.end method

.method public abstract isCyclic()Z
.end method

.method public abstract isIndicator()Z
.end method

.method public abstract setAtmospheric(Z)V
.end method

.method public abstract setCurtain(Z)V
.end method

.method public abstract setCurtainColor(I)V
.end method

.method public abstract setCurved(Z)V
.end method

.method public abstract setCyclic(Z)V
.end method

.method public abstract setData(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "*>;)V"
    }
  .end annotation
.end method

.method public abstract setIndicator(Z)V
.end method

.method public abstract setIndicatorColor(I)V
.end method

.method public abstract setIndicatorSize(I)V
.end method

.method public abstract setItemAlign(I)V
.end method

.method public abstract setItemSpace(I)V
.end method

.method public abstract setItemTextColor(I)V
.end method

.method public abstract setItemTextSize(I)V
.end method

.method public abstract setMaximumWidthText(Ljava/lang/String;)V
.end method

.method public abstract setMaximumWidthTextPosition(I)V
.end method

.method public abstract setOnItemSelectedListener(Lcom/aigestudio/wheelpicker/WheelPicker$OnItemSelectedListener;)V
.end method

.method public abstract setOnWheelChangeListener(Lcom/aigestudio/wheelpicker/WheelPicker$OnWheelChangeListener;)V
.end method

.method public abstract setSameWidth(Z)V
.end method

.method public abstract setSelectedItemPosition(I)V
.end method

.method public abstract setSelectedItemTextColor(I)V
.end method

.method public abstract setTypeface(Landroid/graphics/Typeface;)V
.end method

.method public abstract setVisibleItemCount(I)V
.end method
