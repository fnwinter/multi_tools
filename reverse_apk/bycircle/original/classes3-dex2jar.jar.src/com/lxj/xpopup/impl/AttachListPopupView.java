package com.lxj.xpopup.impl;

import android.content.Context;
import android.content.res.Resources;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.lxj.easyadapter.EasyAdapter;
import com.lxj.easyadapter.MultiItemTypeAdapter;
import com.lxj.easyadapter.ViewHolder;
import com.lxj.xpopup.R;
import com.lxj.xpopup.core.AttachPopupView;
import com.lxj.xpopup.interfaces.OnSelectListener;
import com.lxj.xpopup.util.XPopupUtils;
import com.lxj.xpopup.widget.VerticalRecyclerView;
import java.util.Arrays;
import java.util.List;

public class AttachListPopupView extends AttachPopupView {
  protected int bindItemLayoutId;
  
  protected int bindLayoutId;
  
  protected int contentGravity = 17;
  
  String[] data;
  
  int[] iconIds;
  
  RecyclerView recyclerView;
  
  private OnSelectListener selectListener;
  
  public AttachListPopupView(Context paramContext, int paramInt1, int paramInt2) {
    super(paramContext);
    this.bindLayoutId = paramInt1;
    this.bindItemLayoutId = paramInt2;
    addInnerContent();
  }
  
  protected void applyDarkTheme() {
    super.applyDarkTheme();
    ((VerticalRecyclerView)this.recyclerView).setupDivider(Boolean.valueOf(true));
  }
  
  protected void applyLightTheme() {
    super.applyLightTheme();
    ((VerticalRecyclerView)this.recyclerView).setupDivider(Boolean.valueOf(false));
  }
  
  protected void applyTheme() {
    if (this.bindLayoutId == 0) {
      int i;
      if (this.popupInfo.isDarkTheme) {
        applyDarkTheme();
      } else {
        applyLightTheme();
      } 
      FrameLayout frameLayout = this.attachPopupContainer;
      Resources resources = getResources();
      if (this.popupInfo.isDarkTheme) {
        i = R.color._xpopup_dark_color;
      } else {
        i = R.color._xpopup_light_color;
      } 
      frameLayout.setBackground(XPopupUtils.createDrawable(resources.getColor(i), this.popupInfo.borderRadius));
    } 
  }
  
  protected int getImplLayoutId() {
    int j = this.bindLayoutId;
    int i = j;
    if (j == 0)
      i = R.layout._xpopup_attach_impl_list; 
    return i;
  }
  
  protected void onCreate() {
    super.onCreate();
    RecyclerView recyclerView = (RecyclerView)findViewById(R.id.recyclerView);
    this.recyclerView = recyclerView;
    if (this.bindLayoutId != 0)
      recyclerView.setLayoutManager((RecyclerView.LayoutManager)new LinearLayoutManager(getContext())); 
    List<String> list = Arrays.asList(this.data);
    int j = this.bindItemLayoutId;
    int i = j;
    if (j == 0)
      i = R.layout._xpopup_adapter_text; 
    final EasyAdapter<String> adapter = new EasyAdapter<String>(list, i) {
        final AttachListPopupView this$0;
        
        protected void bind(ViewHolder param1ViewHolder, String param1String, int param1Int) {
          param1ViewHolder.setText(R.id.tv_text, param1String);
          ImageView imageView = (ImageView)param1ViewHolder.getViewOrNull(R.id.iv_image);
          if (AttachListPopupView.this.iconIds != null && AttachListPopupView.this.iconIds.length > param1Int) {
            if (imageView != null) {
              XPopupUtils.setVisible((View)imageView, true);
              imageView.setBackgroundResource(AttachListPopupView.this.iconIds[param1Int]);
            } 
          } else {
            XPopupUtils.setVisible((View)imageView, false);
          } 
          if (AttachListPopupView.this.bindItemLayoutId == 0) {
            if (AttachListPopupView.this.popupInfo.isDarkTheme) {
              ((TextView)param1ViewHolder.getView(R.id.tv_text)).setTextColor(AttachListPopupView.this.getResources().getColor(R.color._xpopup_white_color));
            } else {
              ((TextView)param1ViewHolder.getView(R.id.tv_text)).setTextColor(AttachListPopupView.this.getResources().getColor(R.color._xpopup_dark_color));
            } 
            ((LinearLayout)param1ViewHolder.getView(R.id._ll_temp)).setGravity(AttachListPopupView.this.contentGravity);
          } 
        }
      };
    easyAdapter.setOnItemClickListener((MultiItemTypeAdapter.OnItemClickListener)new MultiItemTypeAdapter.SimpleOnItemClickListener() {
          final AttachListPopupView this$0;
          
          final EasyAdapter val$adapter;
          
          public void onItemClick(View param1View, RecyclerView.ViewHolder param1ViewHolder, int param1Int) {
            if (AttachListPopupView.this.selectListener != null)
              AttachListPopupView.this.selectListener.onSelect(param1Int, adapter.getData().get(param1Int)); 
            if (AttachListPopupView.this.popupInfo.autoDismiss.booleanValue())
              AttachListPopupView.this.dismiss(); 
          }
        });
    this.recyclerView.setAdapter((RecyclerView.Adapter)easyAdapter);
    applyTheme();
  }
  
  public AttachListPopupView setContentGravity(int paramInt) {
    this.contentGravity = paramInt;
    return this;
  }
  
  public AttachListPopupView setOnSelectListener(OnSelectListener paramOnSelectListener) {
    this.selectListener = paramOnSelectListener;
    return this;
  }
  
  public AttachListPopupView setStringData(String[] paramArrayOfString, int[] paramArrayOfint) {
    this.data = paramArrayOfString;
    this.iconIds = paramArrayOfint;
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\impl\AttachListPopupView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */