package com.google.android.material.datepicker;

import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.content.res.AppCompatResources;
import androidx.core.graphics.Insets;
import androidx.core.util.Pair;
import androidx.core.view.OnApplyWindowInsetsListener;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.fragment.app.DialogFragment;
import androidx.fragment.app.FragmentTransaction;
import com.google.android.material.R;
import com.google.android.material.dialog.InsetDialogOnTouchListener;
import com.google.android.material.internal.CheckableImageButton;
import com.google.android.material.internal.EdgeToEdgeUtils;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.resources.MaterialAttributes;
import com.google.android.material.shape.MaterialShapeDrawable;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.text.SimpleDateFormat;
import java.util.Iterator;
import java.util.LinkedHashSet;

public class MaterialDatePicker<S> extends DialogFragment {
  private static final String CALENDAR_CONSTRAINTS_KEY = "CALENDAR_CONSTRAINTS_KEY";
  
  static final Object CANCEL_BUTTON_TAG;
  
  static final Object CONFIRM_BUTTON_TAG = "CONFIRM_BUTTON_TAG";
  
  private static final String DATE_SELECTOR_KEY = "DATE_SELECTOR_KEY";
  
  private static final String DAY_VIEW_DECORATOR_KEY = "DAY_VIEW_DECORATOR_KEY";
  
  public static final int INPUT_MODE_CALENDAR = 0;
  
  private static final String INPUT_MODE_KEY = "INPUT_MODE_KEY";
  
  public static final int INPUT_MODE_TEXT = 1;
  
  private static final String NEGATIVE_BUTTON_CONTENT_DESCRIPTION_KEY = "NEGATIVE_BUTTON_CONTENT_DESCRIPTION_KEY";
  
  private static final String NEGATIVE_BUTTON_CONTENT_DESCRIPTION_RES_ID_KEY = "NEGATIVE_BUTTON_CONTENT_DESCRIPTION_RES_ID_KEY";
  
  private static final String NEGATIVE_BUTTON_TEXT_KEY = "NEGATIVE_BUTTON_TEXT_KEY";
  
  private static final String NEGATIVE_BUTTON_TEXT_RES_ID_KEY = "NEGATIVE_BUTTON_TEXT_RES_ID_KEY";
  
  private static final String OVERRIDE_THEME_RES_ID = "OVERRIDE_THEME_RES_ID";
  
  private static final String POSITIVE_BUTTON_CONTENT_DESCRIPTION_KEY = "POSITIVE_BUTTON_CONTENT_DESCRIPTION_KEY";
  
  private static final String POSITIVE_BUTTON_CONTENT_DESCRIPTION_RES_ID_KEY = "POSITIVE_BUTTON_CONTENT_DESCRIPTION_RES_ID_KEY";
  
  private static final String POSITIVE_BUTTON_TEXT_KEY = "POSITIVE_BUTTON_TEXT_KEY";
  
  private static final String POSITIVE_BUTTON_TEXT_RES_ID_KEY = "POSITIVE_BUTTON_TEXT_RES_ID_KEY";
  
  private static final String TITLE_TEXT_KEY = "TITLE_TEXT_KEY";
  
  private static final String TITLE_TEXT_RES_ID_KEY = "TITLE_TEXT_RES_ID_KEY";
  
  static final Object TOGGLE_BUTTON_TAG;
  
  private MaterialShapeDrawable background;
  
  private MaterialCalendar<S> calendar;
  
  private CalendarConstraints calendarConstraints;
  
  private Button confirmButton;
  
  private DateSelector<S> dateSelector;
  
  private DayViewDecorator dayViewDecorator;
  
  private boolean edgeToEdgeEnabled;
  
  private CharSequence fullTitleText;
  
  private boolean fullscreen;
  
  private TextView headerSelectionText;
  
  private TextView headerTitleTextView;
  
  private CheckableImageButton headerToggleButton;
  
  private int inputMode;
  
  private CharSequence negativeButtonContentDescription;
  
  private int negativeButtonContentDescriptionResId;
  
  private CharSequence negativeButtonText;
  
  private int negativeButtonTextResId;
  
  private final LinkedHashSet<DialogInterface.OnCancelListener> onCancelListeners = new LinkedHashSet<>();
  
  private final LinkedHashSet<DialogInterface.OnDismissListener> onDismissListeners = new LinkedHashSet<>();
  
  private final LinkedHashSet<View.OnClickListener> onNegativeButtonClickListeners = new LinkedHashSet<>();
  
  private final LinkedHashSet<MaterialPickerOnPositiveButtonClickListener<? super S>> onPositiveButtonClickListeners = new LinkedHashSet<>();
  
  private int overrideThemeResId;
  
  private PickerFragment<S> pickerFragment;
  
  private CharSequence positiveButtonContentDescription;
  
  private int positiveButtonContentDescriptionResId;
  
  private CharSequence positiveButtonText;
  
  private int positiveButtonTextResId;
  
  private CharSequence singleLineTitleText;
  
  private CharSequence titleText;
  
  private int titleTextResId;
  
  static {
    CANCEL_BUTTON_TAG = "CANCEL_BUTTON_TAG";
    TOGGLE_BUTTON_TAG = "TOGGLE_BUTTON_TAG";
  }
  
  private static Drawable createHeaderToggleDrawable(Context paramContext) {
    StateListDrawable stateListDrawable = new StateListDrawable();
    Drawable drawable2 = AppCompatResources.getDrawable(paramContext, R.drawable.material_ic_calendar_black_24dp);
    stateListDrawable.addState(new int[] { 16842912 }, drawable2);
    Drawable drawable1 = AppCompatResources.getDrawable(paramContext, R.drawable.material_ic_edit_black_24dp);
    stateListDrawable.addState(new int[0], drawable1);
    return (Drawable)stateListDrawable;
  }
  
  private void enableEdgeToEdgeIfNeeded(Window paramWindow) {
    if (this.edgeToEdgeEnabled)
      return; 
    final View headerLayout = requireView().findViewById(R.id.fullscreen_header);
    EdgeToEdgeUtils.applyEdgeToEdge(paramWindow, true, ViewUtils.getBackgroundColor(view), null);
    final int originalPaddingTop = view.getPaddingTop();
    final int originalPaddingLeft = view.getPaddingLeft();
    final int originalPaddingRight = view.getPaddingRight();
    ViewCompat.setOnApplyWindowInsetsListener(view, new OnApplyWindowInsetsListener() {
          final MaterialDatePicker this$0;
          
          final View val$headerLayout;
          
          final int val$originalHeaderHeight;
          
          final int val$originalPaddingLeft;
          
          final int val$originalPaddingRight;
          
          final int val$originalPaddingTop;
          
          public WindowInsetsCompat onApplyWindowInsets(View param1View, WindowInsetsCompat param1WindowInsetsCompat) {
            Insets insets = param1WindowInsetsCompat.getInsets(WindowInsetsCompat.Type.systemBars());
            if (originalHeaderHeight >= 0) {
              (headerLayout.getLayoutParams()).height = originalHeaderHeight + insets.top;
              param1View = headerLayout;
              param1View.setLayoutParams(param1View.getLayoutParams());
            } 
            headerLayout.setPadding(originalPaddingLeft + insets.left, originalPaddingTop + insets.top, originalPaddingRight + insets.right, headerLayout.getPaddingBottom());
            return param1WindowInsetsCompat;
          }
        });
    this.edgeToEdgeEnabled = true;
  }
  
  private DateSelector<S> getDateSelector() {
    if (this.dateSelector == null)
      this.dateSelector = (DateSelector<S>)getArguments().getParcelable("DATE_SELECTOR_KEY"); 
    return this.dateSelector;
  }
  
  private static CharSequence getFirstLineBySeparator(CharSequence paramCharSequence) {
    if (paramCharSequence != null) {
      String[] arrayOfString = TextUtils.split(String.valueOf(paramCharSequence), "\n");
      if (arrayOfString.length > 1)
        paramCharSequence = arrayOfString[0]; 
      return paramCharSequence;
    } 
    return null;
  }
  
  private String getHeaderContentDescription() {
    return getDateSelector().getSelectionContentDescription(requireContext());
  }
  
  private static int getPaddedPickerWidth(Context paramContext) {
    Resources resources = paramContext.getResources();
    int j = resources.getDimensionPixelOffset(R.dimen.mtrl_calendar_content_padding);
    int i = (Month.current()).daysInWeek;
    return j * 2 + resources.getDimensionPixelSize(R.dimen.mtrl_calendar_day_width) * i + (i - 1) * resources.getDimensionPixelOffset(R.dimen.mtrl_calendar_month_horizontal_padding);
  }
  
