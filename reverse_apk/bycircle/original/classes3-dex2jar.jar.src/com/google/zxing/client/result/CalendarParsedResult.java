package com.google.zxing.client.result;

import java.text.DateFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.GregorianCalendar;
import java.util.Locale;
import java.util.TimeZone;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public final class CalendarParsedResult extends ParsedResult {
  private static final Pattern DATE_TIME;
  
  private static final Pattern RFC2445_DURATION = Pattern.compile("P(?:(\\d+)W)?(?:(\\d+)D)?(?:T(?:(\\d+)H)?(?:(\\d+)M)?(?:(\\d+)S)?)?");
  
  private static final long[] RFC2445_DURATION_FIELD_UNITS = new long[] { 604800000L, 86400000L, 3600000L, 60000L, 1000L };
  
  private final String[] attendees;
  
  private final String description;
  
  private final long end;
  
  private final boolean endAllDay;
  
  private final double latitude;
  
  private final String location;
  
  private final double longitude;
  
  private final String organizer;
  
  private final long start;
  
  private final boolean startAllDay;
  
  private final String summary;
  
  static {
    DATE_TIME = Pattern.compile("[0-9]{8}(T[0-9]{6}Z?)?");
  }
  
  public CalendarParsedResult(String paramString1, String paramString2, String paramString3, String paramString4, String paramString5, String paramString6, String[] paramArrayOfString, String paramString7, double paramDouble1, double paramDouble2) {
    // Byte code:
    //   0: aload_0
    //   1: getstatic com/google/zxing/client/result/ParsedResultType.CALENDAR : Lcom/google/zxing/client/result/ParsedResultType;
    //   4: invokespecial <init> : (Lcom/google/zxing/client/result/ParsedResultType;)V
    //   7: aload_0
    //   8: aload_1
    //   9: putfield summary : Ljava/lang/String;
    //   12: aload_2
    //   13: invokestatic parseDate : (Ljava/lang/String;)J
    //   16: lstore #18
    //   18: aload_0
    //   19: lload #18
    //   21: putfield start : J
    //   24: aload_3
    //   25: ifnonnull -> 66
    //   28: aload #4
    //   30: invokestatic parseDurationMS : (Ljava/lang/CharSequence;)J
    //   33: lstore #16
    //   35: lload #16
    //   37: lconst_0
    //   38: lcmp
    //   39: ifge -> 50
    //   42: ldc2_w -1
    //   45: lstore #16
    //   47: goto -> 57
    //   50: lload #18
    //   52: lload #16
    //   54: ladd
    //   55: lstore #16
    //   57: aload_0
    //   58: lload #16
    //   60: putfield end : J
    //   63: goto -> 74
    //   66: aload_0
    //   67: aload_3
    //   68: invokestatic parseDate : (Ljava/lang/String;)J
    //   71: putfield end : J
    //   74: aload_2
    //   75: invokevirtual length : ()I
    //   78: istore #13
    //   80: iconst_1
    //   81: istore #15
    //   83: iload #13
    //   85: bipush #8
    //   87: if_icmpne -> 96
    //   90: iconst_1
    //   91: istore #14
    //   93: goto -> 99
    //   96: iconst_0
    //   97: istore #14
    //   99: aload_0
    //   100: iload #14
    //   102: putfield startAllDay : Z
    //   105: aload_3
    //   106: ifnull -> 125
    //   109: aload_3
    //   110: invokevirtual length : ()I
    //   113: bipush #8
    //   115: if_icmpne -> 125
    //   118: iload #15
    //   120: istore #14
    //   122: goto -> 128
    //   125: iconst_0
    //   126: istore #14
    //   128: aload_0
    //   129: iload #14
    //   131: putfield endAllDay : Z
    //   134: aload_0
    //   135: aload #5
    //   137: putfield location : Ljava/lang/String;
    //   140: aload_0
    //   141: aload #6
    //   143: putfield organizer : Ljava/lang/String;
    //   146: aload_0
    //   147: aload #7
    //   149: putfield attendees : [Ljava/lang/String;
    //   152: aload_0
    //   153: aload #8
    //   155: putfield description : Ljava/lang/String;
    //   158: aload_0
    //   159: dload #9
    //   161: putfield latitude : D
    //   164: aload_0
    //   165: dload #11
    //   167: putfield longitude : D
    //   170: return
    //   171: astore_1
    //   172: new java/lang/IllegalArgumentException
    //   175: dup
    //   176: aload_1
    //   177: invokevirtual toString : ()Ljava/lang/String;
    //   180: invokespecial <init> : (Ljava/lang/String;)V
    //   183: athrow
    //   184: astore_1
    //   185: new java/lang/IllegalArgumentException
    //   188: dup
    //   189: aload_1
    //   190: invokevirtual toString : ()Ljava/lang/String;
    //   193: invokespecial <init> : (Ljava/lang/String;)V
    //   196: athrow
    // Exception table:
    //   from	to	target	type
    //   12	24	184	java/text/ParseException
    //   66	74	171	java/text/ParseException
  }
  
  private static String format(boolean paramBoolean, long paramLong) {
    DateFormat dateFormat;
    if (paramLong < 0L)
      return null; 
    if (paramBoolean) {
      dateFormat = DateFormat.getDateInstance(2);
    } else {
      dateFormat = DateFormat.getDateTimeInstance(2, 2);
    } 
    return dateFormat.format(Long.valueOf(paramLong));
  }
  
  private static long parseDate(String paramString) throws ParseException {
    GregorianCalendar gregorianCalendar;
    if (DATE_TIME.matcher(paramString).matches()) {
      if (paramString.length() == 8) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyyMMdd", Locale.ENGLISH);
        simpleDateFormat.setTimeZone(TimeZone.getTimeZone("GMT"));
        return simpleDateFormat.parse(paramString).getTime();
      } 
      if (paramString.length() == 16 && paramString.charAt(15) == 'Z') {
        long l = parseDateTimeString(paramString.substring(0, 15));
        gregorianCalendar = new GregorianCalendar();
        l += gregorianCalendar.get(15);
        gregorianCalendar.setTime(new Date(l));
        return l + gregorianCalendar.get(16);
      } 
      return parseDateTimeString((String)gregorianCalendar);
    } 
    throw new ParseException(gregorianCalendar, 0);
  }
  
  private static long parseDateTimeString(String paramString) throws ParseException {
    return (new SimpleDateFormat("yyyyMMdd'T'HHmmss", Locale.ENGLISH)).parse(paramString).getTime();
  }
  
  private static long parseDurationMS(CharSequence paramCharSequence) {
    if (paramCharSequence == null)
      return -1L; 
    Matcher matcher = RFC2445_DURATION.matcher(paramCharSequence);
    if (!matcher.matches())
      return -1L; 
    long l = 0L;
    int i = 0;
    while (true) {
      long[] arrayOfLong = RFC2445_DURATION_FIELD_UNITS;
      if (i < arrayOfLong.length) {
        int j = i + 1;
        paramCharSequence = matcher.group(j);
        long l1 = l;
        if (paramCharSequence != null)
          l1 = l + arrayOfLong[i] * Integer.parseInt((String)paramCharSequence); 
        i = j;
        l = l1;
        continue;
      } 
      return l;
    } 
  }
  
  public String[] getAttendees() {
    return this.attendees;
  }
  
  public String getDescription() {
    return this.description;
  }
  
  public String getDisplayResult() {
    StringBuilder stringBuilder = new StringBuilder(100);
    maybeAppend(this.summary, stringBuilder);
    maybeAppend(format(this.startAllDay, this.start), stringBuilder);
    maybeAppend(format(this.endAllDay, this.end), stringBuilder);
    maybeAppend(this.location, stringBuilder);
    maybeAppend(this.organizer, stringBuilder);
    maybeAppend(this.attendees, stringBuilder);
    maybeAppend(this.description, stringBuilder);
    return stringBuilder.toString();
  }
  
  @Deprecated
  public Date getEnd() {
    Date date;
    if (this.end < 0L) {
      date = null;
    } else {
      date = new Date(this.end);
    } 
    return date;
  }
  
  public long getEndTimestamp() {
    return this.end;
  }
  
  public double getLatitude() {
    return this.latitude;
  }
  
  public String getLocation() {
    return this.location;
  }
  
  public double getLongitude() {
    return this.longitude;
  }
  
  public String getOrganizer() {
    return this.organizer;
  }
  
  @Deprecated
  public Date getStart() {
    return new Date(this.start);
  }
  
  public long getStartTimestamp() {
    return this.start;
  }
  
  public String getSummary() {
    return this.summary;
  }
  
  public boolean isEndAllDay() {
    return this.endAllDay;
  }
  
  public boolean isStartAllDay() {
    return this.startAllDay;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\CalendarParsedResult.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */