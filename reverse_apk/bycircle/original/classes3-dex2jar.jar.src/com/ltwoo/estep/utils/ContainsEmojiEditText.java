package com.ltwoo.estep.utils;

import android.content.Context;
import android.text.InputFilter;
import android.text.Spanned;
import android.util.AttributeSet;
import androidx.appcompat.widget.AppCompatEditText;
import com.ltwoo.estep.R;
import java.util.regex.Pattern;

public class ContainsEmojiEditText extends AppCompatEditText {
  InputFilter inputFilter = new InputFilter() {
      Pattern pattern = Pattern.compile("[^a-zA-Z0-9\\u4e00-\\u9fff_]");
      
      final ContainsEmojiEditText this$0;
      
      public CharSequence filter(CharSequence param1CharSequence, int param1Int1, int param1Int2, Spanned param1Spanned, int param1Int3, int param1Int4) {
        if (!this.pattern.matcher(param1CharSequence).find())
          return null; 
        ExtensionsKt.showToast(ContainsEmojiEditText.-$$Nest$fgetmContext(ContainsEmojiEditText.this), ContainsEmojiEditText.-$$Nest$fgetmContext(ContainsEmojiEditText.this).getString(R.string.emoji_no_support));
        return "";
      }
    };
  
  private Context mContext;
  
  public ContainsEmojiEditText(Context paramContext) {
    super(paramContext);
    this.mContext = paramContext;
    initEditText();
  }
  
  public ContainsEmojiEditText(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    this.mContext = paramContext;
    initEditText();
  }
  
  public ContainsEmojiEditText(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    this.mContext = paramContext;
    initEditText();
  }
  
  private void initEditText() {
    byte b;
    if (getFilters() != null && getFilters()[0] instanceof InputFilter.LengthFilter) {
      b = ((InputFilter.LengthFilter)getFilters()[0]).getMax();
    } else {
      b = 15;
    } 
    setFilters(new InputFilter[] { this.inputFilter, (InputFilter)new InputFilter.LengthFilter(b) });
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\este\\utils\ContainsEmojiEditText.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */