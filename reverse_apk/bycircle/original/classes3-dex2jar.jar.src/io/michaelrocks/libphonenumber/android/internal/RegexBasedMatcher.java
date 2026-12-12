package io.michaelrocks.libphonenumber.android.internal;

import io.michaelrocks.libphonenumber.android.Phonemetadata;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public final class RegexBasedMatcher implements MatcherApi {
  private final RegexCache regexCache = new RegexCache(100);
  
  public static MatcherApi create() {
    return new RegexBasedMatcher();
  }
  
  private static boolean match(CharSequence paramCharSequence, Pattern paramPattern, boolean paramBoolean) {
    Matcher matcher = paramPattern.matcher(paramCharSequence);
    if (!matcher.lookingAt())
      return false; 
    if (matcher.matches())
      paramBoolean = true; 
    return paramBoolean;
  }
  
  public boolean matchNationalNumber(CharSequence paramCharSequence, Phonemetadata.PhoneNumberDesc paramPhoneNumberDesc, boolean paramBoolean) {
    String str = paramPhoneNumberDesc.getNationalNumberPattern();
    return (str.length() == 0) ? false : match(paramCharSequence, this.regexCache.getPatternForRegex(str), paramBoolean);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\michaelrocks\libphonenumber\android\internal\RegexBasedMatcher.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */