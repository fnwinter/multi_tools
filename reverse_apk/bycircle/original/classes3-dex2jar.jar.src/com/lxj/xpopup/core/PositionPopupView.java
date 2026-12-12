package com.lxj.xpopup.core;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import com.lxj.xpopup.R;
import com.lxj.xpopup.animator.PopupAnimator;
import com.lxj.xpopup.animator.ScaleAlphaAnimator;
import com.lxj.xpopup.enums.DragOrientation;
import com.lxj.xpopup.enums.PopupAnimation;
import com.lxj.xpopup.util.XPopupUtils;
import com.lxj.xpopup.widget.PositionPopupContainer;

public class PositionPopupView extends BasePopupView {
  PositionPopupContainer positionPopupContainer = (PositionPopupContainer)findViewById(R.id.positionPopupContainer);
  
  public PositionPopupView(Context paramContext) {
    super(paramContext);
    View view = LayoutInflater.from(getContext()).inflate(getImplLayoutId(), (ViewGroup)this.positionPopupContainer, false);
    this.positionPopupContainer.addView(view);
  }
  
  private void doPosition() {
    if (this.popupInfo == null)
      return; 
    if (this.popupInfo.isCenterHorizontal) {
      int i;
      if (!XPopupUtils.isLayoutRtl(getContext())) {
        i = XPopupUtils.getAppWidth(getContext()) - this.positionPopupContainer.getMeasuredWidth();
      } else {
        i = -(XPopupUtils.getAppWidth(getContext()) - this.positionPopupContainer.getMeasuredWidth());
      } 
      float f = i / 2.0F;
      this.positionPopupContainer.setTranslationX(f);
    } else {
      this.positionPopupContainer.setTranslationX(this.popupInfo.offsetX);
    } 
    this.positionPopupContainer.setTranslationY(this.popupInfo.offsetY);
    initAndStartAnimation();
  }
  
  protected void doMeasure() {
    super.doMeasure();
    XPopupUtils.applyPopupSize((ViewGroup)getPopupContentView(), getMaxWidth(), getMaxHeight(), getPopupWidth(), getPopupHeight(), new Runnable() {
          final PositionPopupView this$0;
          
          public void run() {
            PositionPopupView.this.doPosition();
          }
        });
  }
  
  protected DragOrientation getDragOrientation() {
    return DragOrientation.DragToUp;
  }
  
  protected final int getInnerLayoutId() {
    return R.layout._xpopup_position_popup_view;
  }
  
  protected PopupAnimator getPopupAnimator() {
    return (PopupAnimator)new ScaleAlphaAnimator(getPopupContentView(), getAnimationDuration(), PopupAnimation.ScaleAlphaFromCenter);
  }
  
  protected void initAndStartAnimation() {
    initAnimator();
    doShowAnimation();
    doAfterShow();
  }
  
  protected void initPopupContent() {
    super.initPopupContent();
    setClipChildren(false);
    setClipToPadding(false);
    this.positionPopupContainer.enableDrag = this.popupInfo.enableDrag;
    this.positionPopupContainer.dragOrientation = getDragOrientation();
    XPopupUtils.applyPopupSize((ViewGroup)getPopupContentView(), getMaxWidth(), getMaxHeight(), getPopupWidth(), getPopupHeight(), new Runnable() {
          final PositionPopupView this$0;
          
          public void run() {
            PositionPopupView.this.doPosition();
          }
        });
    this.positionPopupContainer.setOnPositionDragChangeListener(new PositionPopupContainer.OnPositionDragListener() {
          final PositionPopupView this$0;
          
          public void onDismiss() {
            PositionPopupView.this.dismiss();
          }
        });
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\core\PositionPopupView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */