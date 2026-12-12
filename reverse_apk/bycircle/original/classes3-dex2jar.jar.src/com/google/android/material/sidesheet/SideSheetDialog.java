package com.google.android.material.sidesheet;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.google.android.material.R;

public class SideSheetDialog extends SheetDialog<SideSheetCallback> {
  private static final int SIDE_SHEET_DIALOG_DEFAULT_THEME_RES;
  
  private static final int SIDE_SHEET_DIALOG_THEME_ATTR = R.attr.sideSheetDialogTheme;
  
  static {
    SIDE_SHEET_DIALOG_DEFAULT_THEME_RES = R.style.Theme_Material3_Light_SideSheetDialog;
  }
  
  public SideSheetDialog(Context paramContext) {
    this(paramContext, 0);
  }
  
  public SideSheetDialog(Context paramContext, int paramInt) {
    super(paramContext, paramInt, SIDE_SHEET_DIALOG_THEME_ATTR, SIDE_SHEET_DIALOG_DEFAULT_THEME_RES);
  }
  
  void addSheetCancelOnHideCallback(Sheet<SideSheetCallback> paramSheet) {
    paramSheet.addCallback(new SideSheetCallback() {
          final SideSheetDialog this$0;
          
          public void onSlide(View param1View, float param1Float) {}
          
          public void onStateChanged(View param1View, int param1Int) {
            if (param1Int == 5)
              SideSheetDialog.this.cancel(); 
          }
        });
  }
  
  public SideSheetBehavior<? extends View> getBehavior() {
    Sheet<SideSheetCallback> sheet = super.getBehavior();
    if (sheet instanceof SideSheetBehavior)
      return (SideSheetBehavior)sheet; 
    throw new IllegalStateException("The view is not associated with SideSheetBehavior");
  }
  
  Sheet<SideSheetCallback> getBehaviorFromSheet(FrameLayout paramFrameLayout) {
    return SideSheetBehavior.from(paramFrameLayout);
  }
  
  int getDialogId() {
    return R.id.m3_side_sheet;
  }
  
  int getLayoutResId() {
    return R.layout.m3_side_sheet_dialog;
  }
  
  int getStateOnStart() {
    return 3;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\sidesheet\SideSheetDialog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */