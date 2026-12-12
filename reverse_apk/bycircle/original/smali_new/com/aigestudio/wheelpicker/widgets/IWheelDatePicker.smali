.class public interface abstract Lcom/aigestudio/wheelpicker/widgets/IWheelDatePicker;
.super Ljava/lang/Object;
.source "IWheelDatePicker.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008f\u0018\u00002\u00020\u0001J\u0012\u0010&\u001a\u00020'2\u0008\u0010(\u001a\u0004\u0018\u00010)H&R\u0012\u0010\u0002\u001a\u00020\u0003X\u00a6\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0004\u0010\u0005R\u0018\u0010\u0006\u001a\u00020\u0007X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000bR\u0018\u0010\u000c\u001a\u00020\u0007X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\r\u0010\t\"\u0004\u0008\u000e\u0010\u000bR\u0018\u0010\u000f\u001a\u00020\u0007X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0010\u0010\t\"\u0004\u0008\u0011\u0010\u000bR\u0014\u0010\u0012\u001a\u0004\u0018\u00010\u0013X\u00a6\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0014\u0010\u0015R\u0014\u0010\u0016\u001a\u0004\u0018\u00010\u0013X\u00a6\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0017\u0010\u0015R\u0014\u0010\u0018\u001a\u0004\u0018\u00010\u0013X\u00a6\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0019\u0010\u0015R\u0014\u0010\u001a\u001a\u0004\u0018\u00010\u001bX\u00a6\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u001c\u0010\u001dR\u0014\u0010\u001e\u001a\u0004\u0018\u00010\u001fX\u00a6\u0004\u00a2\u0006\u0006\u001a\u0004\u0008 \u0010!R\u0014\u0010\"\u001a\u0004\u0018\u00010#X\u00a6\u0004\u00a2\u0006\u0006\u001a\u0004\u0008$\u0010%\u00a8\u0006*"
  }
  d2 = {
    "Lcom/aigestudio/wheelpicker/widgets/IWheelDatePicker;",
    "",
    "currentDate",
    "Ljava/util/Date;",
    "getCurrentDate",
    "()Ljava/util/Date;",
    "itemAlignDay",
    "",
    "getItemAlignDay",
    "()I",
    "setItemAlignDay",
    "(I)V",
    "itemAlignMonth",
    "getItemAlignMonth",
    "setItemAlignMonth",
    "itemAlignYear",
    "getItemAlignYear",
    "setItemAlignYear",
    "textViewDay",
    "Landroid/widget/TextView;",
    "getTextViewDay",
    "()Landroid/widget/TextView;",
    "textViewMonth",
    "getTextViewMonth",
    "textViewYear",
    "getTextViewYear",
    "wheelDayPicker",
    "Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;",
    "getWheelDayPicker",
    "()Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;",
    "wheelMonthPicker",
    "Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;",
    "getWheelMonthPicker",
    "()Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;",
    "wheelYearPicker",
    "Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;",
    "getWheelYearPicker",
    "()Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;",
    "setOnDateSelectedListener",
    "",
    "listener",
    "Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker$OnDateSelectedListener;",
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

.method public abstract getCurrentDate()Ljava/util/Date;
.end method

.method public abstract getItemAlignDay()I
.end method

.method public abstract getItemAlignMonth()I
.end method

.method public abstract getItemAlignYear()I
.end method

.method public abstract getTextViewDay()Landroid/widget/TextView;
.end method

.method public abstract getTextViewMonth()Landroid/widget/TextView;
.end method

.method public abstract getTextViewYear()Landroid/widget/TextView;
.end method

.method public abstract getWheelDayPicker()Lcom/aigestudio/wheelpicker/widgets/WheelDayPicker;
.end method

.method public abstract getWheelMonthPicker()Lcom/aigestudio/wheelpicker/widgets/WheelMonthPicker;
.end method

.method public abstract getWheelYearPicker()Lcom/aigestudio/wheelpicker/widgets/WheelYearPicker;
.end method

.method public abstract setItemAlignDay(I)V
.end method

.method public abstract setItemAlignMonth(I)V
.end method

.method public abstract setItemAlignYear(I)V
.end method

.method public abstract setOnDateSelectedListener(Lcom/aigestudio/wheelpicker/widgets/WheelDatePicker$OnDateSelectedListener;)V
.end method
