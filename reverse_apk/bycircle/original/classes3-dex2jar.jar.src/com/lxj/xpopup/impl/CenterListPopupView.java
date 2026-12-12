package com.lxj.xpopup.impl;

import android.content.Context;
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
import com.lxj.xpopup.core.CenterPopupView;
import com.lxj.xpopup.interfaces.OnSelectListener;
import com.lxj.xpopup.util.XPopupUtils;
import com.lxj.xpopup.widget.CheckView;
import com.lxj.xpopup.widget.VerticalRecyclerView;
import java.util.Arrays;
import java.util.List;

public class CenterListPopupView extends CenterPopupView {
  int checkedPosition = -1;
  
  String[] data;
  
  int[] iconIds;
  
  RecyclerView recyclerView;
  
  private OnSelectListener selectListener;
  
  CharSequence title;
  
  TextView tv_title;
  
  public CenterListPopupView(Context paramContext, int paramInt1, int paramInt2) {
    super(paramContext);
    this.bindLayoutId = paramInt1;
    this.bindItemLayoutId = paramInt2;
    addInnerContent();
  }
  
  protected void applyDarkTheme() {
    super.applyDarkTheme();
    ((VerticalRecyclerView)this.recyclerView).setupDivider(Boolean.valueOf(true));
    this.tv_title.setTextColor(getResources().getColor(R.color._xpopup_white_color));
    findViewById(R.id.xpopup_divider).setBackgroundColor(getResources().getColor(R.color._xpopup_list_dark_divider));
  }
  
  protected void applyLightTheme() {
    super.applyLightTheme();
    ((VerticalRecyclerView)this.recyclerView).setupDivider(Boolean.valueOf(false));
    this.tv_title.setTextColor(getResources().getColor(R.color._xpopup_dark_color));
    findViewById(R.id.xpopup_divider).setBackgroundColor(getResources().getColor(R.color._xpopup_list_divider));
  }
  
  protected int getImplLayoutId() {
    int i;
    if (this.bindLayoutId == 0) {
      i = R.layout._xpopup_center_impl_list;
    } else {
      i = this.bindLayoutId;
    } 
    return i;
  }
  
  protected int getMaxWidth() {
    int i;
    if (this.popupInfo == null)
      return 0; 
    if (this.popupInfo.maxWidth == 0) {
      i = super.getMaxWidth();
    } else {
      i = this.popupInfo.maxWidth;
    } 
    return i;
  }
  
  protected void onCreate() {
    int i;
    super.onCreate();
    this.recyclerView = (RecyclerView)findViewById(R.id.recyclerView);
    if (this.bindLayoutId != 0)
      this.recyclerView.setLayoutManager((RecyclerView.LayoutManager)new LinearLayoutManager(getContext())); 
    TextView textView = (TextView)findViewById(R.id.tv_title);
    this.tv_title = textView;
    if (textView != null)
      if (TextUtils.isEmpty(this.title)) {
        this.tv_title.setVisibility(8);
        if (findViewById(R.id.xpopup_divider) != null)
          findViewById(R.id.xpopup_divider).setVisibility(8); 
      } else {
        this.tv_title.setText(this.title);
      }  
    List<String> list = Arrays.asList(this.data);
    if (this.bindItemLayoutId == 0) {
      i = R.layout._xpopup_adapter_text_match;
    } else {
      i = this.bindItemLayoutId;
    } 
    final EasyAdapter<String> adapter = new EasyAdapter<String>(list, i) {
        final CenterListPopupView this$0;
        
        protected void bind(ViewHolder param1ViewHolder, String param1String, int param1Int) {
          TextView textView;
          param1ViewHolder.setText(R.id.tv_text, param1String);
          ImageView imageView = (ImageView)param1ViewHolder.getViewOrNull(R.id.iv_image);
          int[] arrayOfInt = CenterListPopupView.this.iconIds;
          byte b = 0;
          if (arrayOfInt != null && CenterListPopupView.this.iconIds.length > param1Int) {
            if (imageView != null) {
              imageView.setVisibility(0);
              imageView.setBackgroundResource(CenterListPopupView.this.iconIds[param1Int]);
            } 
          } else if (imageView != null) {
            imageView.setVisibility(8);
          } 
          if (CenterListPopupView.this.bindItemLayoutId == 0)
            if (CenterListPopupView.this.popupInfo.isDarkTheme) {
              ((TextView)param1ViewHolder.getView(R.id.tv_text)).setTextColor(CenterListPopupView.this.getResources().getColor(R.color._xpopup_white_color));
            } else {
              ((TextView)param1ViewHolder.getView(R.id.tv_text)).setTextColor(CenterListPopupView.this.getResources().getColor(R.color._xpopup_dark_color));
            }  
          if (CenterListPopupView.this.checkedPosition != -1) {
            if (param1ViewHolder.getViewOrNull(R.id.check_view) != null) {
              View view = param1ViewHolder.getView(R.id.check_view);
              if (param1Int != CenterListPopupView.this.checkedPosition)
                b = 8; 
              view.setVisibility(b);
              ((CheckView)param1ViewHolder.getView(R.id.check_view)).setColor(XPopup.getPrimaryColor());
            } 
            TextView textView1 = (TextView)param1ViewHolder.getView(R.id.tv_text);
            if (param1Int == CenterListPopupView.this.checkedPosition) {
              param1Int = XPopup.getPrimaryColor();
            } else {
              param1Int = CenterListPopupView.this.getResources().getColor(R.color._xpopup_title_color);
            } 
            textView1.setTextColor(param1Int);
            textView = (TextView)param1ViewHolder.getView(R.id.tv_text);
            if (XPopupUtils.isLayoutRtl(CenterListPopupView.this.getContext())) {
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
          final CenterListPopupView this$0;
          
          final EasyAdapter val$adapter;
          
          public void onItemClick(View param1View, RecyclerView.ViewHolder param1ViewHolder, int param1Int) {
            if (CenterListPopupView.this.selectListener != null && param1Int >= 0 && param1Int < adapter.getData().size())
              CenterListPopupView.this.selectListener.onSelect(param1Int, adapter.getData().get(param1Int)); 
            if (CenterListPopupView.this.checkedPosition != -1) {
              CenterListPopupView.this.checkedPosition = param1Int;
              adapter.notifyDataSetChanged();
            } 
            if (CenterListPopupView.this.popupInfo.autoDismiss.booleanValue())
              CenterListPopupView.this.dismiss(); 
          }
        });
    this.recyclerView.setAdapter((RecyclerView.Adapter)easyAdapter);
    applyTheme();
  }
  
  public CenterListPopupView setCheckedPosition(int paramInt) {
    this.checkedPosition = paramInt;
    RecyclerView recyclerView = this.recyclerView;
    if (recyclerView != null && recyclerView.getAdapter() != null)
      this.recyclerView.getAdapter().notifyDataSetChanged(); 
    return this;
  }
  
  public CenterListPopupView setOnSelectListener(OnSelectListener paramOnSelectListener) {
    this.selectListener = paramOnSelectListener;
    return this;
  }
  
  public CenterListPopupView setStringData(CharSequence paramCharSequence, String[] paramArrayOfString, int[] paramArrayOfint) {
    this.title = paramCharSequence;
    this.data = paramArrayOfString;
    this.iconIds = paramArrayOfint;
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\impl\CenterListPopupView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */