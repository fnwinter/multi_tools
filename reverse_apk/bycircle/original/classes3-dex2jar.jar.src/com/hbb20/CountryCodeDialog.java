package com.hbb20;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.cardview.widget.CardView;
import androidx.core.content.ContextCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.core.view.WindowInsetsControllerCompat;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.futuremind.recyclerviewfastscroll.FastScroller;
import java.lang.reflect.Field;
import java.util.Iterator;
import java.util.List;

class CountryCodeDialog {
  static Context context;
  
  static Dialog dialog;
  
  private static final Field sCursorDrawableField;
  
  private static final Field sCursorDrawableResourceField;
  
  private static final Field sEditorField;
  
  static {
    boolean bool = true;
    try {
      Field field = TextView.class.getDeclaredField("mCursorDrawableRes");
      try {
        field.setAccessible(true);
        Field field1 = TextView.class.getDeclaredField("mEditor");
        try {
          field1.setAccessible(true);
          Field field2 = field1.getType().getDeclaredField("mCursorDrawable");
          try {
            field2.setAccessible(true);
            bool = false;
          } catch (Exception exception) {}
        } catch (Exception exception) {
          exception = null;
        } 
      } catch (Exception exception) {}
    } catch (Exception exception) {
      Object object = null;
    } 
    Object object2 = null;
    Object object1 = null;
  }
  
  static void clear() {
    Dialog dialog = dialog;
    if (dialog != null)
      dialog.dismiss(); 
    dialog = null;
    context = null;
  }
  
  private static Drawable getDrawable(Context paramContext, int paramInt) {
    return paramContext.getDrawable(paramInt);
  }
  
  private static void hideKeyboard(Context paramContext) {
    if (paramContext instanceof Activity) {
      Activity activity = (Activity)paramContext;
      InputMethodManager inputMethodManager = (InputMethodManager)activity.getSystemService("input_method");
      View view2 = activity.getCurrentFocus();
      View view1 = view2;
      if (view2 == null)
        view1 = new View((Context)activity); 
      inputMethodManager.hideSoftInputFromWindow(view1.getWindowToken(), 0);
    } 
  }
  
  public static void openCountryCodeDialog(CountryCodePicker paramCountryCodePicker) {
    openCountryCodeDialog(paramCountryCodePicker, null);
  }
  
  public static void openCountryCodeDialog(final CountryCodePicker codePicker, String paramString) {
    context = codePicker.getContext();
    dialog = new Dialog(context);
    codePicker.refreshCustomMasterList();
    codePicker.refreshPreferredCountries();
    List<CCPCountry> list = CCPCountry.getCustomMasterCountryList(context, codePicker);
    dialog.requestWindowFeature(1);
    dialog.getWindow().setContentView(R.layout.layout_picker_dialog);
    dialog.getWindow().setBackgroundDrawable(ContextCompat.getDrawable(context, 17170445));
    RecyclerView recyclerView = (RecyclerView)dialog.findViewById(R.id.recycler_countryDialog);
    TextView textView2 = (TextView)dialog.findViewById(R.id.textView_title);
    RelativeLayout relativeLayout = (RelativeLayout)dialog.findViewById(R.id.rl_query_holder);
    ImageView imageView1 = (ImageView)dialog.findViewById(R.id.img_clear_query);
    EditText editText = (EditText)dialog.findViewById(R.id.editText_search);
    TextView textView1 = (TextView)dialog.findViewById(R.id.textView_noresult);
    CardView cardView = (CardView)dialog.findViewById(R.id.cardViewRoot);
    ImageView imageView2 = (ImageView)dialog.findViewById(R.id.img_dismiss);
    if (codePicker.isSearchAllowed() && codePicker.isDialogKeyboardAutoPopup()) {
      (new WindowInsetsControllerCompat(dialog.getWindow(), (View)editText)).show(WindowInsetsCompat.Type.ime());
      editText.requestFocus();
    } else {
      dialog.getWindow().setSoftInputMode(2);
    } 
    try {
      if (codePicker.getDialogTypeFace() != null)
        if (codePicker.getDialogTypeFaceStyle() != -99) {
          textView1.setTypeface(codePicker.getDialogTypeFace(), codePicker.getDialogTypeFaceStyle());
          editText.setTypeface(codePicker.getDialogTypeFace(), codePicker.getDialogTypeFaceStyle());
          textView2.setTypeface(codePicker.getDialogTypeFace(), codePicker.getDialogTypeFaceStyle());
        } else {
          textView1.setTypeface(codePicker.getDialogTypeFace());
          editText.setTypeface(codePicker.getDialogTypeFace());
          textView2.setTypeface(codePicker.getDialogTypeFace());
        }  
    } catch (Exception exception1) {
      exception1.printStackTrace();
    } 
    if (codePicker.getDialogBackgroundColor() != 0)
      cardView.setCardBackgroundColor(codePicker.getDialogBackgroundColor()); 
    if (codePicker.getDialogBackgroundResId() != 0)
      cardView.setBackgroundResource(codePicker.getDialogBackgroundResId()); 
    cardView.setRadius(codePicker.getDialogCornerRadius());
    if (codePicker.isShowCloseIcon()) {
      imageView2.setVisibility(0);
      imageView2.setOnClickListener(new View.OnClickListener() {
            public void onClick(View param1View) {
              CountryCodeDialog.dialog.dismiss();
            }
          });
    } else {
      imageView2.setVisibility(8);
    } 
    if (!codePicker.getCcpDialogShowTitle())
      textView2.setVisibility(8); 
    if (codePicker.getDialogTextColor() != 0) {
      int i = codePicker.getDialogTextColor();
      imageView1.setColorFilter(i);
      imageView2.setColorFilter(i);
      textView2.setTextColor(i);
      textView1.setTextColor(i);
      editText.setTextColor(i);
      editText.setHintTextColor(Color.argb(100, Color.red(i), Color.green(i), Color.blue(i)));
    } 
    if (codePicker.getDialogSearchEditTextTintColor() != 0) {
      editText.setBackgroundTintList(ColorStateList.valueOf(codePicker.getDialogSearchEditTextTintColor()));
      setCursorColor(editText, codePicker.getDialogSearchEditTextTintColor());
    } 
    textView2.setText(codePicker.getDialogTitle());
    editText.setHint(codePicker.getSearchHintText());
    textView1.setText(codePicker.getNoResultACK());
    if (!codePicker.isSearchAllowed()) {
      RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams)recyclerView.getLayoutParams();
      layoutParams.height = -2;
      recyclerView.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
    } 
    CountryCodeAdapter countryCodeAdapter = new CountryCodeAdapter(context, list, codePicker, relativeLayout, editText, textView1, dialog, imageView1);
    recyclerView.setLayoutManager((RecyclerView.LayoutManager)new LinearLayoutManager(context));
    recyclerView.setAdapter(countryCodeAdapter);
    FastScroller fastScroller = (FastScroller)dialog.findViewById(R.id.fastscroll);
    fastScroller.setRecyclerView(recyclerView);
    if (codePicker.isShowFastScroller()) {
      if (codePicker.getFastScrollerBubbleColor() != 0)
        fastScroller.setBubbleColor(codePicker.getFastScrollerBubbleColor()); 
      if (codePicker.getFastScrollerHandleColor() != 0)
        fastScroller.setHandleColor(codePicker.getFastScrollerHandleColor()); 
      if (codePicker.getFastScrollerBubbleTextAppearance() != 0)
        try {
          fastScroller.setBubbleTextAppearance(codePicker.getFastScrollerBubbleTextAppearance());
        } catch (Exception exception) {
          exception.printStackTrace();
        }  
    } else {
      exception.setVisibility(8);
    } 
    dialog.setOnDismissListener(new DialogInterface.OnDismissListener() {
          final CountryCodePicker val$codePicker;
          
          public void onDismiss(DialogInterface param1DialogInterface) {
            CountryCodeDialog.hideKeyboard(CountryCodeDialog.context);
            if (codePicker.getDialogEventsListener() != null)
              codePicker.getDialogEventsListener().onCcpDialogDismiss(param1DialogInterface); 
          }
        });
    dialog.setOnCancelListener(new DialogInterface.OnCancelListener() {
          final CountryCodePicker val$codePicker;
          
          public void onCancel(DialogInterface param1DialogInterface) {
            CountryCodeDialog.hideKeyboard(CountryCodeDialog.context);
            if (codePicker.getDialogEventsListener() != null)
              codePicker.getDialogEventsListener().onCcpDialogCancel(param1DialogInterface); 
          }
        });
    if (paramString != null) {
      byte b1;
      if (codePicker.preferredCountries != null) {
        Iterator<CCPCountry> iterator = codePicker.preferredCountries.iterator();
        while (iterator.hasNext()) {
          if (((CCPCountry)iterator.next()).nameCode.equalsIgnoreCase(paramString))
            // Byte code: goto -> 889 
        } 
      } 
      if (codePicker.preferredCountries != null && codePicker.preferredCountries.size() > 0) {
        b1 = codePicker.preferredCountries.size() + 1;
      } else {
        b1 = 0;
      } 
      for (byte b2 = 0; b2 < list.size(); b2++) {
        if (((CCPCountry)list.get(b2)).nameCode.equalsIgnoreCase(paramString)) {
          recyclerView.scrollToPosition(b2 + b1);
          break;
        } 
      } 
    } 
    dialog.show();
    if (codePicker.getDialogEventsListener() != null)
      codePicker.getDialogEventsListener().onCcpDialogOpen(dialog); 
  }
  
  static void setCursorColor(EditText paramEditText, int paramInt) {
    Field field = sCursorDrawableField;
    if (field == null)
      return; 
    try {
      Drawable drawable = getDrawable(paramEditText.getContext(), sCursorDrawableResourceField.getInt(paramEditText));
      drawable.setColorFilter(paramInt, PorterDuff.Mode.SRC_IN);
      field.set(sEditorField.get(paramEditText), new Drawable[] { drawable, drawable });
    } catch (Exception exception) {}
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\hbb20\CountryCodeDialog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */