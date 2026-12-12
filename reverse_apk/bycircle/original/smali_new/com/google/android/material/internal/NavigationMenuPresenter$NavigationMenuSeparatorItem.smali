.class Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuSeparatorItem;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuItem;
.source "NavigationMenuPresenter.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/internal/NavigationMenuPresenter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "NavigationMenuSeparatorItem"
.end annotation

.field private final paddingBottom:I

.field private final paddingTop:I

.method public constructor <init>(II)V
  .registers 3
  .line 945
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 946
    iput p1, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuSeparatorItem;->paddingTop:I
  .line 947
    iput p2, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuSeparatorItem;->paddingBottom:I
    return-void
.end method

.method public getPaddingBottom()I
  .registers 2
  .line 955
    iget v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuSeparatorItem;->paddingBottom:I
    return v0
.end method

.method public getPaddingTop()I
  .registers 2
  .line 951
    iget v0, p0, Lcom/google/android/material/internal/NavigationMenuPresenter$NavigationMenuSeparatorItem;->paddingTop:I
    return v0
.end method
