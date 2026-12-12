package com.aigestudio.wheelpicker.widgets;

import android.content.Context;
import android.content.res.AssetManager;
import android.graphics.Color;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import com.aigestudio.wheelpicker.WheelPicker;
import com.aigestudio.wheelpicker.model.City;
import com.aigestudio.wheelpicker.model.Province;
import java.io.InputStream;
import java.io.ObjectInputStream;
import java.util.ArrayList;
import java.util.List;

public class WheelAreaPicker extends LinearLayout implements IWheelAreaPicker {
  private static final float ITEM_TEXT_SIZE = 18.0F;
  
  private static final int PROVINCE_INITIAL_INDEX = 0;
  
  private static final String SELECTED_ITEM_COLOR = "#353535";
  
  private AssetManager mAssetManager;
  
  private List<City> mCityList;
  
  private List<String> mCityName;
  
  private Context mContext;
  
  private LinearLayout.LayoutParams mLayoutParams;
  
  private List<Province> mProvinceList;
  
  private List<String> mProvinceName;
  
  private WheelPicker mWPArea;
  
  private WheelPicker mWPCity;
  
  private WheelPicker mWPProvince;
  
  public WheelAreaPicker(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    initLayoutParams();
    initView(paramContext);
    this.mProvinceList = getJsonDataFromAssets(this.mAssetManager);
    obtainProvinceData();
    addListenerToWheelPicker();
  }
  
  private void addListenerToWheelPicker() {
    this.mWPProvince.setOnItemSelectedListener(new WheelPicker.OnItemSelectedListener() {
          final WheelAreaPicker this$0;
          
          public void onItemSelected(WheelPicker param1WheelPicker, Object param1Object, int param1Int) {
            WheelAreaPicker wheelAreaPicker = WheelAreaPicker.this;
            WheelAreaPicker.access$002(wheelAreaPicker, ((Province)wheelAreaPicker.mProvinceList.get(param1Int)).getCity());
            WheelAreaPicker.this.setCityAndAreaData(param1Int);
          }
        });
    this.mWPCity.setOnItemSelectedListener(new WheelPicker.OnItemSelectedListener() {
          final WheelAreaPicker this$0;
          
          public void onItemSelected(WheelPicker param1WheelPicker, Object param1Object, int param1Int) {
            WheelAreaPicker.this.mWPArea.setData(((City)WheelAreaPicker.this.mCityList.get(param1Int)).getArea());
          }
        });
  }
  
  private int dip2px(Context paramContext, float paramFloat) {
    return (int)(paramFloat * (paramContext.getResources().getDisplayMetrics()).density + 0.5F);
  }
  
  private List<Province> getJsonDataFromAssets(AssetManager paramAssetManager) {
    try {
      InputStream inputStream = paramAssetManager.open("RegionJsonData.dat");
      ObjectInputStream objectInputStream = new ObjectInputStream();
      this(inputStream);
      List list = (List)objectInputStream.readObject();
      try {
        objectInputStream.close();
      } catch (Exception null) {}
    } catch (Exception exception) {
      paramAssetManager = null;
    } 
    exception.printStackTrace();
  }
  
  private void initLayoutParams() {
    LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
    this.mLayoutParams = layoutParams;
    layoutParams.setMargins(5, 5, 5, 5);
    this.mLayoutParams.width = 0;
  }
  
  private void initView(Context paramContext) {
    setOrientation(0);
    this.mContext = paramContext;
    this.mAssetManager = paramContext.getAssets();
    this.mProvinceName = new ArrayList<>();
    this.mCityName = new ArrayList<>();
    this.mWPProvince = new WheelPicker(paramContext);
    this.mWPCity = new WheelPicker(paramContext);
    this.mWPArea = new WheelPicker(paramContext);
    initWheelPicker(this.mWPProvince, 1.0F);
    initWheelPicker(this.mWPCity, 1.5F);
    initWheelPicker(this.mWPArea, 1.5F);
  }
  
  private void initWheelPicker(WheelPicker paramWheelPicker, float paramFloat) {
    this.mLayoutParams.weight = paramFloat;
    paramWheelPicker.setItemTextSize(dip2px(this.mContext, 18.0F));
    paramWheelPicker.setSelectedItemTextColor(Color.parseColor("#353535"));
    paramWheelPicker.setCurved(true);
    paramWheelPicker.setLayoutParams((ViewGroup.LayoutParams)this.mLayoutParams);
    addView((View)paramWheelPicker);
  }
  
  private void obtainProvinceData() {
    for (Province province : this.mProvinceList)
      this.mProvinceName.add(province.getName()); 
    this.mWPProvince.setData(this.mProvinceName);
    setCityAndAreaData(0);
  }
  
  private void setCityAndAreaData(int paramInt) {
    this.mCityList = ((Province)this.mProvinceList.get(paramInt)).getCity();
    this.mCityName.clear();
    for (City city : this.mCityList)
      this.mCityName.add(city.getName()); 
    this.mWPCity.setData(this.mCityName);
    this.mWPCity.setSelectedItemPosition(0);
    this.mWPArea.setData(((City)this.mCityList.get(0)).getArea());
    this.mWPArea.setSelectedItemPosition(0);
  }
  
  public String getArea() {
    return ((City)this.mCityList.get(this.mWPCity.getCurrentItemPosition())).getArea().get(this.mWPArea.getCurrentItemPosition());
  }
  
  public String getCity() {
    return ((City)this.mCityList.get(this.mWPCity.getCurrentItemPosition())).getName();
  }
  
  public String getProvince() {
    return ((Province)this.mProvinceList.get(this.mWPProvince.getCurrentItemPosition())).getName();
  }
  
  public void hideArea() {
    removeViewAt(2);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\aigestudio\wheelpicker\widgets\WheelAreaPicker.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */