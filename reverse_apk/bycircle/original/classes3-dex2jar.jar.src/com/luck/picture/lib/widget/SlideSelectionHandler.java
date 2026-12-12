package com.luck.picture.lib.widget;

import java.util.HashSet;
import java.util.Set;

public class SlideSelectionHandler implements SlideSelectTouchListener.OnAdvancedSlideSelectListener {
  private HashSet<Integer> mOriginalSelection;
  
  private final ISelectionHandler mSelectionHandler;
  
  private ISelectionStartFinishedListener mStartFinishedListener;
  
  public SlideSelectionHandler(ISelectionHandler paramISelectionHandler) {
    this.mSelectionHandler = paramISelectionHandler;
    this.mStartFinishedListener = null;
  }
  
  private void checkedChangeSelection(int paramInt1, int paramInt2, boolean paramBoolean) {
    this.mSelectionHandler.changeSelection(paramInt1, paramInt2, paramBoolean, false);
  }
  
  public void onSelectChange(int paramInt1, int paramInt2, boolean paramBoolean) {
    while (paramInt1 <= paramInt2) {
      boolean bool;
      if (paramBoolean != this.mOriginalSelection.contains(Integer.valueOf(paramInt1))) {
        bool = true;
      } else {
        bool = false;
      } 
      checkedChangeSelection(paramInt1, paramInt1, bool);
      paramInt1++;
    } 
  }
  
  public void onSelectionFinished(int paramInt) {
    this.mOriginalSelection = null;
    ISelectionStartFinishedListener iSelectionStartFinishedListener = this.mStartFinishedListener;
    if (iSelectionStartFinishedListener != null)
      iSelectionStartFinishedListener.onSelectionFinished(paramInt); 
  }
  
  public void onSelectionStarted(int paramInt) {
    this.mOriginalSelection = new HashSet<>();
    Set<Integer> set = this.mSelectionHandler.getSelection();
    if (set != null)
      this.mOriginalSelection.addAll(set); 
    boolean bool = this.mOriginalSelection.contains(Integer.valueOf(paramInt));
    this.mSelectionHandler.changeSelection(paramInt, paramInt, this.mOriginalSelection.contains(Integer.valueOf(paramInt)) ^ true, true);
    ISelectionStartFinishedListener iSelectionStartFinishedListener = this.mStartFinishedListener;
    if (iSelectionStartFinishedListener != null)
      iSelectionStartFinishedListener.onSelectionStarted(paramInt, bool); 
  }
  
  public SlideSelectionHandler withStartFinishedListener(ISelectionStartFinishedListener paramISelectionStartFinishedListener) {
    this.mStartFinishedListener = paramISelectionStartFinishedListener;
    return this;
  }
  
  public static interface ISelectionHandler {
    void changeSelection(int param1Int1, int param1Int2, boolean param1Boolean1, boolean param1Boolean2);
    
    Set<Integer> getSelection();
  }
  
  public static interface ISelectionStartFinishedListener {
    void onSelectionFinished(int param1Int);
    
    void onSelectionStarted(int param1Int, boolean param1Boolean);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\widget\SlideSelectionHandler.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */