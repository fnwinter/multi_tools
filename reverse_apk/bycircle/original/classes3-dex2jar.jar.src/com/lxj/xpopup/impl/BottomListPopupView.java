package com.lxj.xpopup.impl;

import android.content.Context;
import android.graphics.Color;
import android.text.TextUtils;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.lxj.easyadapter.EasyAdapter;
import com.lxj.easyadapter.MultiItemTypeAdapter;
import com.lxj.easyadapter.ViewHolder;
import com.lxj.xpopup.R;
import com.lxj.xpopup.XPopup;
import com.lxj.xpopup.core.BottomPopupView;
import com.lxj.xpopup.interfaces.OnSelectListener;
import com.lxj.xpopup.util.XPopupUtils;
import com.lxj.xpopup.widget.CheckView;
import com.lxj.xpopup.widget.VerticalRecyclerView;
import java.util.Arrays;
import java.util.List;

public class BottomListPopupView extends BottomPopupView {
  protected int bindItemLayoutId;
  
  protected int bindLayoutId;
  
  int checkedPosition = -1;
  
  String[] data;
  
  int[] iconIds;
  
  RecyclerView recyclerView;
  
  private OnSelectListener selectListener;
  
  CharSequence title;
  
  TextView tv_cancel;
  
  TextView tv_title;
  
  View vv_divider;
  
  public BottomListPopupView(Context paramContext, int paramInt1, int paramInt2) {
    super(paramContext);
    this.bindLayoutId = paramInt1;
    this.bindItemLayoutId = paramInt2;
    addInnerContent();
  }
  
  protected void applyDarkTheme() {
    super.applyDarkTheme();
    ((VerticalRecyclerView)this.recyclerView).setupDivider(Boolean.valueOf(true));
    this.tv_title.setTextColor(getResources().getColor(R.color._xpopup_white_color));
    TextView textView = this.tv_cancel;
    if (textView != null)
      textView.setTextColor(getResources().getColor(R.color._xpopup_white_color)); 
    findViewById(R.id.xpopup_divider).setBackgroundColor(getResources().getColor(R.color._xpopup_list_dark_divider));
    View view = this.vv_divider;
    if (view != null)
      view.setBackgroundColor(Color.parseColor("#1B1B1B")); 
    getPopupImplView().setBackground(XPopupUtils.createDrawable(getResources().getColor(R.color._xpopup_dark_color), this.popupInfo.borderRadius, this.popupInfo.borderRadius, 0.0F, 0.0F));
  }
  
  protected void applyLightTheme() {
    super.applyLightTheme();
    ((VerticalRecyclerView)this.recyclerView).setupDivider(Boolean.valueOf(false));
    this.tv_title.setTextColor(getResources().getColor(R.color._xpopup_dark_color));
    TextView textView = this.tv_cancel;
    if (textView != null)
      textView.setTextColor(getResources().getColor(R.color._xpopup_dark_color)); 
    findViewById(R.id.xpopup_divider).setBackgroundColor(getResources().getColor(R.color._xpopup_list_divider));
    View view = this.vv_divider;
    if (view != null)
      view.setBackgroundColor(getResources().getColor(R.color._xpopup_white_color)); 
    getPopupImplView().setBackground(XPopupUtils.createDrawable(getResources().getColor(R.color._xpopup_light_color), this.popupInfo.borderRadius, this.popupInfo.borderRadius, 0.0F, 0.0F));
  }
  
  protected void applyTheme() {
    if (this.bindLayoutId == 0)
      if (this.popupInfo.isDarkTheme) {
        applyDarkTheme();
      } else {
        applyLightTheme();
      }  
  }
  
  protected int getImplLayoutId() {
    int j = this.bindLayoutId;
    int i = j;
    if (j == 0)
      i = R.layout._xpopup_bottom_impl_list; 
    return i;
  }
  
  protected void onCreate() {
    super.onCreate();
    RecyclerView recyclerView = (RecyclerView)findViewById(R.id.recyclerView);
    this.recyclerView = recyclerView;
    if (this.bindLayoutId != 0)
      recyclerView.setLayoutManager((RecyclerView.LayoutManager)new LinearLayoutManager(getContext())); 
    this.tv_title = (TextView)findViewById(R.id.tv_title);
    this.tv_cancel = (TextView)findViewById(R.id.tv_cancel);
    this.vv_divider = findViewById(R.id.vv_divider);
    TextView textView = this.tv_cancel;
    if (textView != null)
      textView.setOnClickListener(new View.OnClickListener() {
            final BottomListPopupView this$0;
            
            public void onClick(View param1View) {
              BottomListPopupView.this.dismiss();
            }
          }); 
    if (this.tv_title != null)
      if (TextUtils.isEmpty(this.title)) {
        this.tv_title.setVisibility(8);
        if (findViewById(R.id.xpopup_divider) != null)
          findViewById(R.id.xpopup_divider).setVisibility(8); 
      } else {
        this.tv_title.setText(this.title);
      }  
    List<String> list = Arrays.asList(this.data);
    int j = this.bindItemLayoutId;
    int i = j;
    if (j == 0)
      i = R.layout._xpopup_adapter_text_match; 
    final EasyAdapter<String> adapter = new EasyAdapter<String>(list, i) {
        final BottomListPopupView this$0;
        
        protected void bind(ViewHolder param1ViewHolder, String param1String, int param1Int) {
          TextView textView;
          param1ViewHolder.setText(R.id.tv_text, param1String);
          ImageView imageView = (ImageView)param1ViewHolder.getViewOrNull(R.id.iv_image);
          int[] arrayOfInt = BottomListPopupView.this.iconIds;
          byte b = 0;
          if (arrayOfInt != null && BottomListPopupView.this.iconIds.length > param1Int) {
            if (imageView != null) {
              imageView.setVisibility(0);
              imageView.setBackgroundResource(BottomListPopupView.this.iconIds[param1Int]);
            } 
          } else if (imageView != null) {
            imageView.setVisibility(8);
          } 
          if (BottomListPopupView.this.bindItemLayoutId == 0)
            if (BottomListPopupView.this.popupInfo.isDarkTheme) {
              ((TextView)param1ViewHolder.getView(R.id.tv_text)).setTextColor(BottomListPopupView.this.getResources().getColor(R.color._xpopup_white_color));
            } else {
              ((TextView)param1ViewHolder.getView(R.id.tv_text)).setTextColor(BottomListPopupView.this.getResources().getColor(R.color._xpopup_dark_color));
            }  
          if (BottomListPopupView.this.checkedPosition != -1) {
            if (param1ViewHolder.getViewOrNull(R.id.check_view) != null) {
              View view = param1ViewHolder.getView(R.id.check_view);
              if (param1Int != BottomListPopupView.this.checkedPosition)
                b = 8; 
              view.setVisibility(b);
              ((CheckView)param1ViewHolder.getView(R.id.check_view)).setColor(XPopup.getPrimaryColor());
            } 
            TextView textView1 = (TextView)param1ViewHolder.getView(R.id.tv_text);
            if (param1Int == BottomListPopupView.this.checkedPosition) {
              param1Int = XPopup.getPrimaryColor();
            } else {
              param1Int = BottomListPopupView.this.getResources().getColor(R.color._xpopup_title_color);
            } 
            textView1.setTextColor(param1Int);
            textView = (TextView)param1ViewHolder.getView(R.id.tv_text);
            if (XPopupUtils.isLayoutRtl(BottomListPopupView.this.getContext())) {
              param1Int = 8388613;
            } else {
              param1Int = 8388611;
            } 
            textView.setGravity(param1Int);
          } else {
            if (textView.getViewOrNull(R.id.check_view) != null)
              textView.getView(R.id.check_view).setVisibility(8); 
            ((TextView)textView.getView(R.id.tv_text)).setGravity(17);
          } 
        }
      };
    easyAdapter.setOnItemClickListener((MultiItemTypeAdapter.OnItemClickListener)new MultiItemTypeAdapter.SimpleOnItemClickListener() {
          final BottomListPopupView this$0;
          
          final EasyAdapter val$adapter;
          
          public void onItemClick(View param1View, RecyclerView.ViewHolder param1ViewHolder, int param1Int) {
            if (BottomListPopupView.this.selectListener != null)
              BottomListPopupView.this.selectListener.onSelect(param1Int, adapter.getData().get(param1Int)); 
            if (BottomListPopupView.this.checkedPosition != -1) {
              BottomListPopupView.this.checkedPosition = param1Int;
              adapter.notifyDataSetChanged();
            } 
            if (BottomListPopupView.this.popupInfo.autoDismiss.booleanValue())
              BottomListPopupView.this.dismiss(); 
          }
        });
    this.recyclerView.setAdapter((RecyclerView.Adapter)easyAdapter);
    applyTheme();
  }
  
  public BottomListPopupView setCheckedPosition(int paramInt) {
    this.checkedPosition = paramInt;
    return this;
  }
  
  public BottomListPopupView setOnSelectListener(OnSelectListener paramOnSelectListener) {
    this.selectListener = paramOnSelectListener;
    return this;
  }
  
  public BottomListPopupView setStringData(CharSequence paramCharSequence, String[] paramArrayOfString, int[] paramArrayOfint) {
    this.title = paramCharSequence;
    this.data = paramArrayOfString;
    this.iconIds = paramArrayOfint;
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\impl\BottomListPopupView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */