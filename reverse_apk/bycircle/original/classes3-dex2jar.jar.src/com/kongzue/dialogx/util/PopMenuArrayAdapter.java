package com.kongzue.dialogx.util;

import android.content.Context;
import android.content.res.ColorStateList;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.ImageView;
import android.widget.Space;
import android.widget.TextView;
import com.kongzue.dialogx.R;
import com.kongzue.dialogx.dialogs.PopMenu;
import com.kongzue.dialogx.interfaces.BaseDialog;
import java.util.ArrayList;
import java.util.List;

public class PopMenuArrayAdapter extends BaseAdapter {
  public Context context;
  
  LayoutInflater mInflater;
  
  public List<CharSequence> menuList;
  
  private PopMenu popMenu;
  
  public PopMenuArrayAdapter(PopMenu paramPopMenu, Context paramContext, List<CharSequence> paramList) {
    this.popMenu = paramPopMenu;
    this.menuList = paramList;
    this.context = paramContext;
    this.mInflater = LayoutInflater.from(paramContext);
  }
  
  private boolean isHaveProperties(int paramInt1, int paramInt2) {
    boolean bool;
    if ((paramInt1 & paramInt2) == paramInt2) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public int getCount() {
    if (this.menuList == null)
      this.menuList = new ArrayList<>(); 
    return this.menuList.size();
  }
  
  public Object getItem(int paramInt) {
    return this.menuList.get(paramInt);
  }
  
  public long getItemId(int paramInt) {
    return paramInt;
  }
  
  public List<CharSequence> getMenuList() {
    return this.menuList;
  }
  
  public View getView(int paramInt, View paramView, ViewGroup paramViewGroup) {
    ViewHolder viewHolder1;
    ViewHolder viewHolder2;
    int i;
    ViewHolder viewHolder3;
    if (paramView == null) {
      viewHolder1 = new ViewHolder();
      int j = R.layout.item_dialogx_material_context_menu_normal_text;
      i = j;
      if (this.popMenu.getStyle().popMenuSettings() != null) {
        int k = this.popMenu.getStyle().popMenuSettings().overrideMenuItemLayoutRes(this.popMenu.isLightTheme());
        i = j;
        if (k != 0)
          i = k; 
      } 
      View view = this.mInflater.inflate(i, null);
      viewHolder1.imgDialogxMenuIcon = (ImageView)view.findViewById(R.id.img_dialogx_menu_icon);
      viewHolder1.txtDialogxMenuText = (TextView)view.findViewById(R.id.txt_dialogx_menu_text);
      viewHolder1.spaceRightPadding = (Space)view.findViewById(R.id.space_dialogx_right_padding);
      view.setTag(viewHolder1);
      viewHolder3 = viewHolder1;
    } else {
      viewHolder3 = (ViewHolder)viewHolder1.getTag();
      viewHolder2 = viewHolder1;
    } 
    if (this.popMenu.getStyle().popMenuSettings() == null) {
      i = 0;
    } else {
      i = this.popMenu.getStyle().popMenuSettings().overrideMenuItemBackgroundRes(this.popMenu.isLightTheme(), paramInt, getCount(), false);
    } 
    if (i != 0)
      viewHolder2.setBackgroundResource(i); 
    viewHolder3.imgDialogxMenuIcon.setVisibility(8);
    viewHolder3.txtDialogxMenuText.setText(this.menuList.get(paramInt));
    if (this.popMenu.getStyle().popMenuSettings() != null && this.popMenu.getStyle().popMenuSettings().paddingVertical() != 0)
      if (paramInt == 0) {
        viewHolder2.setPadding(0, this.popMenu.getStyle().popMenuSettings().paddingVertical(), 0, 0);
      } else if (paramInt == getCount() - 1) {
        viewHolder2.setPadding(0, 0, 0, this.popMenu.getStyle().popMenuSettings().paddingVertical());
      } else {
        viewHolder2.setPadding(0, 0, 0, 0);
      }  
    if (this.popMenu.getMenuTextInfo() != null)
      BaseDialog.useTextInfo(viewHolder3.txtDialogxMenuText, this.popMenu.getMenuTextInfo()); 
    if (this.popMenu.isLightTheme()) {
      i = R.color.black90;
    } else {
      i = R.color.white90;
    } 
    viewHolder3.txtDialogxMenuText.setTextColor(this.context.getResources().getColor(i));
    if (this.popMenu.getOnIconChangeCallBack() != null) {
      paramInt = this.popMenu.getOnIconChangeCallBack().getIcon((BaseDialog)this.popMenu, paramInt, ((CharSequence)this.menuList.get(paramInt)).toString());
      boolean bool = this.popMenu.getOnIconChangeCallBack().isAutoTintIconInLightOrDarkMode();
      if (paramInt != 0) {
        viewHolder3.imgDialogxMenuIcon.setVisibility(0);
        viewHolder3.imgDialogxMenuIcon.setImageResource(paramInt);
        if ((isHaveProperties(viewHolder3.txtDialogxMenuText.getGravity(), 17) || isHaveProperties(viewHolder3.txtDialogxMenuText.getGravity(), 1)) && viewHolder3.spaceRightPadding != null)
          viewHolder3.spaceRightPadding.setVisibility(0); 
        if (bool)
          viewHolder3.imgDialogxMenuIcon.setImageTintList(ColorStateList.valueOf(this.context.getResources().getColor(i))); 
      } else {
        viewHolder3.imgDialogxMenuIcon.setVisibility(8);
        if (viewHolder3.spaceRightPadding != null)
          viewHolder3.spaceRightPadding.setVisibility(8); 
      } 
    } else {
      viewHolder3.imgDialogxMenuIcon.setVisibility(8);
      if (viewHolder3.spaceRightPadding != null)
        viewHolder3.spaceRightPadding.setVisibility(8); 
    } 
    return (View)viewHolder2;
  }
  
  class ViewHolder {
    ImageView imgDialogxMenuIcon;
    
    Space spaceRightPadding;
    
    final PopMenuArrayAdapter this$0;
    
    TextView txtDialogxMenuText;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\PopMenuArrayAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */