.class Lcom/kyleduo/switchbutton/SwitchButton$SavedState;
.super Landroid/view/View$BaseSavedState;
.source "SwitchButton.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kyleduo/switchbutton/SwitchButton;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "SavedState"
.end annotation

.field public final static CREATOR:Landroid/os/Parcelable$Creator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/os/Parcelable$Creator<",
      "Lcom/kyleduo/switchbutton/SwitchButton$SavedState;",
      ">;"
    }
  .end annotation
.end field

.field offText:Ljava/lang/CharSequence;

.field onText:Ljava/lang/CharSequence;

.method static constructor <clinit>()V
  .registers 1
  .line 1182
    new-instance v0, Lcom/kyleduo/switchbutton/SwitchButton$SavedState$1;
    invoke-direct { v0 }, Lcom/kyleduo/switchbutton/SwitchButton$SavedState$1;-><init>()V
    sput-object v0, Lcom/kyleduo/switchbutton/SwitchButton$SavedState;->CREATOR:Landroid/os/Parcelable$Creator;
    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
  .registers 3
  .line 1170
    invoke-direct { p0, p1 }, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcel;)V
  .line 1171
    sget-object v0, Landroid/text/TextUtils;->CHAR_SEQUENCE_CREATOR:Landroid/os/Parcelable$Creator;
    invoke-interface { v0, p1 }, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    iput-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton$SavedState;->onText:Ljava/lang/CharSequence;
  .line 1172
    sget-object v0, Landroid/text/TextUtils;->CHAR_SEQUENCE_CREATOR:Landroid/os/Parcelable$Creator;
    invoke-interface { v0, p1 }, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    iput-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton$SavedState;->offText:Ljava/lang/CharSequence;
    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/kyleduo/switchbutton/SwitchButton$1;)V
  .registers 3
  .line 1161
    invoke-direct { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton$SavedState;-><init>(Landroid/os/Parcel;)V
    return-void
.end method

.method constructor <init>(Landroid/os/Parcelable;)V
  .registers 2
  .line 1166
    invoke-direct { p0, p1 }, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcelable;)V
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
  .registers 4
  .line 1177
    invoke-super { p0, p1, p2 }, Landroid/view/View$BaseSavedState;->writeToParcel(Landroid/os/Parcel;I)V
  .line 1178
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton$SavedState;->onText:Ljava/lang/CharSequence;
    invoke-static { v0, p1, p2 }, Landroid/text/TextUtils;->writeToParcel(Ljava/lang/CharSequence;Landroid/os/Parcel;I)V
  .line 1179
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton$SavedState;->offText:Ljava/lang/CharSequence;
    invoke-static { v0, p1, p2 }, Landroid/text/TextUtils;->writeToParcel(Ljava/lang/CharSequence;Landroid/os/Parcel;I)V
    return-void
.end method