  private int getThemeResId(Context paramContext) {
    int i = this.overrideThemeResId;
    return (i != 0) ? i : getDateSelector().getDefaultThemeResId(paramContext);
  }
  
  private void initHeaderToggle(Context paramContext) {
    boolean bool;
    this.headerToggleButton.setTag(TOGGLE_BUTTON_TAG);
    this.headerToggleButton.setImageDrawable(createHeaderToggleDrawable(paramContext));
    CheckableImageButton checkableImageButton = this.headerToggleButton;
    if (this.inputMode != 0) {
      bool = true;
    } else {
      bool = false;
    } 
    checkableImageButton.setChecked(bool);
    ViewCompat.setAccessibilityDelegate((View)this.headerToggleButton, null);
    updateToggleContentDescription(this.headerToggleButton);
    this.headerToggleButton.setOnClickListener(new MaterialDatePicker$$ExternalSyntheticLambda0(this));
  }
  
  static boolean isFullscreen(Context paramContext) {
    return readMaterialCalendarStyleBoolean(paramContext, 16843277);
  }
  
  private boolean isLandscape() {
    boolean bool;
    if ((getResources().getConfiguration()).orientation == 2) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  static boolean isNestedScrollable(Context paramContext) {
    return readMaterialCalendarStyleBoolean(paramContext, R.attr.nestedScrollable);
  }
  
  static <S> MaterialDatePicker<S> newInstance(Builder<S> paramBuilder) {
    MaterialDatePicker<S> materialDatePicker = new MaterialDatePicker();
    Bundle bundle = new Bundle();
    bundle.putInt("OVERRIDE_THEME_RES_ID", paramBuilder.overrideThemeResId);
    bundle.putParcelable("DATE_SELECTOR_KEY", paramBuilder.dateSelector);
    bundle.putParcelable("CALENDAR_CONSTRAINTS_KEY", paramBuilder.calendarConstraints);
    bundle.putParcelable("DAY_VIEW_DECORATOR_KEY", paramBuilder.dayViewDecorator);
    bundle.putInt("TITLE_TEXT_RES_ID_KEY", paramBuilder.titleTextResId);
    bundle.putCharSequence("TITLE_TEXT_KEY", paramBuilder.titleText);
    bundle.putInt("INPUT_MODE_KEY", paramBuilder.inputMode);
    bundle.putInt("POSITIVE_BUTTON_TEXT_RES_ID_KEY", paramBuilder.positiveButtonTextResId);
    bundle.putCharSequence("POSITIVE_BUTTON_TEXT_KEY", paramBuilder.positiveButtonText);
    bundle.putInt("POSITIVE_BUTTON_CONTENT_DESCRIPTION_RES_ID_KEY", paramBuilder.positiveButtonContentDescriptionResId);
    bundle.putCharSequence("POSITIVE_BUTTON_CONTENT_DESCRIPTION_KEY", paramBuilder.positiveButtonContentDescription);
    bundle.putInt("NEGATIVE_BUTTON_TEXT_RES_ID_KEY", paramBuilder.negativeButtonTextResId);
    bundle.putCharSequence("NEGATIVE_BUTTON_TEXT_KEY", paramBuilder.negativeButtonText);
    bundle.putInt("NEGATIVE_BUTTON_CONTENT_DESCRIPTION_RES_ID_KEY", paramBuilder.negativeButtonContentDescriptionResId);
    bundle.putCharSequence("NEGATIVE_BUTTON_CONTENT_DESCRIPTION_KEY", paramBuilder.negativeButtonContentDescription);
    materialDatePicker.setArguments(bundle);
    return materialDatePicker;
  }
  
  static boolean readMaterialCalendarStyleBoolean(Context paramContext, int paramInt) {
    TypedArray typedArray = paramContext.obtainStyledAttributes(MaterialAttributes.resolveOrThrow(paramContext, R.attr.materialCalendarStyle, MaterialCalendar.class.getCanonicalName()), new int[] { paramInt });
    boolean bool = typedArray.getBoolean(0, false);
    typedArray.recycle();
    return bool;
  }
  
  private void startPickerFragment() {
    MaterialTextInputPicker<S> materialTextInputPicker;
    int i = getThemeResId(requireContext());
    MaterialCalendar<S> materialCalendar = MaterialCalendar.newInstance(getDateSelector(), i, this.calendarConstraints, this.dayViewDecorator);
    this.calendar = materialCalendar;
    if (this.inputMode == 1)
      materialTextInputPicker = MaterialTextInputPicker.newInstance(getDateSelector(), i, this.calendarConstraints); 
    this.pickerFragment = materialTextInputPicker;
    updateTitle();
    updateHeader(getHeaderText());
    FragmentTransaction fragmentTransaction = getChildFragmentManager().beginTransaction();
    fragmentTransaction.replace(R.id.mtrl_calendar_frame, this.pickerFragment);
    fragmentTransaction.commitNow();
    this.pickerFragment.addOnSelectionChangedListener(new OnSelectionChangedListener<S>() {
          final MaterialDatePicker this$0;
          
          public void onIncompleteSelectionChanged() {
            MaterialDatePicker.this.confirmButton.setEnabled(false);
          }
          
          public void onSelectionChanged(S param1S) {
            MaterialDatePicker materialDatePicker = MaterialDatePicker.this;
            materialDatePicker.updateHeader(materialDatePicker.getHeaderText());
            MaterialDatePicker.this.confirmButton.setEnabled(MaterialDatePicker.this.getDateSelector().isSelectionComplete());
          }
        });
  }
  
  public static long thisMonthInUtcMilliseconds() {
    return (Month.current()).timeInMillis;
  }
  
  public static long todayInUtcMilliseconds() {
    return UtcDates.getTodayCalendar().getTimeInMillis();
  }
  
  private void updateTitle() {
    CharSequence charSequence;
    TextView textView = this.headerTitleTextView;
    if (this.inputMode == 1 && isLandscape()) {
      charSequence = this.singleLineTitleText;
    } else {
      charSequence = this.fullTitleText;
    } 
    textView.setText(charSequence);
  }
  
  private void updateToggleContentDescription(CheckableImageButton paramCheckableImageButton) {
    String str;
    if (this.inputMode == 1) {
      str = paramCheckableImageButton.getContext().getString(R.string.mtrl_picker_toggle_to_calendar_input_mode);
    } else {
      str = str.getContext().getString(R.string.mtrl_picker_toggle_to_text_input_mode);
    } 
    this.headerToggleButton.setContentDescription(str);
  }
  
  public boolean addOnCancelListener(DialogInterface.OnCancelListener paramOnCancelListener) {
    return this.onCancelListeners.add(paramOnCancelListener);
  }
  
  public boolean addOnDismissListener(DialogInterface.OnDismissListener paramOnDismissListener) {
    return this.onDismissListeners.add(paramOnDismissListener);
  }
  
  public boolean addOnNegativeButtonClickListener(View.OnClickListener paramOnClickListener) {
    return this.onNegativeButtonClickListeners.add(paramOnClickListener);
  }
  
  public boolean addOnPositiveButtonClickListener(MaterialPickerOnPositiveButtonClickListener<? super S> paramMaterialPickerOnPositiveButtonClickListener) {
    return this.onPositiveButtonClickListeners.add(paramMaterialPickerOnPositiveButtonClickListener);
  }
  
  public void clearOnCancelListeners() {
    this.onCancelListeners.clear();
  }
  
  public void clearOnDismissListeners() {
    this.onDismissListeners.clear();
  }
  
  public void clearOnNegativeButtonClickListeners() {
    this.onNegativeButtonClickListeners.clear();
  }
  
  public void clearOnPositiveButtonClickListeners() {
    this.onPositiveButtonClickListeners.clear();
  }
  
  public String getHeaderText() {
    return getDateSelector().getSelectionDisplayString(getContext());
  }
  
  public int getInputMode() {
    return this.inputMode;
  }
  
  public final S getSelection() {
    return getDateSelector().getSelection();
  }
  
  public final void onCancel(DialogInterface paramDialogInterface) {
    Iterator<DialogInterface.OnCancelListener> iterator = this.onCancelListeners.iterator();
    while (iterator.hasNext())
      ((DialogInterface.OnCancelListener)iterator.next()).onCancel(paramDialogInterface); 
    super.onCancel(paramDialogInterface);
  }
  
  public final void onCreate(Bundle paramBundle) {
    super.onCreate(paramBundle);
    Bundle bundle = paramBundle;
    if (paramBundle == null)
      bundle = getArguments(); 
    this.overrideThemeResId = bundle.getInt("OVERRIDE_THEME_RES_ID");
    this.dateSelector = (DateSelector<S>)bundle.getParcelable("DATE_SELECTOR_KEY");
    this.calendarConstraints = (CalendarConstraints)bundle.getParcelable("CALENDAR_CONSTRAINTS_KEY");
    this.dayViewDecorator = (DayViewDecorator)bundle.getParcelable("DAY_VIEW_DECORATOR_KEY");
    this.titleTextResId = bundle.getInt("TITLE_TEXT_RES_ID_KEY");
    this.titleText = bundle.getCharSequence("TITLE_TEXT_KEY");
    this.inputMode = bundle.getInt("INPUT_MODE_KEY");
    this.positiveButtonTextResId = bundle.getInt("POSITIVE_BUTTON_TEXT_RES_ID_KEY");
    this.positiveButtonText = bundle.getCharSequence("POSITIVE_BUTTON_TEXT_KEY");
    this.positiveButtonContentDescriptionResId = bundle.getInt("POSITIVE_BUTTON_CONTENT_DESCRIPTION_RES_ID_KEY");
    this.positiveButtonContentDescription = bundle.getCharSequence("POSITIVE_BUTTON_CONTENT_DESCRIPTION_KEY");
    this.negativeButtonTextResId = bundle.getInt("NEGATIVE_BUTTON_TEXT_RES_ID_KEY");
    this.negativeButtonText = bundle.getCharSequence("NEGATIVE_BUTTON_TEXT_KEY");
    this.negativeButtonContentDescriptionResId = bundle.getInt("NEGATIVE_BUTTON_CONTENT_DESCRIPTION_RES_ID_KEY");
    this.negativeButtonContentDescription = bundle.getCharSequence("NEGATIVE_BUTTON_CONTENT_DESCRIPTION_KEY");
    CharSequence charSequence = this.titleText;
    if (charSequence == null)
      charSequence = requireContext().getResources().getText(this.titleTextResId); 
    this.fullTitleText = charSequence;
    this.singleLineTitleText = getFirstLineBySeparator(charSequence);
  }
  
  public final Dialog onCreateDialog(Bundle paramBundle) {
    Dialog dialog = new Dialog(requireContext(), getThemeResId(requireContext()));
    Context context = dialog.getContext();
    this.fullscreen = isFullscreen(context);
    this.background = new MaterialShapeDrawable(context, null, R.attr.materialCalendarStyle, R.style.Widget_MaterialComponents_MaterialCalendar);
    TypedArray typedArray = context.obtainStyledAttributes(null, R.styleable.MaterialCalendar, R.attr.materialCalendarStyle, R.style.Widget_MaterialComponents_MaterialCalendar);
    int i = typedArray.getColor(R.styleable.MaterialCalendar_backgroundTint, 0);
    typedArray.recycle();
    this.background.initializeElevationOverlay(context);
    this.background.setFillColor(ColorStateList.valueOf(i));
    this.background.setElevation(dialog.getWindow().getDecorView().getElevation());
    return dialog;
  }
  
  public final View onCreateView(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, Bundle paramBundle) {
    int i;
    if (this.fullscreen) {
      i = R.layout.mtrl_picker_fullscreen;
    } else {
      i = R.layout.mtrl_picker_dialog;
    } 
    View view = paramLayoutInflater.inflate(i, paramViewGroup);
    Context context = view.getContext();
    DayViewDecorator dayViewDecorator = this.dayViewDecorator;
    if (dayViewDecorator != null)
      dayViewDecorator.initialize(context); 
    if (this.fullscreen) {
      view.findViewById(R.id.mtrl_calendar_frame).setLayoutParams((ViewGroup.LayoutParams)new LinearLayout.LayoutParams(getPaddedPickerWidth(context), -2));
    } else {
      view.findViewById(R.id.mtrl_calendar_main_pane).setLayoutParams((ViewGroup.LayoutParams)new LinearLayout.LayoutParams(getPaddedPickerWidth(context), -1));
    } 
    TextView textView = (TextView)view.findViewById(R.id.mtrl_picker_header_selection_text);
    this.headerSelectionText = textView;
    textView.setAccessibilityLiveRegion(1);
    this.headerToggleButton = (CheckableImageButton)view.findViewById(R.id.mtrl_picker_header_toggle);
    this.headerTitleTextView = (TextView)view.findViewById(R.id.mtrl_picker_title_text);
    initHeaderToggle(context);
    this.confirmButton = (Button)view.findViewById(R.id.confirm_button);
    if (getDateSelector().isSelectionComplete()) {
      this.confirmButton.setEnabled(true);
    } else {
      this.confirmButton.setEnabled(false);
    } 
    this.confirmButton.setTag(CONFIRM_BUTTON_TAG);
    CharSequence charSequence1 = this.positiveButtonText;
    if (charSequence1 != null) {
      this.confirmButton.setText(charSequence1);
    } else {
      i = this.positiveButtonTextResId;
      if (i != 0)
        this.confirmButton.setText(i); 
    } 
    charSequence1 = this.positiveButtonContentDescription;
    if (charSequence1 != null) {
      this.confirmButton.setContentDescription(charSequence1);
    } else if (this.positiveButtonContentDescriptionResId != 0) {
      this.confirmButton.setContentDescription(getContext().getResources().getText(this.positiveButtonContentDescriptionResId));
    } 
    this.confirmButton.setOnClickListener(new MaterialDatePicker$$ExternalSyntheticLambda1(this));
    Button button = (Button)view.findViewById(R.id.cancel_button);
    button.setTag(CANCEL_BUTTON_TAG);
    CharSequence charSequence2 = this.negativeButtonText;
    if (charSequence2 != null) {
      button.setText(charSequence2);
    } else {
      i = this.negativeButtonTextResId;
      if (i != 0)
        button.setText(i); 
    } 
    charSequence2 = this.negativeButtonContentDescription;
    if (charSequence2 != null) {
      button.setContentDescription(charSequence2);
    } else if (this.negativeButtonContentDescriptionResId != 0) {
      button.setContentDescription(getContext().getResources().getText(this.negativeButtonContentDescriptionResId));
    } 
    button.setOnClickListener(new MaterialDatePicker$$ExternalSyntheticLambda2(this));
    return view;
  }
  
  public final void onDismiss(DialogInterface paramDialogInterface) {
    Iterator<DialogInterface.OnDismissListener> iterator = this.onDismissListeners.iterator();
    while (iterator.hasNext())
      ((DialogInterface.OnDismissListener)iterator.next()).onDismiss(paramDialogInterface); 
    ViewGroup viewGroup = (ViewGroup)getView();
    if (viewGroup != null)
      viewGroup.removeAllViews(); 
    super.onDismiss(paramDialogInterface);
  }
  
  public void onNegativeButtonClick(View paramView) {
    Iterator<View.OnClickListener> iterator = this.onNegativeButtonClickListeners.iterator();
    while (iterator.hasNext())
      ((View.OnClickListener)iterator.next()).onClick(paramView); 
    dismiss();
  }
  
  public void onPositiveButtonClick(View paramView) {
    Iterator<MaterialPickerOnPositiveButtonClickListener<? super S>> iterator = this.onPositiveButtonClickListeners.iterator();
    while (iterator.hasNext())
      ((MaterialPickerOnPositiveButtonClickListener<S>)iterator.next()).onPositiveButtonClick(getSelection()); 
    dismiss();
  }
  
  public final void onSaveInstanceState(Bundle paramBundle) {
    Month month;
    super.onSaveInstanceState(paramBundle);
    paramBundle.putInt("OVERRIDE_THEME_RES_ID", this.overrideThemeResId);
    paramBundle.putParcelable("DATE_SELECTOR_KEY", this.dateSelector);
    CalendarConstraints.Builder builder = new CalendarConstraints.Builder(this.calendarConstraints);
    MaterialCalendar<S> materialCalendar = this.calendar;
    if (materialCalendar == null) {
      materialCalendar = null;
    } else {
      month = materialCalendar.getCurrentMonth();
    } 
    if (month != null)
      builder.setOpenAt(month.timeInMillis); 
    paramBundle.putParcelable("CALENDAR_CONSTRAINTS_KEY", builder.build());
    paramBundle.putParcelable("DAY_VIEW_DECORATOR_KEY", this.dayViewDecorator);
    paramBundle.putInt("TITLE_TEXT_RES_ID_KEY", this.titleTextResId);
    paramBundle.putCharSequence("TITLE_TEXT_KEY", this.titleText);
    paramBundle.putInt("INPUT_MODE_KEY", this.inputMode);
    paramBundle.putInt("POSITIVE_BUTTON_TEXT_RES_ID_KEY", this.positiveButtonTextResId);
    paramBundle.putCharSequence("POSITIVE_BUTTON_TEXT_KEY", this.positiveButtonText);
    paramBundle.putInt("POSITIVE_BUTTON_CONTENT_DESCRIPTION_RES_ID_KEY", this.positiveButtonContentDescriptionResId);
    paramBundle.putCharSequence("POSITIVE_BUTTON_CONTENT_DESCRIPTION_KEY", this.positiveButtonContentDescription);
    paramBundle.putInt("NEGATIVE_BUTTON_TEXT_RES_ID_KEY", this.negativeButtonTextResId);
    paramBundle.putCharSequence("NEGATIVE_BUTTON_TEXT_KEY", this.negativeButtonText);
    paramBundle.putInt("NEGATIVE_BUTTON_CONTENT_DESCRIPTION_RES_ID_KEY", this.negativeButtonContentDescriptionResId);
    paramBundle.putCharSequence("NEGATIVE_BUTTON_CONTENT_DESCRIPTION_KEY", this.negativeButtonContentDescription);
  }
  
  public void onStart() {
    super.onStart();
    Window window = requireDialog().getWindow();
    if (this.fullscreen) {
      window.setLayout(-1, -1);
      window.setBackgroundDrawable((Drawable)this.background);
      enableEdgeToEdgeIfNeeded(window);
    } else {
      window.setLayout(-2, -2);
      int i = getResources().getDimensionPixelOffset(R.dimen.mtrl_calendar_dialog_background_inset);
      Rect rect = new Rect(i, i, i, i);
      window.setBackgroundDrawable((Drawable)new InsetDrawable((Drawable)this.background, i, i, i, i));
      window.getDecorView().setOnTouchListener((View.OnTouchListener)new InsetDialogOnTouchListener(requireDialog(), rect));
    } 
    startPickerFragment();
  }
  
  public void onStop() {
    this.pickerFragment.clearOnSelectionChangedListeners();
    super.onStop();
  }
  
  public boolean removeOnCancelListener(DialogInterface.OnCancelListener paramOnCancelListener) {
    return this.onCancelListeners.remove(paramOnCancelListener);
  }
  
  public boolean removeOnDismissListener(DialogInterface.OnDismissListener paramOnDismissListener) {
    return this.onDismissListeners.remove(paramOnDismissListener);
  }
  
  public boolean removeOnNegativeButtonClickListener(View.OnClickListener paramOnClickListener) {
    return this.onNegativeButtonClickListeners.remove(paramOnClickListener);
  }
  
  public boolean removeOnPositiveButtonClickListener(MaterialPickerOnPositiveButtonClickListener<? super S> paramMaterialPickerOnPositiveButtonClickListener) {
    return this.onPositiveButtonClickListeners.remove(paramMaterialPickerOnPositiveButtonClickListener);
  }
  
  void updateHeader(String paramString) {
    this.headerSelectionText.setContentDescription(getHeaderContentDescription());
    this.headerSelectionText.setText(paramString);
  }
  
  public static final class Builder<S> {
    CalendarConstraints calendarConstraints;
    
    final DateSelector<S> dateSelector;
    
    DayViewDecorator dayViewDecorator;
    
    int inputMode = 0;
    
    CharSequence negativeButtonContentDescription = null;
    
    int negativeButtonContentDescriptionResId = 0;
    
    CharSequence negativeButtonText = null;
    
    int negativeButtonTextResId = 0;
    
    int overrideThemeResId = 0;
    
    CharSequence positiveButtonContentDescription = null;
    
    int positiveButtonContentDescriptionResId = 0;
    
    CharSequence positiveButtonText = null;
    
    int positiveButtonTextResId = 0;
    
    S selection = null;
    
    CharSequence titleText = null;
    
    int titleTextResId = 0;
    
    private Builder(DateSelector<S> param1DateSelector) {
      this.dateSelector = param1DateSelector;
    }
    
    private Month createDefaultOpenAt() {
      if (!this.dateSelector.getSelectedDays().isEmpty()) {
        Month month1 = Month.create(((Long)this.dateSelector.getSelectedDays().iterator().next()).longValue());
        if (monthInValidRange(month1, this.calendarConstraints))
          return month1; 
      } 
      Month month = Month.current();
      if (!monthInValidRange(month, this.calendarConstraints))
        month = this.calendarConstraints.getStart(); 
      return month;
    }
    
    public static <S> Builder<S> customDatePicker(DateSelector<S> param1DateSelector) {
      return new Builder<>(param1DateSelector);
    }
    
    public static Builder<Long> datePicker() {
      return new Builder<>(new SingleDateSelector());
    }
    
    public static Builder<Pair<Long, Long>> dateRangePicker() {
      return new Builder<>(new RangeDateSelector());
    }
    
    private static boolean monthInValidRange(Month param1Month, CalendarConstraints param1CalendarConstraints) {
      boolean bool;
      if (param1Month.compareTo(param1CalendarConstraints.getStart()) >= 0 && param1Month.compareTo(param1CalendarConstraints.getEnd()) <= 0) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    public MaterialDatePicker<S> build() {
      if (this.calendarConstraints == null)
        this.calendarConstraints = (new CalendarConstraints.Builder()).build(); 
      if (this.titleTextResId == 0)
        this.titleTextResId = this.dateSelector.getDefaultTitleResId(); 
      S s = this.selection;
      if (s != null)
        this.dateSelector.setSelection(s); 
      if (this.calendarConstraints.getOpenAt() == null)
        this.calendarConstraints.setOpenAt(createDefaultOpenAt()); 
      return MaterialDatePicker.newInstance(this);
    }
    
    public Builder<S> setCalendarConstraints(CalendarConstraints param1CalendarConstraints) {
      this.calendarConstraints = param1CalendarConstraints;
      return this;
    }
    
    public Builder<S> setDayViewDecorator(DayViewDecorator param1DayViewDecorator) {
      this.dayViewDecorator = param1DayViewDecorator;
      return this;
    }
    
    public Builder<S> setInputMode(int param1Int) {
      this.inputMode = param1Int;
      return this;
    }
    
    public Builder<S> setNegativeButtonContentDescription(int param1Int) {
      this.negativeButtonContentDescriptionResId = param1Int;
      this.negativeButtonContentDescription = null;
      return this;
    }
    
    public Builder<S> setNegativeButtonContentDescription(CharSequence param1CharSequence) {
      this.negativeButtonContentDescription = param1CharSequence;
      this.negativeButtonContentDescriptionResId = 0;
      return this;
    }
    
    public Builder<S> setNegativeButtonText(int param1Int) {
      this.negativeButtonTextResId = param1Int;
      this.negativeButtonText = null;
      return this;
    }
    
    public Builder<S> setNegativeButtonText(CharSequence param1CharSequence) {
      this.negativeButtonText = param1CharSequence;
      this.negativeButtonTextResId = 0;
      return this;
    }
    
    public Builder<S> setPositiveButtonContentDescription(int param1Int) {
      this.positiveButtonContentDescriptionResId = param1Int;
      this.positiveButtonContentDescription = null;
      return this;
    }
    
    public Builder<S> setPositiveButtonContentDescription(CharSequence param1CharSequence) {
      this.positiveButtonContentDescription = param1CharSequence;
      this.positiveButtonContentDescriptionResId = 0;
      return this;
    }
    
    public Builder<S> setPositiveButtonText(int param1Int) {
      this.positiveButtonTextResId = param1Int;
      this.positiveButtonText = null;
      return this;
    }
    
    public Builder<S> setPositiveButtonText(CharSequence param1CharSequence) {
      this.positiveButtonText = param1CharSequence;
      this.positiveButtonTextResId = 0;
      return this;
    }
    
    public Builder<S> setSelection(S param1S) {
      this.selection = param1S;
      return this;
    }
    
    public Builder<S> setTextInputFormat(SimpleDateFormat param1SimpleDateFormat) {
      this.dateSelector.setTextInputFormat(param1SimpleDateFormat);
      return this;
    }
    
    public Builder<S> setTheme(int param1Int) {
      this.overrideThemeResId = param1Int;
      return this;
    }
    
    public Builder<S> setTitleText(int param1Int) {
      this.titleTextResId = param1Int;
      this.titleText = null;
      return this;
    }
    
    public Builder<S> setTitleText(CharSequence param1CharSequence) {
      this.titleText = param1CharSequence;
      this.titleTextResId = 0;
      return this;
    }
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface InputMode {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\datepicker\MaterialDatePicker.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */