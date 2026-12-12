package com.previewlibrary;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import androidx.fragment.app.Fragment;
import com.previewlibrary.loader.VideoClickListener;
import com.previewlibrary.view.BasePhotoFragment;
import java.util.ArrayList;
import java.util.List;

public final class GPreviewBuilder {
  private Class className;
  
  private Intent intent;
  
  private Activity mContext;
  
  private VideoClickListener videoClickListener;
  
  private GPreviewBuilder(Activity paramActivity) {
    this.mContext = paramActivity;
    this.intent = new Intent();
  }
  
  public static GPreviewBuilder from(Activity paramActivity) {
    return new GPreviewBuilder(paramActivity);
  }
  
  public static GPreviewBuilder from(Fragment paramFragment) {
    return new GPreviewBuilder((Activity)paramFragment.getActivity());
  }
  
  public GPreviewBuilder setCurrentIndex(int paramInt) {
    this.intent.putExtra("position", paramInt);
    return this;
  }
  
  public <T extends com.previewlibrary.enitity.IThumbViewInfo> GPreviewBuilder setData(List<T> paramList) {
    this.intent.putParcelableArrayListExtra("imagePaths", new ArrayList<>(paramList));
    return this;
  }
  
  public GPreviewBuilder setDrag(boolean paramBoolean) {
    this.intent.putExtra("isDrag", paramBoolean);
    return this;
  }
  
  public GPreviewBuilder setDrag(boolean paramBoolean, float paramFloat) {
    this.intent.putExtra("isDrag", paramBoolean);
    this.intent.putExtra("sensitivity", paramFloat);
    return this;
  }
  
  public GPreviewBuilder setDuration(int paramInt) {
    this.intent.putExtra("duration", paramInt);
    return this;
  }
  
  public GPreviewBuilder setFullscreen(boolean paramBoolean) {
    this.intent.putExtra("isFullscreen", paramBoolean);
    return this;
  }
  
  public GPreviewBuilder setIsScale(boolean paramBoolean) {
    this.intent.putExtra("isScale", paramBoolean);
    return this;
  }
  
  public GPreviewBuilder setOnVideoPlayerListener(VideoClickListener paramVideoClickListener) {
    this.videoClickListener = paramVideoClickListener;
    return this;
  }
  
  public <E extends com.previewlibrary.enitity.IThumbViewInfo> GPreviewBuilder setSingleData(E paramE) {
    ArrayList<E> arrayList = new ArrayList();
    arrayList.add(paramE);
    this.intent.putParcelableArrayListExtra("imagePaths", arrayList);
    return this;
  }
  
  public GPreviewBuilder setSingleFling(boolean paramBoolean) {
    this.intent.putExtra("isSingleFling", paramBoolean);
    return this;
  }
  
  public GPreviewBuilder setSingleShowType(boolean paramBoolean) {
    this.intent.putExtra("isShow", paramBoolean);
    return this;
  }
  
  public GPreviewBuilder setType(IndicatorType paramIndicatorType) {
    this.intent.putExtra("type", paramIndicatorType);
    return this;
  }
  
  public GPreviewBuilder setUserFragment(Class<? extends BasePhotoFragment> paramClass) {
    this.intent.putExtra("className", paramClass);
    return this;
  }
  
  public void start() {
    Class clazz = this.className;
    if (clazz == null) {
      this.intent.setClass((Context)this.mContext, GPreviewActivity.class);
    } else {
      this.intent.setClass((Context)this.mContext, clazz);
    } 
    BasePhotoFragment.listener = this.videoClickListener;
    this.mContext.startActivity(this.intent);
    this.mContext.overridePendingTransition(0, 0);
    this.intent = null;
    this.mContext = null;
  }
  
  public GPreviewBuilder to(Class paramClass) {
    this.className = paramClass;
    this.intent.setClass((Context)this.mContext, paramClass);
    return this;
  }
  
  public GPreviewBuilder to(Class paramClass, Bundle paramBundle) {
    this.className = paramClass;
    this.intent.setClass((Context)this.mContext, paramClass);
    this.intent.putExtras(paramBundle);
    return this;
  }
  
  public enum IndicatorType {
    Dot, Number;
    
    private static final IndicatorType[] $VALUES;
    
    static {
      IndicatorType indicatorType1 = new IndicatorType("Dot", 0);
      Dot = indicatorType1;
      IndicatorType indicatorType2 = new IndicatorType("Number", 1);
      Number = indicatorType2;
      $VALUES = new IndicatorType[] { indicatorType1, indicatorType2 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\previewlibrary\GPreviewBuilder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */