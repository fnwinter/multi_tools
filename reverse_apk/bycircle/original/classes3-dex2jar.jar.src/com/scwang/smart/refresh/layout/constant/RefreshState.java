package com.scwang.smart.refresh.layout.constant;

public enum RefreshState {
  LoadFinish, LoadReleased, Loading, None, PullDownCanceled, PullDownToRefresh, PullUpCanceled, PullUpToLoad, RefreshFinish, RefreshReleased, Refreshing, ReleaseToLoad, ReleaseToRefresh, ReleaseToTwoLevel, TwoLevel, TwoLevelFinish, TwoLevelReleased;
  
  private static final RefreshState[] $VALUES;
  
  public final boolean isDragging;
  
  public final boolean isFinishing;
  
  public final boolean isFooter;
  
  public final boolean isHeader;
  
  public final boolean isOpening;
  
  public final boolean isReleaseToOpening;
  
  public final boolean isTwoLevel;
  
  static {
    RefreshState refreshState10 = new RefreshState("None", 0, 0, false, false, false, false, false);
    None = refreshState10;
    RefreshState refreshState4 = new RefreshState("PullDownToRefresh", 1, 1, true, false, false, false, false);
    PullDownToRefresh = refreshState4;
    RefreshState refreshState8 = new RefreshState("PullUpToLoad", 2, 2, true, false, false, false, false);
    PullUpToLoad = refreshState8;
    RefreshState refreshState11 = new RefreshState("PullDownCanceled", 3, 1, false, false, false, false, false);
    PullDownCanceled = refreshState11;
    RefreshState refreshState12 = new RefreshState("PullUpCanceled", 4, 2, false, false, false, false, false);
    PullUpCanceled = refreshState12;
    RefreshState refreshState9 = new RefreshState("ReleaseToRefresh", 5, 1, true, false, false, false, true);
    ReleaseToRefresh = refreshState9;
    RefreshState refreshState14 = new RefreshState("ReleaseToLoad", 6, 2, true, false, false, false, true);
    ReleaseToLoad = refreshState14;
    RefreshState refreshState2 = new RefreshState("ReleaseToTwoLevel", 7, 1, true, false, false, true, true);
    ReleaseToTwoLevel = refreshState2;
    RefreshState refreshState5 = new RefreshState("TwoLevelReleased", 8, 1, false, false, false, true, false);
    TwoLevelReleased = refreshState5;
    RefreshState refreshState13 = new RefreshState("RefreshReleased", 9, 1, false, false, false, false, false);
    RefreshReleased = refreshState13;
    RefreshState refreshState6 = new RefreshState("LoadReleased", 10, 2, false, false, false, false, false);
    LoadReleased = refreshState6;
    RefreshState refreshState16 = new RefreshState("Refreshing", 11, 1, false, true, false, false, false);
    Refreshing = refreshState16;
    RefreshState refreshState7 = new RefreshState("Loading", 12, 2, false, true, false, false, false);
    Loading = refreshState7;
    RefreshState refreshState15 = new RefreshState("TwoLevel", 13, 1, false, true, false, true, false);
    TwoLevel = refreshState15;
    RefreshState refreshState17 = new RefreshState("RefreshFinish", 14, 1, false, false, true, false, false);
    RefreshFinish = refreshState17;
    RefreshState refreshState1 = new RefreshState("LoadFinish", 15, 2, false, false, true, false, false);
    LoadFinish = refreshState1;
    RefreshState refreshState3 = new RefreshState("TwoLevelFinish", 16, 1, false, false, true, true, false);
    TwoLevelFinish = refreshState3;
    $VALUES = new RefreshState[] { 
        refreshState10, refreshState4, refreshState8, refreshState11, refreshState12, refreshState9, refreshState14, refreshState2, refreshState5, refreshState13, 
        refreshState6, refreshState16, refreshState7, refreshState15, refreshState17, refreshState1, refreshState3 };
  }
  
  RefreshState(int paramInt1, boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3, boolean paramBoolean4, boolean paramBoolean5) {
    boolean bool2 = false;
    if (paramInt1 == 1) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    this.isHeader = bool1;
    boolean bool1 = bool2;
    if (paramInt1 == 2)
      bool1 = true; 
    this.isFooter = bool1;
    this.isDragging = paramBoolean1;
    this.isOpening = paramBoolean2;
    this.isFinishing = paramBoolean3;
    this.isTwoLevel = paramBoolean4;
    this.isReleaseToOpening = paramBoolean5;
  }
  
  public RefreshState toFooter() {
    return (this.isHeader && !this.isTwoLevel) ? values()[ordinal() + 1] : this;
  }
  
  public RefreshState toHeader() {
    return (this.isFooter && !this.isTwoLevel) ? values()[ordinal() - 1] : this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\layout\constant\RefreshState.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */