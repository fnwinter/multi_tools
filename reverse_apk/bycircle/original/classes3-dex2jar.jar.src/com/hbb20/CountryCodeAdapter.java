package com.hbb20;

import android.app.Dialog;
import android.content.Context;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import com.futuremind.recyclerviewfastscroll.SectionTitleProvider;
import java.util.ArrayList;
import java.util.List;

class CountryCodeAdapter extends RecyclerView.Adapter<CountryCodeAdapter.CountryCodeViewHolder> implements SectionTitleProvider {
  CountryCodePicker codePicker;
  
  Context context;
  
  Dialog dialog;
  
  EditText editText_search;
  
  List<CCPCountry> filteredCountries = null;
  
  ImageView imgClearQuery;
  
  LayoutInflater inflater;
  
  List<CCPCountry> masterCountries;
  
  int preferredCountriesCount = 0;
  
  RelativeLayout rlQueryHolder;
  
  TextView textView_noResult;
  
  CountryCodeAdapter(Context paramContext, List<CCPCountry> paramList, CountryCodePicker paramCountryCodePicker, RelativeLayout paramRelativeLayout, EditText paramEditText, TextView paramTextView, Dialog paramDialog, ImageView paramImageView) {
    this.context = paramContext;
    this.masterCountries = paramList;
    this.codePicker = paramCountryCodePicker;
    this.dialog = paramDialog;
    this.textView_noResult = paramTextView;
    this.editText_search = paramEditText;
    this.rlQueryHolder = paramRelativeLayout;
    this.imgClearQuery = paramImageView;
    this.inflater = LayoutInflater.from(paramContext);
    this.filteredCountries = getFilteredCountries("");
    setSearchBar();
  }
  
  private void applyQuery(String paramString) {
    this.textView_noResult.setVisibility(8);
    String str = paramString.toLowerCase();
    paramString = str;
    if (str.length() > 0) {
      paramString = str;
      if (str.charAt(0) == '+')
        paramString = str.substring(1); 
    } 
    List<CCPCountry> list = getFilteredCountries(paramString);
    this.filteredCountries = list;
    if (list.size() == 0)
      this.textView_noResult.setVisibility(0); 
    notifyDataSetChanged();
  }
  
  private List<CCPCountry> getFilteredCountries(String paramString) {
    ArrayList<CCPCountry> arrayList = new ArrayList();
    this.preferredCountriesCount = 0;
    if (this.codePicker.preferredCountries != null && this.codePicker.preferredCountries.size() > 0) {
      for (CCPCountry cCPCountry : this.codePicker.preferredCountries) {
        if (cCPCountry.isEligibleForQuery(paramString)) {
          arrayList.add(cCPCountry);
          this.preferredCountriesCount++;
        } 
      } 
      if (arrayList.size() > 0) {
        arrayList.add(null);
        this.preferredCountriesCount++;
      } 
    } 
    for (CCPCountry cCPCountry : this.masterCountries) {
      if (cCPCountry.isEligibleForQuery(paramString))
        arrayList.add(cCPCountry); 
    } 
    return arrayList;
  }
  
  private void setQueryClearListener() {
    this.imgClearQuery.setOnClickListener(new View.OnClickListener() {
          final CountryCodeAdapter this$0;
          
          public void onClick(View param1View) {
            CountryCodeAdapter.this.editText_search.setText("");
          }
        });
  }
  
  private void setSearchBar() {
    if (this.codePicker.isSearchAllowed()) {
      this.imgClearQuery.setVisibility(8);
      setTextWatcher();
      setQueryClearListener();
    } else {
      this.rlQueryHolder.setVisibility(8);
    } 
  }
  
  private void setTextWatcher() {
    EditText editText = this.editText_search;
    if (editText != null) {
      editText.addTextChangedListener(new TextWatcher() {
            final CountryCodeAdapter this$0;
            
            public void afterTextChanged(Editable param1Editable) {}
            
            public void beforeTextChanged(CharSequence param1CharSequence, int param1Int1, int param1Int2, int param1Int3) {}
            
            public void onTextChanged(CharSequence param1CharSequence, int param1Int1, int param1Int2, int param1Int3) {
              CountryCodeAdapter.this.applyQuery(param1CharSequence.toString());
              if (param1CharSequence.toString().trim().equals("")) {
                CountryCodeAdapter.this.imgClearQuery.setVisibility(8);
              } else {
                CountryCodeAdapter.this.imgClearQuery.setVisibility(0);
              } 
            }
          });
      this.editText_search.setOnEditorActionListener(new TextView.OnEditorActionListener() {
            final CountryCodeAdapter this$0;
            
            public boolean onEditorAction(TextView param1TextView, int param1Int, KeyEvent param1KeyEvent) {
              if (param1Int == 3) {
                ((InputMethodManager)CountryCodeAdapter.this.context.getSystemService("input_method")).hideSoftInputFromWindow(CountryCodeAdapter.this.editText_search.getWindowToken(), 0);
                return true;
              } 
              return false;
            }
          });
    } 
  }
  
  public int getItemCount() {
    return this.filteredCountries.size();
  }
  
  public String getSectionTitle(int paramInt) {
    CCPCountry cCPCountry = this.filteredCountries.get(paramInt);
    return (this.preferredCountriesCount > paramInt) ? "★" : ((cCPCountry != null) ? cCPCountry.getName().substring(0, 1) : "☺");
  }
  
  public void onBindViewHolder(CountryCodeViewHolder paramCountryCodeViewHolder, final int i) {
    paramCountryCodeViewHolder.setCountry(this.filteredCountries.get(i));
    if (this.filteredCountries.size() > i && this.filteredCountries.get(i) != null) {
      paramCountryCodeViewHolder.getMainView().setOnClickListener(new View.OnClickListener() {
            final CountryCodeAdapter this$0;
            
            final int val$i;
            
            public void onClick(View param1View) {
              if (CountryCodeAdapter.this.filteredCountries != null && CountryCodeAdapter.this.filteredCountries.size() > i)
                CountryCodeAdapter.this.codePicker.onUserTappedCountry(CountryCodeAdapter.this.filteredCountries.get(i)); 
              if (param1View != null && CountryCodeAdapter.this.filteredCountries != null && CountryCodeAdapter.this.filteredCountries.size() > i && CountryCodeAdapter.this.filteredCountries.get(i) != null) {
                ((InputMethodManager)CountryCodeAdapter.this.context.getSystemService("input_method")).hideSoftInputFromWindow(param1View.getWindowToken(), 0);
                CountryCodeAdapter.this.dialog.dismiss();
              } 
            }
          });
    } else {
      paramCountryCodeViewHolder.getMainView().setOnClickListener(null);
    } 
  }
  
  public CountryCodeViewHolder onCreateViewHolder(ViewGroup paramViewGroup, int paramInt) {
    return new CountryCodeViewHolder(this.inflater.inflate(R.layout.layout_recycler_country_tile, paramViewGroup, false));
  }
  
  class CountryCodeViewHolder extends RecyclerView.ViewHolder {
    View divider;
    
    ImageView imageViewFlag;
    
    LinearLayout linearFlagHolder;
    
    RelativeLayout relativeLayout_main;
    
    TextView textView_code;
    
    TextView textView_name;
    
    final CountryCodeAdapter this$0;
    
    public CountryCodeViewHolder(View param1View) {
      super(param1View);
      RelativeLayout relativeLayout = (RelativeLayout)param1View;
      this.relativeLayout_main = relativeLayout;
      this.textView_name = (TextView)relativeLayout.findViewById(R.id.textView_countryName);
      this.textView_code = (TextView)this.relativeLayout_main.findViewById(R.id.textView_code);
      this.imageViewFlag = (ImageView)this.relativeLayout_main.findViewById(R.id.image_flag);
      this.linearFlagHolder = (LinearLayout)this.relativeLayout_main.findViewById(R.id.linear_flag_holder);
      this.divider = this.relativeLayout_main.findViewById(R.id.preferenceDivider);
      if (CountryCodeAdapter.this.codePicker.getDialogTextColor() != 0) {
        this.textView_name.setTextColor(CountryCodeAdapter.this.codePicker.getDialogTextColor());
        this.textView_code.setTextColor(CountryCodeAdapter.this.codePicker.getDialogTextColor());
        this.divider.setBackgroundColor(CountryCodeAdapter.this.codePicker.getDialogTextColor());
      } 
      try {
        if (CountryCodeAdapter.this.codePicker.getDialogTypeFace() != null)
          if (CountryCodeAdapter.this.codePicker.getDialogTypeFaceStyle() != -99) {
            this.textView_code.setTypeface(CountryCodeAdapter.this.codePicker.getDialogTypeFace(), CountryCodeAdapter.this.codePicker.getDialogTypeFaceStyle());
            this.textView_name.setTypeface(CountryCodeAdapter.this.codePicker.getDialogTypeFace(), CountryCodeAdapter.this.codePicker.getDialogTypeFaceStyle());
          } else {
            this.textView_code.setTypeface(CountryCodeAdapter.this.codePicker.getDialogTypeFace());
            this.textView_name.setTypeface(CountryCodeAdapter.this.codePicker.getDialogTypeFace());
          }  
      } catch (Exception exception) {
        exception.printStackTrace();
      } 
    }
    
    public RelativeLayout getMainView() {
      return this.relativeLayout_main;
    }
    
    public void setCountry(CCPCountry param1CCPCountry) {
      if (param1CCPCountry != null) {
        this.divider.setVisibility(8);
        this.textView_name.setVisibility(0);
        this.textView_code.setVisibility(0);
        if (CountryCodeAdapter.this.codePicker.isCcpDialogShowPhoneCode()) {
          this.textView_code.setVisibility(0);
        } else {
          this.textView_code.setVisibility(8);
        } 
        boolean bool = CountryCodeAdapter.this.codePicker.getCcpDialogShowFlag();
        String str2 = "";
        String str1 = str2;
        if (bool) {
          str1 = str2;
          if (CountryCodeAdapter.this.codePicker.ccpUseEmoji)
            str1 = "" + CCPCountry.getFlagEmoji(param1CCPCountry) + "   "; 
        } 
        str2 = str1 + param1CCPCountry.getName();
        str1 = str2;
        if (CountryCodeAdapter.this.codePicker.getCcpDialogShowNameCode())
          str1 = str2 + " (" + param1CCPCountry.getNameCode().toUpperCase() + ")"; 
        this.textView_name.setText(str1);
        this.textView_code.setText("+" + param1CCPCountry.getPhoneCode());
        if (!CountryCodeAdapter.this.codePicker.getCcpDialogShowFlag() || CountryCodeAdapter.this.codePicker.ccpUseEmoji) {
          this.linearFlagHolder.setVisibility(8);
          return;
        } 
        this.linearFlagHolder.setVisibility(0);
        this.imageViewFlag.setImageResource(param1CCPCountry.getFlagID());
      } else {
        this.divider.setVisibility(0);
        this.textView_name.setVisibility(8);
        this.textView_code.setVisibility(8);
        this.linearFlagHolder.setVisibility(8);
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\hbb20\CountryCodeAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */