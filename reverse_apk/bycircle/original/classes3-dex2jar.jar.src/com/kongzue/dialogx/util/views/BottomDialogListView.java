package com.kongzue.dialogx.util.views;

import android.content.Context;
import android.content.res.Resources;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.widget.Adapter;
import android.widget.ListAdapter;
import android.widget.ListView;
import androidx.appcompat.view.ContextThemeWrapper;
import com.kongzue.dialogx.dialogs.BottomDialog;
import com.kongzue.dialogx.interfaces.BottomMenuListViewTouchEvent;

public class BottomDialogListView extends ListView {
  private BottomMenuListViewTouchEvent bottomMenuListViewTouchEvent;
  
  private BottomDialog.DialogImpl dialogImpl;
  
  private int mPosition;
  
  private int size = 1;
  
  private float touchDownY;
  
  public BottomDialogListView(Context paramContext) {
    super(paramContext);
  }
  
  public BottomDialogListView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  public BottomDialogListView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
  }
  
  public BottomDialogListView(BottomDialog.DialogImpl paramDialogImpl, Context paramContext) {
    super(paramContext);
    this.dialogImpl = paramDialogImpl;
    setVerticalScrollBarEnabled(false);
  }
  
  public BottomDialogListView(BottomDialog.DialogImpl paramDialogImpl, Context paramContext, int paramInt) {
    super((Context)new ContextThemeWrapper(paramContext, paramInt));
    this.dialogImpl = paramDialogImpl;
    setVerticalScrollBarEnabled(false);
  }
  
  private int dip2px(float paramFloat) {
    return (int)(paramFloat * (Resources.getSystem().getDisplayMetrics()).density + 0.5F);
  }
  
  public boolean dispatchTouchEvent(MotionEvent paramMotionEvent) {
    int i = paramMotionEvent.getActionMasked() & 0xFF;
    if (i == 0) {
      this.touchDownY = paramMotionEvent.getY();
      BottomMenuListViewTouchEvent bottomMenuListViewTouchEvent = this.bottomMenuListViewTouchEvent;
      if (bottomMenuListViewTouchEvent != null)
        bottomMenuListViewTouchEvent.down(paramMotionEvent); 
      this.mPosition = pointToPosition((int)paramMotionEvent.getX(), (int)paramMotionEvent.getY());
      return super.dispatchTouchEvent(paramMotionEvent);
    } 
    if (i == 2) {
      BottomMenuListViewTouchEvent bottomMenuListViewTouchEvent = this.bottomMenuListViewTouchEvent;
      if (bottomMenuListViewTouchEvent != null)
        bottomMenuListViewTouchEvent.move(paramMotionEvent); 
      if (Math.abs(this.touchDownY - paramMotionEvent.getY()) > dip2px(5.0F)) {
        paramMotionEvent.setAction(3);
        dispatchTouchEvent(paramMotionEvent);
        return false;
      } 
      return true;
    } 
    if (i == 1 || i == 3) {
      BottomMenuListViewTouchEvent bottomMenuListViewTouchEvent = this.bottomMenuListViewTouchEvent;
      if (bottomMenuListViewTouchEvent != null)
        bottomMenuListViewTouchEvent.up(paramMotionEvent); 
      if (pointToPosition((int)paramMotionEvent.getX(), (int)paramMotionEvent.getY()) == this.mPosition) {
        super.dispatchTouchEvent(paramMotionEvent);
      } else {
        setPressed(false);
        invalidate();
      } 
    } 
    return super.dispatchTouchEvent(paramMotionEvent);
  }
  
  public BottomMenuListViewTouchEvent getBottomMenuListViewTouchEvent() {
    return this.bottomMenuListViewTouchEvent;
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    super.onMeasure(paramInt1, View.MeasureSpec.makeMeasureSpec(536870911, -2147483648));
  }
  
  public void setAdapter(ListAdapter paramListAdapter) {
    this.size = paramListAdapter.getCount();
    super.setAdapter(paramListAdapter);
  }
  
  public BottomDialogListView setBottomMenuListViewTouchEvent(BottomMenuListViewTouchEvent paramBottomMenuListViewTouchEvent) {
    this.bottomMenuListViewTouchEvent = paramBottomMenuListViewTouchEvent;
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\views\BottomDialogListView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */