package com.google.zxing.client.result;

import com.google.zxing.Result;
import java.io.ByteArrayOutputStream;
import java.io.UnsupportedEncodingException;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public final class VCardResultParser extends ResultParser {
  private static final Pattern BEGIN_VCARD = Pattern.compile("BEGIN:VCARD", 2);
  
  private static final Pattern COMMA;
  
  private static final Pattern CR_LF_SPACE_TAB;
  
  private static final Pattern EQUALS;
  
  private static final Pattern NEWLINE_ESCAPE;
  
  private static final Pattern SEMICOLON;
  
  private static final Pattern SEMICOLON_OR_COMMA;
  
  private static final Pattern UNESCAPED_SEMICOLONS;
  
  private static final Pattern VCARD_ESCAPES;
  
  private static final Pattern VCARD_LIKE_DATE = Pattern.compile("\\d{4}-?\\d{2}-?\\d{2}");
  
  static {
    CR_LF_SPACE_TAB = Pattern.compile("\r\n[ \t]");
    NEWLINE_ESCAPE = Pattern.compile("\\\\[nN]");
    VCARD_ESCAPES = Pattern.compile("\\\\([,;\\\\])");
    EQUALS = Pattern.compile("=");
    SEMICOLON = Pattern.compile(";");
    UNESCAPED_SEMICOLONS = Pattern.compile("(?<!\\\\);+");
    COMMA = Pattern.compile(",");
    SEMICOLON_OR_COMMA = Pattern.compile("[;,]");
  }
  
  private static String decodeQuotedPrintable(CharSequence paramCharSequence, String paramString) {
    int j = paramCharSequence.length();
    StringBuilder stringBuilder = new StringBuilder(j);
    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
    int i;
    for (i = 0; i < j; i = k + 1) {
      char c = paramCharSequence.charAt(i);
      int k = i;
      if (c != '\n') {
        k = i;
        if (c != '\r')
          if (c != '=') {
            maybeAppendFragment(byteArrayOutputStream, paramString, stringBuilder);
            stringBuilder.append(c);
            k = i;
          } else {
            k = i;
            if (i < j - 2) {
              char c1 = paramCharSequence.charAt(i + 1);
              k = i;
              if (c1 != '\r') {
                k = i;
                if (c1 != '\n') {
                  i += 2;
                  c = paramCharSequence.charAt(i);
                  int n = parseHexDigit(c1);
                  int m = parseHexDigit(c);
                  k = i;
                  if (n >= 0) {
                    k = i;
                    if (m >= 0) {
                      byteArrayOutputStream.write((n << 4) + m);
                      k = i;
                    } 
                  } 
                } 
              } 
            } 
          }  
      } 
    } 
    maybeAppendFragment(byteArrayOutputStream, paramString, stringBuilder);
    return stringBuilder.toString();
  }
  
  private static void formatNames(Iterable<List<String>> paramIterable) {
    if (paramIterable != null)
      for (List<String> list : paramIterable) {
        String str = list.get(0);
        String[] arrayOfString = new String[5];
        byte b = 0;
        int i = 0;
        while (b < 4) {
          int j = str.indexOf(';', i);
          if (j >= 0) {
            arrayOfString[b] = str.substring(i, j);
            b++;
            i = j + 1;
          } 
        } 
        arrayOfString[b] = str.substring(i);
        StringBuilder stringBuilder = new StringBuilder(100);
        maybeAppendComponent(arrayOfString, 3, stringBuilder);
        maybeAppendComponent(arrayOfString, 1, stringBuilder);
        maybeAppendComponent(arrayOfString, 2, stringBuilder);
        maybeAppendComponent(arrayOfString, 0, stringBuilder);
        maybeAppendComponent(arrayOfString, 4, stringBuilder);
        list.set(0, stringBuilder.toString().trim());
      }  
  }
  
  private static boolean isLikeVCardDate(CharSequence paramCharSequence) {
    return (paramCharSequence == null || VCARD_LIKE_DATE.matcher(paramCharSequence).matches());
  }
  
  static List<String> matchSingleVCardPrefixedField(CharSequence paramCharSequence, String paramString, boolean paramBoolean1, boolean paramBoolean2) {
    null = matchVCardPrefixedField(paramCharSequence, paramString, paramBoolean1, paramBoolean2);
    return (List)((null == null || null.isEmpty()) ? null : (List<List<String>>)null.get(0));
  }
  
  static List<List<String>> matchVCardPrefixedField(CharSequence paramCharSequence, String paramString, boolean paramBoolean1, boolean paramBoolean2) {
    int j = paramString.length();
    int i = 0;
    String str = null;
    while (true) {
      ArrayList<ArrayList<String>> arrayList;
      if (i < j) {
        Matcher matcher = Pattern.compile("(?:^|\n)" + paramCharSequence + "(?:;([^:]*))?:", 2).matcher(paramString);
        int k = i;
        if (i > 0)
          k = i - 1; 
        if (matcher.find(k)) {
          int m;
          ArrayList<ArrayList<String>> arrayList1;
          Object object;
          List<String> list;
          String str2;
          int n = matcher.end(0);
          String str1 = matcher.group(1);
          if (str1 != null) {
            String[] arrayOfString = SEMICOLON.split(str1);
            int i1 = arrayOfString.length;
            m = 0;
            i = m;
            String str4 = null;
            String str3 = null;
            str1 = null;
            while (true) {
              list = (List<String>)str4;
              k = i;
              str2 = str3;
              object = str1;
              if (m < i1) {
                ArrayList<String> arrayList3;
                list = (List<String>)arrayOfString[m];
                object = str4;
                if (str4 == null)
                  arrayList3 = new ArrayList(1); 
                arrayList3.add((String)list);
                String[] arrayOfString1 = EQUALS.split((CharSequence)list, 2);
                k = i;
                str2 = str3;
                list = (List<String>)str1;
                if (arrayOfString1.length > 1) {
                  String str6 = arrayOfString1[0];
                  String str5 = arrayOfString1[1];
                  if ("ENCODING".equalsIgnoreCase(str6) && "QUOTED-PRINTABLE".equalsIgnoreCase(str5)) {
                    k = 1;
                    str2 = str3;
                    list = (List<String>)str1;
                  } else if ("CHARSET".equalsIgnoreCase(str6)) {
                    k = i;
                    str2 = str5;
                    list = (List<String>)str1;
                  } else {
                    k = i;
                    str2 = str3;
                    list = (List<String>)str1;
                    if ("VALUE".equalsIgnoreCase(str6)) {
                      list = (List<String>)str5;
                      str2 = str3;
                      k = i;
                    } 
                  } 
                } 
                m++;
                ArrayList<String> arrayList2 = arrayList3;
                i = k;
                str3 = str2;
                str1 = (String)list;
                continue;
              } 
              break;
            } 
          } else {
            list = null;
            k = 0;
            str2 = null;
            object = null;
          } 
          i = n;
          while (true) {
            m = paramString.indexOf('\n', i);
            if (m >= 0) {
              if (m < paramString.length() - 1) {
                i = m + 1;
                if (paramString.charAt(i) == ' ' || paramString.charAt(i) == '\t') {
                  i = m + 2;
                  continue;
                } 
              } 
              if (k != 0 && ((m >= 1 && paramString.charAt(m - 1) == '=') || (m >= 2 && paramString.charAt(m - 2) == '='))) {
                i = m + 1;
                continue;
              } 
            } 
            break;
          } 
          if (m < 0) {
            i = j;
            continue;
          } 
          i = m;
          str1 = str;
          if (m > n) {
            str1 = str;
            if (str == null)
              arrayList1 = new ArrayList(1); 
            i = m;
            if (m >= 1) {
              i = m;
              if (paramString.charAt(m - 1) == '\r')
                i = m - 1; 
            } 
            String str3 = paramString.substring(n, i);
            str = str3;
            if (paramBoolean1)
              str = str3.trim(); 
            if (k != 0) {
              str3 = decodeQuotedPrintable(str, str2);
              str = str3;
              if (paramBoolean2)
                str = UNESCAPED_SEMICOLONS.matcher(str3).replaceAll("\n").trim(); 
            } else {
              str3 = str;
              if (paramBoolean2)
                str3 = UNESCAPED_SEMICOLONS.matcher(str).replaceAll("\n").trim(); 
              str = CR_LF_SPACE_TAB.matcher(str3).replaceAll("");
              str = NEWLINE_ESCAPE.matcher(str).replaceAll("\n");
              str = VCARD_ESCAPES.matcher(str).replaceAll("$1");
            } 
            str3 = str;
            if ("uri".equals(object))
              try {
                str3 = URI.create(str).getSchemeSpecificPart();
              } catch (IllegalArgumentException illegalArgumentException) {
                str3 = str;
              }  
            if (list == null) {
              ArrayList<String> arrayList2 = new ArrayList(1);
              arrayList2.add(str3);
              arrayList1.add(arrayList2);
            } else {
              list.add(0, str3);
              arrayList1.add(list);
            } 
          } 
          i++;
          arrayList = arrayList1;
          continue;
        } 
      } 
      return (List)arrayList;
    } 
  }
  
  private static void maybeAppendComponent(String[] paramArrayOfString, int paramInt, StringBuilder paramStringBuilder) {
    String str = paramArrayOfString[paramInt];
    if (str != null && !str.isEmpty()) {
      if (paramStringBuilder.length() > 0)
        paramStringBuilder.append(' '); 
      paramStringBuilder.append(paramArrayOfString[paramInt]);
    } 
  }
  
  private static void maybeAppendFragment(ByteArrayOutputStream paramByteArrayOutputStream, String paramString, StringBuilder paramStringBuilder) {
    if (paramByteArrayOutputStream.size() > 0) {
      String str;
      byte[] arrayOfByte = paramByteArrayOutputStream.toByteArray();
      if (paramString == null) {
        paramString = new String(arrayOfByte, StandardCharsets.UTF_8);
      } else {
        try {
          String str1 = new String();
          this(arrayOfByte, paramString);
          paramString = str1;
        } catch (UnsupportedEncodingException unsupportedEncodingException) {
          str = new String(arrayOfByte, StandardCharsets.UTF_8);
        } 
      } 
      paramByteArrayOutputStream.reset();
      paramStringBuilder.append(str);
    } 
  }
  
  private static String toPrimaryValue(List<String> paramList) {
    return (paramList == null || paramList.isEmpty()) ? null : paramList.get(0);
  }
  
  private static String[] toPrimaryValues(Collection<List<String>> paramCollection) {
    if (paramCollection == null || paramCollection.isEmpty())
      return null; 
    ArrayList<String> arrayList = new ArrayList(paramCollection.size());
    Iterator<List<String>> iterator = paramCollection.iterator();
    while (iterator.hasNext()) {
      String str = ((List<String>)iterator.next()).get(0);
      if (str != null && !str.isEmpty())
        arrayList.add(str); 
    } 
    return arrayList.<String>toArray(EMPTY_STR_ARRAY);
  }
  
  private static String[] toTypes(Collection<List<String>> paramCollection) {
    if (paramCollection == null || paramCollection.isEmpty())
      return null; 
    ArrayList<String> arrayList = new ArrayList(paramCollection.size());
    for (List<String> list : paramCollection) {
      String str = list.get(0);
      if (str != null && !str.isEmpty()) {
        byte b = 1;
        while (true) {
          if (b < list.size()) {
            str = list.get(b);
            int i = str.indexOf('=');
            if (i < 0)
              break; 
            if ("TYPE".equalsIgnoreCase(str.substring(0, i))) {
              str = str.substring(i + 1);
              break;
            } 
            b++;
            continue;
          } 
          str = null;
          break;
        } 
        arrayList.add(str);
      } 
    } 
    return arrayList.<String>toArray(EMPTY_STR_ARRAY);
  }
  
  public AddressBookParsedResult parse(Result paramResult) {
    String[] arrayOfString1;
    String[] arrayOfString2;
    String str = getMassagedText(paramResult);
    Matcher matcher = BEGIN_VCARD.matcher(str);
    if (!matcher.find() || matcher.start() != 0)
      return null; 
    List<List<String>> list1 = matchVCardPrefixedField("FN", str, true, false);
    List<List<String>> list2 = list1;
    if (list1 == null) {
      list2 = matchVCardPrefixedField("N", str, true, false);
      formatNames(list2);
    } 
    list1 = (List)matchSingleVCardPrefixedField("NICKNAME", str, true, false);
    if (list1 == null) {
      arrayOfString2 = null;
    } else {
      arrayOfString2 = COMMA.split((CharSequence)list1.get(0));
    } 
    List<List<String>> list8 = matchVCardPrefixedField("TEL", str, true, false);
    List<List<String>> list7 = matchVCardPrefixedField("EMAIL", str, true, false);
    List<String> list6 = matchSingleVCardPrefixedField("NOTE", str, false, false);
    List<List<String>> list5 = matchVCardPrefixedField("ADR", str, true, true);
    List<String> list4 = matchSingleVCardPrefixedField("ORG", str, true, true);
    List<String> list3 = matchSingleVCardPrefixedField("BDAY", str, true, false);
    if (list3 != null && !isLikeVCardDate(list3.get(0)))
      list3 = null; 
    List<String> list10 = matchSingleVCardPrefixedField("TITLE", str, true, false);
    List<List<String>> list11 = matchVCardPrefixedField("URL", str, true, false);
    List<String> list9 = matchSingleVCardPrefixedField("IMPP", str, true, false);
    list1 = (List)matchSingleVCardPrefixedField("GEO", str, true, false);
    if (list1 == null) {
      list1 = null;
    } else {
      arrayOfString1 = SEMICOLON_OR_COMMA.split((CharSequence)list1.get(0));
    } 
    if (arrayOfString1 != null && arrayOfString1.length != 2)
      arrayOfString1 = null; 
    return new AddressBookParsedResult(toPrimaryValues(list2), arrayOfString2, null, toPrimaryValues(list8), toTypes(list8), toPrimaryValues(list7), toTypes(list7), toPrimaryValue(list9), toPrimaryValue(list6), toPrimaryValues(list5), toTypes(list5), toPrimaryValue(list4), toPrimaryValue(list3), toPrimaryValue(list10), toPrimaryValues(list11), arrayOfString1);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\VCardResultParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */