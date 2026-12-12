package com.hbb20;

import android.content.Context;
import android.telephony.PhoneNumberUtils;
import android.text.Editable;
import android.text.TextWatcher;
import io.michaelrocks.libphonenumber.android.AsYouTypeFormatter;
import io.michaelrocks.libphonenumber.android.PhoneNumberUtil;

public class InternationalPhoneTextWatcher implements TextWatcher {
  private static final String TAG = "Int'l Phone TextWatcher";
  
  private String countryNameCode;
  
  private int countryPhoneCode;
  
  private boolean internationalOnly;
  
  Editable lastFormatted = null;
  
  private AsYouTypeFormatter mFormatter;
  
  private boolean mSelfChange = false;
  
  private boolean mStopFormatting;
  
  private boolean needUpdateForCountryChange = false;
  
  PhoneNumberUtil phoneNumberUtil;
  
  public InternationalPhoneTextWatcher(Context paramContext, String paramString, int paramInt) {
    this(paramContext, paramString, paramInt, true);
  }
  
  public InternationalPhoneTextWatcher(Context paramContext, String paramString, int paramInt, boolean paramBoolean) {
    if (paramString != null && paramString.length() != 0) {
      this.phoneNumberUtil = PhoneNumberUtil.createInstance(paramContext);
      updateCountry(paramString, paramInt);
      this.internationalOnly = paramBoolean;
      return;
    } 
    throw new IllegalArgumentException();
  }
  
  private boolean hasSeparator(CharSequence paramCharSequence, int paramInt1, int paramInt2) {
    for (int i = paramInt1; i < paramInt1 + paramInt2; i++) {
      if (!PhoneNumberUtils.isNonSeparator(paramCharSequence.charAt(i)))
        return true; 
    } 
    return false;
  }
  
  private String reformat(CharSequence paramCharSequence) {
    // Byte code:
    //   0: aload_0
    //   1: getfield mFormatter : Lio/michaelrocks/libphonenumber/android/AsYouTypeFormatter;
    //   4: invokevirtual clear : ()V
    //   7: new java/lang/StringBuilder
    //   10: dup
    //   11: ldc '+'
    //   13: invokespecial <init> : (Ljava/lang/String;)V
    //   16: aload_0
    //   17: getfield countryPhoneCode : I
    //   20: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   23: invokevirtual toString : ()Ljava/lang/String;
    //   26: astore #10
    //   28: aload_0
    //   29: getfield internationalOnly : Z
    //   32: ifne -> 62
    //   35: aload_1
    //   36: astore #7
    //   38: aload_1
    //   39: invokeinterface length : ()I
    //   44: ifle -> 83
    //   47: aload_1
    //   48: astore #7
    //   50: aload_1
    //   51: iconst_0
    //   52: invokeinterface charAt : (I)C
    //   57: bipush #48
    //   59: if_icmpeq -> 83
    //   62: new java/lang/StringBuilder
    //   65: dup
    //   66: invokespecial <init> : ()V
    //   69: aload #10
    //   71: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   74: aload_1
    //   75: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   78: invokevirtual toString : ()Ljava/lang/String;
    //   81: astore #7
    //   83: aload #7
    //   85: invokeinterface length : ()I
    //   90: istore #6
    //   92: ldc ''
    //   94: astore #9
    //   96: iconst_0
    //   97: istore #5
    //   99: iconst_0
    //   100: istore_2
    //   101: ldc ''
    //   103: astore_1
    //   104: iload #5
    //   106: iload #6
    //   108: if_icmpge -> 165
    //   111: aload #7
    //   113: iload #5
    //   115: invokeinterface charAt : (I)C
    //   120: istore #4
    //   122: iload_2
    //   123: istore_3
    //   124: aload_1
    //   125: astore #8
    //   127: iload #4
    //   129: invokestatic isNonSeparator : (C)Z
    //   132: ifeq -> 154
    //   135: iload_2
    //   136: ifeq -> 148
    //   139: aload_0
    //   140: getfield mFormatter : Lio/michaelrocks/libphonenumber/android/AsYouTypeFormatter;
    //   143: iload_2
    //   144: invokevirtual inputDigit : (C)Ljava/lang/String;
    //   147: astore_1
    //   148: iload #4
    //   150: istore_3
    //   151: aload_1
    //   152: astore #8
    //   154: iinc #5, 1
    //   157: iload_3
    //   158: istore_2
    //   159: aload #8
    //   161: astore_1
    //   162: goto -> 104
    //   165: iload_2
    //   166: ifeq -> 178
    //   169: aload_0
    //   170: getfield mFormatter : Lio/michaelrocks/libphonenumber/android/AsYouTypeFormatter;
    //   173: iload_2
    //   174: invokevirtual inputDigit : (C)Ljava/lang/String;
    //   177: astore_1
    //   178: aload_1
    //   179: invokevirtual trim : ()Ljava/lang/String;
    //   182: astore #8
    //   184: aload_0
    //   185: getfield internationalOnly : Z
    //   188: ifne -> 217
    //   191: aload #7
    //   193: invokeinterface length : ()I
    //   198: ifeq -> 217
    //   201: aload #8
    //   203: astore_1
    //   204: aload #7
    //   206: iconst_0
    //   207: invokeinterface charAt : (I)C
    //   212: bipush #48
    //   214: if_icmpeq -> 278
    //   217: aload #8
    //   219: invokevirtual length : ()I
    //   222: aload #10
    //   224: invokevirtual length : ()I
    //   227: if_icmple -> 275
    //   230: aload #8
    //   232: aload #10
    //   234: invokevirtual length : ()I
    //   237: invokevirtual charAt : (I)C
    //   240: bipush #32
    //   242: if_icmpne -> 261
    //   245: aload #8
    //   247: aload #10
    //   249: invokevirtual length : ()I
    //   252: iconst_1
    //   253: iadd
    //   254: invokevirtual substring : (I)Ljava/lang/String;
    //   257: astore_1
    //   258: goto -> 278
    //   261: aload #8
    //   263: aload #10
    //   265: invokevirtual length : ()I
    //   268: invokevirtual substring : (I)Ljava/lang/String;
    //   271: astore_1
    //   272: goto -> 278
    //   275: ldc ''
    //   277: astore_1
    //   278: aload_1
    //   279: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   282: ifeq -> 291
    //   285: aload #9
    //   287: astore_1
    //   288: goto -> 291
    //   291: aload_1
    //   292: areturn
  }
  
  private void stopFormatting() {
    this.mStopFormatting = true;
    this.mFormatter.clear();
  }
  
  public void afterTextChanged(Editable paramEditable) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield mStopFormatting : Z
    //   6: istore #8
    //   8: iconst_1
    //   9: istore #7
    //   11: iload #8
    //   13: ifeq -> 40
    //   16: aload_1
    //   17: invokeinterface length : ()I
    //   22: ifeq -> 28
    //   25: goto -> 31
    //   28: iconst_0
    //   29: istore #7
    //   31: aload_0
    //   32: iload #7
    //   34: putfield mStopFormatting : Z
    //   37: aload_0
    //   38: monitorexit
    //   39: return
    //   40: aload_0
    //   41: getfield mSelfChange : Z
    //   44: istore #7
    //   46: iload #7
    //   48: ifeq -> 54
    //   51: aload_0
    //   52: monitorexit
    //   53: return
    //   54: aload_1
    //   55: invokestatic getSelectionEnd : (Ljava/lang/CharSequence;)I
    //   58: istore #6
    //   60: iload #6
    //   62: aload_1
    //   63: invokeinterface length : ()I
    //   68: if_icmpne -> 76
    //   71: iconst_1
    //   72: istore_3
    //   73: goto -> 78
    //   76: iconst_0
    //   77: istore_3
    //   78: aload_0
    //   79: aload_1
    //   80: invokespecial reformat : (Ljava/lang/CharSequence;)Ljava/lang/String;
    //   83: astore #9
    //   85: aload #9
    //   87: aload_1
    //   88: invokevirtual toString : ()Ljava/lang/String;
    //   91: invokevirtual equals : (Ljava/lang/Object;)Z
    //   94: ifeq -> 103
    //   97: iload #6
    //   99: istore_2
    //   100: goto -> 232
    //   103: iload_3
    //   104: ifeq -> 116
    //   107: aload #9
    //   109: invokevirtual length : ()I
    //   112: istore_2
    //   113: goto -> 232
    //   116: iconst_0
    //   117: istore #5
    //   119: iconst_0
    //   120: istore #4
    //   122: iload #5
    //   124: aload_1
    //   125: invokeinterface length : ()I
    //   130: if_icmpge -> 174
    //   133: iload #5
    //   135: iload #6
    //   137: if_icmplt -> 143
    //   140: goto -> 174
    //   143: iload #4
    //   145: istore_2
    //   146: aload_1
    //   147: iload #5
    //   149: invokeinterface charAt : (I)C
    //   154: invokestatic isNonSeparator : (C)Z
    //   157: ifeq -> 165
    //   160: iload #4
    //   162: iconst_1
    //   163: iadd
    //   164: istore_2
    //   165: iinc #5, 1
    //   168: iload_2
    //   169: istore #4
    //   171: goto -> 122
    //   174: iconst_0
    //   175: istore_2
    //   176: iconst_0
    //   177: istore #6
    //   179: iload_2
    //   180: aload #9
    //   182: invokevirtual length : ()I
    //   185: if_icmpge -> 230
    //   188: iload #6
    //   190: iload #4
    //   192: if_icmpne -> 198
    //   195: goto -> 232
    //   198: iload #6
    //   200: istore #5
    //   202: aload #9
    //   204: iload_2
    //   205: invokevirtual charAt : (I)C
    //   208: invokestatic isNonSeparator : (C)Z
    //   211: ifeq -> 220
    //   214: iload #6
    //   216: iconst_1
    //   217: iadd
    //   218: istore #5
    //   220: iinc #2, 1
    //   223: iload #5
    //   225: istore #6
    //   227: goto -> 179
    //   230: iconst_0
    //   231: istore_2
    //   232: iload_2
    //   233: istore #4
    //   235: iload_3
    //   236: ifne -> 275
    //   239: iload_2
    //   240: iconst_1
    //   241: isub
    //   242: istore_3
    //   243: iload_2
    //   244: istore #4
    //   246: iload_3
    //   247: ifle -> 275
    //   250: aload #9
    //   252: iload_3
    //   253: invokevirtual charAt : (I)C
    //   256: invokestatic isNonSeparator : (C)Z
    //   259: istore #7
    //   261: iload_2
    //   262: istore #4
    //   264: iload #7
    //   266: ifne -> 275
    //   269: iinc #2, -1
    //   272: goto -> 239
    //   275: aload #9
    //   277: ifnull -> 331
    //   280: aload_0
    //   281: iconst_1
    //   282: putfield mSelfChange : Z
    //   285: aload_1
    //   286: iconst_0
    //   287: aload_1
    //   288: invokeinterface length : ()I
    //   293: aload #9
    //   295: iconst_0
    //   296: aload #9
    //   298: invokevirtual length : ()I
    //   301: invokeinterface replace : (IILjava/lang/CharSequence;II)Landroid/text/Editable;
    //   306: pop
    //   307: aload_0
    //   308: iconst_0
    //   309: putfield mSelfChange : Z
    //   312: aload_0
    //   313: aload_1
    //   314: putfield lastFormatted : Landroid/text/Editable;
    //   317: aload_1
    //   318: iload #4
    //   320: invokestatic setSelection : (Landroid/text/Spannable;I)V
    //   323: goto -> 331
    //   326: astore_1
    //   327: aload_1
    //   328: invokevirtual printStackTrace : ()V
    //   331: aload_0
    //   332: monitorexit
    //   333: return
    //   334: astore_1
    //   335: aload_0
    //   336: monitorexit
    //   337: aload_1
    //   338: athrow
    // Exception table:
    //   from	to	target	type
    //   2	8	334	finally
    //   16	25	334	finally
    //   31	37	334	finally
    //   40	46	334	finally
    //   54	71	334	finally
    //   78	97	334	finally
    //   107	113	334	finally
    //   122	133	334	finally
    //   146	160	334	finally
    //   179	188	334	finally
    //   202	214	334	finally
    //   250	261	334	finally
    //   280	323	326	java/lang/Exception
    //   280	323	334	finally
    //   327	331	334	finally
    //   335	337	334	finally
  }
  
  public void beforeTextChanged(CharSequence paramCharSequence, int paramInt1, int paramInt2, int paramInt3) {
    if (!this.mSelfChange && !this.mStopFormatting && paramInt2 > 0 && hasSeparator(paramCharSequence, paramInt1, paramInt2) && !this.needUpdateForCountryChange)
      stopFormatting(); 
  }
  
  public void onTextChanged(CharSequence paramCharSequence, int paramInt1, int paramInt2, int paramInt3) {
    if (!this.mSelfChange && !this.mStopFormatting && paramInt3 > 0 && hasSeparator(paramCharSequence, paramInt1, paramInt3))
      stopFormatting(); 
  }
  
  public void updateCountry(String paramString, int paramInt) {
    this.countryNameCode = paramString;
    this.countryPhoneCode = paramInt;
    AsYouTypeFormatter asYouTypeFormatter = this.phoneNumberUtil.getAsYouTypeFormatter(paramString);
    this.mFormatter = asYouTypeFormatter;
    asYouTypeFormatter.clear();
    Editable editable = this.lastFormatted;
    if (editable != null) {
      this.needUpdateForCountryChange = true;
      String str = PhoneNumberUtil.normalizeDigitsOnly((CharSequence)editable);
      editable = this.lastFormatted;
      editable.replace(0, editable.length(), str, 0, str.length());
      this.needUpdateForCountryChange = false;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\hbb20\InternationalPhoneTextWatcher.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */