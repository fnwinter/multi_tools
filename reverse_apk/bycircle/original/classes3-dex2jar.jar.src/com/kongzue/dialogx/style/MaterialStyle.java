package com.kongzue.dialogx.style;

import android.content.Context;
import com.kongzue.dialogx.R;
import com.kongzue.dialogx.interfaces.DialogXStyle;
import com.kongzue.dialogx.interfaces.ProgressViewInterface;
import com.kongzue.dialogx.util.views.ProgressView;

public class MaterialStyle extends DialogXStyle {
  public static MaterialStyle style() {
    return new MaterialStyle();
  }
  
  public int enterAnimResId() {
    return R.anim.anim_dialogx_default_enter;
  }
  
  public int exitAnimResId() {
    return R.anim.anim_dialogx_default_exit;
  }
  
  public int[] horizontalButtonOrder() {
    return new int[] { 3, 4, 2, 1 };
  }
  
  public int layout(boolean paramBoolean) {
    int i;
    if (paramBoolean) {
      i = R.layout.layout_dialogx_material;
    } else {
      i = R.layout.layout_dialogx_material_dark;
    } 
    return i;
  }
  
  public DialogXStyle.BlurBackgroundSetting messageDialogBlurSettings() {
    return null;
  }
  
  public DialogXStyle.BottomDialogRes overrideBottomDialogRes() {
    return new DialogXStyle.BottomDialogRes() {
        final MaterialStyle this$0;
        
        public float overrideBottomDialogMaxHeight() {
          return 0.6F;
        }
        
        public int overrideDialogLayout(boolean param1Boolean) {
          int i;
          if (param1Boolean) {
            i = R.layout.layout_dialogx_bottom_material;
          } else {
            i = R.layout.layout_dialogx_bottom_material_dark;
          } 
          return i;
        }
        
        public int overrideMenuDividerDrawableRes(boolean param1Boolean) {
          int i;
          if (param1Boolean) {
            i = R.drawable.rect_dialogx_material_menu_split_divider;
          } else {
            i = R.drawable.rect_dialogx_material_menu_split_divider_night;
          } 
          return i;
        }
        
        public int overrideMenuDividerHeight(boolean param1Boolean) {
          return 1;
        }
        
        public int overrideMenuItemLayout(boolean param1Boolean1, int param1Int1, int param1Int2, boolean param1Boolean2) {
          return 0;
        }
        
        public int overrideMenuTextColor(boolean param1Boolean) {
          int i;
          if (param1Boolean) {
            i = R.color.black90;
          } else {
            i = R.color.white90;
          } 
          return i;
        }
        
        public int overrideMultiSelectionImage(boolean param1Boolean1, boolean param1Boolean2) {
          int i;
          if (param1Boolean2) {
            i = R.mipmap.img_dialogx_bottom_menu_material_item_multi_selection;
          } else {
            i = R.mipmap.img_dialogx_bottom_menu_material_item_non_multi_select;
          } 
          return i;
        }
        
        public int overrideSelectionImage(boolean param1Boolean1, boolean param1Boolean2) {
          int i;
          if (param1Boolean2) {
            i = R.mipmap.img_dialogx_bottom_menu_material_item_selection;
          } else {
            i = R.mipmap.img_dialogx_bottom_menu_material_item_non_select;
          } 
          return i;
        }
        
        public int overrideSelectionMenuBackgroundColor(boolean param1Boolean) {
          return 0;
        }
        
        public boolean selectionImageTint(boolean param1Boolean) {
          return false;
        }
        
        public boolean touchSlide() {
          return true;
        }
      };
  }
  
  public DialogXStyle.HorizontalButtonRes overrideHorizontalButtonRes() {
    return new DialogXStyle.HorizontalButtonRes() {
        final MaterialStyle this$0;
        
        public int overrideHorizontalCancelButtonBackgroundRes(int param1Int, boolean param1Boolean) {
          if (param1Boolean) {
            param1Int = R.drawable.button_dialogx_material_light;
          } else {
            param1Int = R.drawable.button_dialogx_material_night;
          } 
          return param1Int;
        }
        
        public int overrideHorizontalOkButtonBackgroundRes(int param1Int, boolean param1Boolean) {
          if (param1Boolean) {
            param1Int = R.drawable.button_dialogx_material_light;
          } else {
            param1Int = R.drawable.button_dialogx_material_night;
          } 
          return param1Int;
        }
        
        public int overrideHorizontalOtherButtonBackgroundRes(int param1Int, boolean param1Boolean) {
          if (param1Boolean) {
            param1Int = R.drawable.button_dialogx_material_light;
          } else {
            param1Int = R.drawable.button_dialogx_material_night;
          } 
          return param1Int;
        }
      };
  }
  
  public DialogXStyle.VerticalButtonRes overrideVerticalButtonRes() {
    return new DialogXStyle.VerticalButtonRes() {
        final MaterialStyle this$0;
        
        public int overrideVerticalCancelButtonBackgroundRes(int param1Int, boolean param1Boolean) {
          if (param1Boolean) {
            param1Int = R.drawable.button_dialogx_material_light;
          } else {
            param1Int = R.drawable.button_dialogx_material_night;
          } 
          return param1Int;
        }
        
        public int overrideVerticalOkButtonBackgroundRes(int param1Int, boolean param1Boolean) {
          if (param1Boolean) {
            param1Int = R.drawable.button_dialogx_material_light;
          } else {
            param1Int = R.drawable.button_dialogx_material_night;
          } 
          return param1Int;
        }
        
        public int overrideVerticalOtherButtonBackgroundRes(int param1Int, boolean param1Boolean) {
          if (param1Boolean) {
            param1Int = R.drawable.button_dialogx_material_light;
          } else {
            param1Int = R.drawable.button_dialogx_material_night;
          } 
          return param1Int;
        }
      };
  }
  
  public DialogXStyle.WaitTipRes overrideWaitTipRes() {
    return new DialogXStyle.WaitTipRes() {
        final MaterialStyle this$0;
        
        public boolean blurBackground() {
          return false;
        }
        
        public int overrideBackgroundColorRes(boolean param1Boolean) {
          return 0;
        }
        
        public int overrideRadiusPx() {
          return -1;
        }
        
        public int overrideTextColorRes(boolean param1Boolean) {
          int i;
          if (param1Boolean) {
            i = R.color.white;
          } else {
            i = R.color.black;
          } 
          return i;
        }
        
        public int overrideWaitLayout(boolean param1Boolean) {
          return R.layout.layout_dialogx_wait;
        }
        
        public ProgressViewInterface overrideWaitView(Context param1Context, boolean param1Boolean) {
          return (ProgressViewInterface)new ProgressView(param1Context);
        }
      };
  }
  
  public DialogXStyle.PopMenuSettings popMenuSettings() {
    return new DialogXStyle.PopMenuSettings() {
        final MaterialStyle this$0;
        
        public int backgroundMaskColorRes() {
          return 0;
        }
        
        public DialogXStyle.BlurBackgroundSetting blurBackgroundSettings() {
          return null;
        }
        
        public int layout(boolean param1Boolean) {
          int i;
          if (param1Boolean) {
            i = R.layout.layout_dialogx_popmenu_material;
          } else {
            i = R.layout.layout_dialogx_popmenu_material_dark;
          } 
          return i;
        }
        
        public int overrideMenuDividerDrawableRes(boolean param1Boolean) {
          return 0;
        }
        
        public int overrideMenuDividerHeight(boolean param1Boolean) {
          return 0;
        }
        
        public int overrideMenuItemBackgroundRes(boolean param1Boolean1, int param1Int1, int param1Int2, boolean param1Boolean2) {
          return 0;
        }
        
        public int overrideMenuItemLayoutRes(boolean param1Boolean) {
          return 0;
        }
        
        public int overrideMenuTextColor(boolean param1Boolean) {
          int i;
          if (param1Boolean) {
            i = R.color.black90;
          } else {
            i = R.color.white90;
          } 
          return i;
        }
        
        public int overrideSelectionMenuBackgroundColor(boolean param1Boolean) {
          return 0;
        }
        
        public int paddingVertical() {
          return 0;
        }
        
        public boolean selectionImageTint(boolean param1Boolean) {
          return false;
        }
      };
  }
  
  public DialogXStyle.PopNotificationSettings popNotificationSettings() {
    return new DialogXStyle.PopNotificationSettings() {
        final MaterialStyle this$0;
        
        public DialogXStyle.PopNotificationSettings.ALIGN align() {
          return DialogXStyle.PopNotificationSettings.ALIGN.TOP;
        }
        
        public int enterAnimResId(boolean param1Boolean) {
          return R.anim.anim_dialogx_notification_enter;
        }
        
        public int exitAnimResId(boolean param1Boolean) {
          return R.anim.anim_dialogx_notification_exit;
        }
        
        public int layout(boolean param1Boolean) {
          int i;
          if (param1Boolean) {
            i = R.layout.layout_dialogx_popnotification_material;
          } else {
            i = R.layout.layout_dialogx_popnotification_material_dark;
          } 
          return i;
        }
        
        public boolean tintIcon() {
          return false;
        }
      };
  }
  
  public DialogXStyle.PopTipSettings popTipSettings() {
    return new DialogXStyle.PopTipSettings() {
        final MaterialStyle this$0;
        
        public DialogXStyle.PopTipSettings.ALIGN align() {
          return DialogXStyle.PopTipSettings.ALIGN.BOTTOM;
        }
        
        public int enterAnimResId(boolean param1Boolean) {
          return R.anim.anim_dialogx_default_enter;
        }
        
        public int exitAnimResId(boolean param1Boolean) {
          return R.anim.anim_dialogx_default_exit;
        }
        
        public int layout(boolean param1Boolean) {
          int i;
          if (param1Boolean) {
            i = R.layout.layout_dialogx_poptip_material;
          } else {
            i = R.layout.layout_dialogx_poptip_material_dark;
          } 
          return i;
        }
        
        public boolean tintIcon() {
          return true;
        }
      };
  }
  
  public int splitColorRes(boolean paramBoolean) {
    return 0;
  }
  
  public int splitWidthPx() {
    return 1;
  }
  
  public int[] verticalButtonOrder() {
    return new int[] { 1, 3, 2 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\style\MaterialStyle.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */