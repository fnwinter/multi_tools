package com.google.android.material.datepicker;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.os.Bundle;
import android.view.ContextThemeWrapper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityManager;
import android.widget.GridView;
import android.widget.ListAdapter;
import androidx.core.util.Pair;
import androidx.core.view.AccessibilityDelegateCompat;
import androidx.core.view.ViewCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import androidx.recyclerview.widget.GridLayoutManager;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.PagerSnapHelper;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.R;
import com.google.android.material.button.MaterialButton;
import java.util.Calendar;
import java.util.Iterator;

public final class MaterialCalendar<S> extends PickerFragment<S> {
  private static final String CALENDAR_CONSTRAINTS_KEY = "CALENDAR_CONSTRAINTS_KEY";
  
  private static final String CURRENT_MONTH_KEY = "CURRENT_MONTH_KEY";
  
  private static final String DAY_VIEW_DECORATOR_KEY = "DAY_VIEW_DECORATOR_KEY";
  
  private static final String GRID_SELECTOR_KEY = "GRID_SELECTOR_KEY";
  
  static final Object MONTHS_VIEW_GROUP_TAG = "MONTHS_VIEW_GROUP_TAG";
  
  static final Object NAVIGATION_NEXT_TAG;
  
  static final Object NAVIGATION_PREV_TAG = "NAVIGATION_PREV_TAG";
  
  static final Object SELECTOR_TOGGLE_TAG;
  
  private static final int SMOOTH_SCROLL_MAX = 3;
  
  private static final String THEME_RES_ID_KEY = "THEME_RES_ID_KEY";
  
  private AccessibilityManager accessibilityManager;
  
  private CalendarConstraints calendarConstraints;
  
  private CalendarSelector calendarSelector;
  
  private CalendarStyle calendarStyle;
  
  private Month current;
  
  private DateSelector<S> dateSelector;
  
  private View dayFrame;
  
  private DayViewDecorator dayViewDecorator;
  
  private MaterialButton monthDropSelect;
  
  private View monthNext;
  
  private View monthPrev;
  
  private RecyclerView recyclerView;
  
  private int themeResId;
  
  private View yearFrame;
  
  private RecyclerView yearSelector;
  
  static {
    NAVIGATION_NEXT_TAG = "NAVIGATION_NEXT_TAG";
    SELECTOR_TOGGLE_TAG = "SELECTOR_TOGGLE_TAG";
  }
  
  private void addActionsToMonthNavigation(View paramView, final MonthsPagerAdapter monthsPagerAdapter) {
    MaterialButton materialButton = (MaterialButton)paramView.findViewById(R.id.month_navigation_fragment_toggle);
    this.monthDropSelect = materialButton;
    materialButton.setTag(SELECTOR_TOGGLE_TAG);
    ViewCompat.setAccessibilityDelegate((View)this.monthDropSelect, new AccessibilityDelegateCompat() {
          final MaterialCalendar this$0;
          
          public void onInitializeAccessibilityNodeInfo(View param1View, AccessibilityNodeInfoCompat param1AccessibilityNodeInfoCompat) {
            String str;
            super.onInitializeAccessibilityNodeInfo(param1View, param1AccessibilityNodeInfoCompat);
            if (MaterialCalendar.this.dayFrame.getVisibility() == 0) {
              str = MaterialCalendar.this.getString(R.string.mtrl_picker_toggle_to_year_selection);
            } else {
              str = MaterialCalendar.this.getString(R.string.mtrl_picker_toggle_to_day_selection);
            } 
            param1AccessibilityNodeInfoCompat.addAction(new AccessibilityNodeInfoCompat.AccessibilityActionCompat(16, str));
          }
        });
    View view = paramView.findViewById(R.id.month_navigation_previous);
    this.monthPrev = view;
    view.setTag(NAVIGATION_PREV_TAG);
    view = paramView.findViewById(R.id.month_navigation_next);
    this.monthNext = view;
    view.setTag(NAVIGATION_NEXT_TAG);
    this.yearFrame = paramView.findViewById(R.id.mtrl_calendar_year_selector_frame);
    this.dayFrame = paramView.findViewById(R.id.mtrl_calendar_day_selector_frame);
    setSelector(CalendarSelector.DAY);
    this.monthDropSelect.setText(this.current.getLongName());
    this.recyclerView.addOnScrollListener(new RecyclerView.OnScrollListener() {
          final MaterialCalendar this$0;
          
          final MonthsPagerAdapter val$monthsPagerAdapter;
          
          public void onScrolled(RecyclerView param1RecyclerView, int param1Int1, int param1Int2) {
            if (param1Int1 < 0) {
              param1Int1 = MaterialCalendar.this.getLayoutManager().findFirstVisibleItemPosition();
            } else {
              param1Int1 = MaterialCalendar.this.getLayoutManager().findLastVisibleItemPosition();
            } 
            Month month = monthsPagerAdapter.getPageMonth(param1Int1);
            MaterialCalendar.access$602(MaterialCalendar.this, month);
            MaterialCalendar.this.monthDropSelect.setText(monthsPagerAdapter.getPageTitle(param1Int1));
            param1Int1 = monthsPagerAdapter.getPosition(month);
            MaterialCalendar.this.updateNavigationButtonsEnabled(param1Int1);
          }
        });
    this.monthDropSelect.setOnClickListener(new View.OnClickListener() {
          final MaterialCalendar this$0;
          
          public void onClick(View param1View) {
            MaterialCalendar.this.toggleVisibleSelector();
          }
        });
    this.monthNext.setOnClickListener(new View.OnClickListener() {
          final MaterialCalendar this$0;
          
          final MonthsPagerAdapter val$monthsPagerAdapter;
          
          public void onClick(View param1View) {
            int i = MaterialCalendar.this.getLayoutManager().findFirstVisibleItemPosition();
            MaterialCalendar.this.setCurrentMonth(monthsPagerAdapter.getPageMonth(i + 1));
          }
        });
    this.monthPrev.setOnClickListener(new View.OnClickListener() {
          final MaterialCalendar this$0;
          
          final MonthsPagerAdapter val$monthsPagerAdapter;
          
          public void onClick(View param1View) {
            int i = MaterialCalendar.this.getLayoutManager().findLastVisibleItemPosition();
            MaterialCalendar.this.setCurrentMonth(monthsPagerAdapter.getPageMonth(i - 1));
          }
        });
    updateNavigationButtonsEnabled(monthsPagerAdapter.getPosition(this.current));
  }
  
  private RecyclerView.ItemDecoration createItemDecoration() {
    return new RecyclerView.ItemDecoration() {
        private final Calendar endItem = UtcDates.getUtcCalendar();
        
        private final Calendar startItem = UtcDates.getUtcCalendar();
        
        final MaterialCalendar this$0;
        
        public void onDraw(Canvas param1Canvas, RecyclerView param1RecyclerView, RecyclerView.State param1State) {
          if (param1RecyclerView.getAdapter() instanceof YearGridAdapter && param1RecyclerView.getLayoutManager() instanceof GridLayoutManager) {
            YearGridAdapter yearGridAdapter = (YearGridAdapter)param1RecyclerView.getAdapter();
            GridLayoutManager gridLayoutManager = (GridLayoutManager)param1RecyclerView.getLayoutManager();
            for (Pair<Long, Long> pair : MaterialCalendar.this.dateSelector.getSelectedRanges()) {
              if (pair.first == null || pair.second == null)
                continue; 
              this.startItem.setTimeInMillis(((Long)pair.first).longValue());
              this.endItem.setTimeInMillis(((Long)pair.second).longValue());
              int j = yearGridAdapter.getPositionForYear(this.startItem.get(1));
              int i = yearGridAdapter.getPositionForYear(this.endItem.get(1));
              View view1 = gridLayoutManager.findViewByPosition(j);
              View view2 = gridLayoutManager.findViewByPosition(i);
              int k = j / gridLayoutManager.getSpanCount();
              int m = i / gridLayoutManager.getSpanCount();
              for (i = k; i <= m; i++) {
                View view = gridLayoutManager.findViewByPosition(gridLayoutManager.getSpanCount() * i);
                if (view != null) {
                  int n;
                  int i3 = view.getTop();
                  int i2 = MaterialCalendar.this.calendarStyle.year.getTopInset();
                  int i1 = view.getBottom();
                  int i4 = MaterialCalendar.this.calendarStyle.year.getBottomInset();
                  if (i == k && view1 != null) {
                    j = view1.getLeft() + view1.getWidth() / 2;
                  } else {
                    j = 0;
                  } 
                  if (i == m && view2 != null) {
                    n = view2.getLeft() + view2.getWidth() / 2;
                  } else {
                    n = param1RecyclerView.getWidth();
                  } 
                  param1Canvas.drawRect(j, (i3 + i2), n, (i1 - i4), MaterialCalendar.this.calendarStyle.rangeFill);
                } 
              } 
            } 
          } 
        }
      };
  }
  
  static int getDayHeight(Context paramContext) {
    return paramContext.getResources().getDimensionPixelSize(R.dimen.mtrl_calendar_day_height);
  }
  
  private static int getDialogPickerHeight(Context paramContext) {
    Resources resources = paramContext.getResources();
    return resources.getDimensionPixelSize(R.dimen.mtrl_calendar_navigation_height) + resources.getDimensionPixelOffset(R.dimen.mtrl_calendar_navigation_top_padding) + resources.getDimensionPixelOffset(R.dimen.mtrl_calendar_navigation_bottom_padding) + resources.getDimensionPixelSize(R.dimen.mtrl_calendar_days_of_week_height) + MonthAdapter.MAXIMUM_WEEKS * resources.getDimensionPixelSize(R.dimen.mtrl_calendar_day_height) + (MonthAdapter.MAXIMUM_WEEKS - 1) * resources.getDimensionPixelOffset(R.dimen.mtrl_calendar_month_vertical_padding) + resources.getDimensionPixelOffset(R.dimen.mtrl_calendar_bottom_padding);
  }
  
  public static <T> MaterialCalendar<T> newInstance(DateSelector<T> paramDateSelector, int paramInt, CalendarConstraints paramCalendarConstraints) {
    return newInstance(paramDateSelector, paramInt, paramCalendarConstraints, (DayViewDecorator)null);
  }
  
  public static <T> MaterialCalendar<T> newInstance(DateSelector<T> paramDateSelector, int paramInt, CalendarConstraints paramCalendarConstraints, DayViewDecorator paramDayViewDecorator) {
    MaterialCalendar<T> materialCalendar = new MaterialCalendar();
    Bundle bundle = new Bundle();
    bundle.putInt("THEME_RES_ID_KEY", paramInt);
    bundle.putParcelable("GRID_SELECTOR_KEY", paramDateSelector);
    bundle.putParcelable("CALENDAR_CONSTRAINTS_KEY", paramCalendarConstraints);
    bundle.putParcelable("DAY_VIEW_DECORATOR_KEY", paramDayViewDecorator);
    bundle.putParcelable("CURRENT_MONTH_KEY", paramCalendarConstraints.getOpenAt());
    materialCalendar.setArguments(bundle);
    return materialCalendar;
  }
  
  private void postSmoothRecyclerViewScroll(final int position) {
    this.recyclerView.post(new Runnable() {
          final MaterialCalendar this$0;
          
          final int val$position;
          
          public void run() {
            MaterialCalendar.this.recyclerView.smoothScrollToPosition(position);
          }
        });
  }
  
  private void setUpForAccessibility() {
    ViewCompat.setAccessibilityDelegate((View)this.recyclerView, new AccessibilityDelegateCompat() {
          final MaterialCalendar this$0;
          
          public void onInitializeAccessibilityNodeInfo(View param1View, AccessibilityNodeInfoCompat param1AccessibilityNodeInfoCompat) {
            super.onInitializeAccessibilityNodeInfo(param1View, param1AccessibilityNodeInfoCompat);
            param1AccessibilityNodeInfoCompat.setScrollable(false);
          }
        });
  }
  
  private void updateNavigationButtonsEnabled(int paramInt) {
    View view = this.monthNext;
    int i = this.recyclerView.getAdapter().getItemCount();
    boolean bool2 = false;
    if (paramInt + 1 < i) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    view.setEnabled(bool1);
    view = this.monthPrev;
    boolean bool1 = bool2;
    if (paramInt - 1 >= 0)
      bool1 = true; 
    view.setEnabled(bool1);
  }
  
  public boolean addOnSelectionChangedListener(OnSelectionChangedListener<S> paramOnSelectionChangedListener) {
    return super.addOnSelectionChangedListener(paramOnSelectionChangedListener);
  }
  
  CalendarConstraints getCalendarConstraints() {
    return this.calendarConstraints;
  }
  
  CalendarStyle getCalendarStyle() {
    return this.calendarStyle;
  }
  
  Month getCurrentMonth() {
    return this.current;
  }
  
  public DateSelector<S> getDateSelector() {
    return this.dateSelector;
  }
  
  LinearLayoutManager getLayoutManager() {
    return (LinearLayoutManager)this.recyclerView.getLayoutManager();
  }
  
  public void onCreate(Bundle paramBundle) {
    super.onCreate(paramBundle);
    Bundle bundle = paramBundle;
    if (paramBundle == null)
      bundle = getArguments(); 
    this.themeResId = bundle.getInt("THEME_RES_ID_KEY");
    this.dateSelector = (DateSelector<S>)bundle.getParcelable("GRID_SELECTOR_KEY");
    this.calendarConstraints = (CalendarConstraints)bundle.getParcelable("CALENDAR_CONSTRAINTS_KEY");
    this.dayViewDecorator = (DayViewDecorator)bundle.getParcelable("DAY_VIEW_DECORATOR_KEY");
    this.current = (Month)bundle.getParcelable("CURRENT_MONTH_KEY");
  }
  
  public View onCreateView(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, Bundle paramBundle) {
    ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(getContext(), this.themeResId);
    this.calendarStyle = new CalendarStyle((Context)contextThemeWrapper);
    paramLayoutInflater = paramLayoutInflater.cloneInContext((Context)contextThemeWrapper);
    this.accessibilityManager = (AccessibilityManager)requireContext().getSystemService("accessibility");
    Month month = this.calendarConstraints.getStart();
    if (MaterialDatePicker.isFullscreen((Context)contextThemeWrapper)) {
      j = R.layout.mtrl_calendar_vertical;
      i = 1;
    } else {
      j = R.layout.mtrl_calendar_horizontal;
      i = 0;
    } 
    View view = paramLayoutInflater.inflate(j, paramViewGroup, false);
    view.setMinimumHeight(getDialogPickerHeight(requireContext()));
    GridView gridView = (GridView)view.findViewById(R.id.mtrl_calendar_days_of_week);
    ViewCompat.setAccessibilityDelegate((View)gridView, new AccessibilityDelegateCompat() {
          final MaterialCalendar this$0;
          
          public void onInitializeAccessibilityNodeInfo(View param1View, AccessibilityNodeInfoCompat param1AccessibilityNodeInfoCompat) {
            super.onInitializeAccessibilityNodeInfo(param1View, param1AccessibilityNodeInfoCompat);
            param1AccessibilityNodeInfoCompat.setCollectionInfo(null);
          }
        });
    int j = this.calendarConstraints.getFirstDayOfWeek();
    DaysOfWeekAdapter daysOfWeekAdapter = new DaysOfWeekAdapter();
    if (j > 0) {
      this(j);
    } else {
      this();
    } 
    gridView.setAdapter((ListAdapter)daysOfWeekAdapter);
    gridView.setNumColumns(month.daysInWeek);
    gridView.setEnabled(false);
    this.recyclerView = (RecyclerView)view.findViewById(R.id.mtrl_calendar_months);
    SmoothCalendarLayoutManager smoothCalendarLayoutManager = new SmoothCalendarLayoutManager(getContext(), i, false) {
        final MaterialCalendar this$0;
        
        final int val$orientation;
        
        protected void calculateExtraLayoutSpace(RecyclerView.State param1State, int[] param1ArrayOfint) {
          if (orientation == 0) {
            param1ArrayOfint[0] = MaterialCalendar.this.recyclerView.getWidth();
            param1ArrayOfint[1] = MaterialCalendar.this.recyclerView.getWidth();
          } else {
            param1ArrayOfint[0] = MaterialCalendar.this.recyclerView.getHeight();
            param1ArrayOfint[1] = MaterialCalendar.this.recyclerView.getHeight();
          } 
        }
      };
    this.recyclerView.setLayoutManager((RecyclerView.LayoutManager)smoothCalendarLayoutManager);
    this.recyclerView.setTag(MONTHS_VIEW_GROUP_TAG);
    MonthsPagerAdapter monthsPagerAdapter = new MonthsPagerAdapter((Context)contextThemeWrapper, this.dateSelector, this.calendarConstraints, this.dayViewDecorator, new OnDayClickListener() {
          final MaterialCalendar this$0;
          
          public void onDayClick(long param1Long) {
            if (MaterialCalendar.this.calendarConstraints.getDateValidator().isValid(param1Long)) {
              MaterialCalendar.this.dateSelector.select(param1Long);
              Iterator<OnSelectionChangedListener> iterator = MaterialCalendar.this.onSelectionChangedListeners.iterator();
              while (iterator.hasNext())
                ((OnSelectionChangedListener)iterator.next()).onSelectionChanged(MaterialCalendar.this.dateSelector.getSelection()); 
              MaterialCalendar.this.recyclerView.getAdapter().notifyDataSetChanged();
              if (MaterialCalendar.this.yearSelector != null)
                MaterialCalendar.this.yearSelector.getAdapter().notifyDataSetChanged(); 
            } 
          }
        });
    this.recyclerView.setAdapter(monthsPagerAdapter);
    final int orientation = contextThemeWrapper.getResources().getInteger(R.integer.mtrl_calendar_year_selector_span);
    RecyclerView recyclerView = (RecyclerView)view.findViewById(R.id.mtrl_calendar_year_selector_frame);
    this.yearSelector = recyclerView;
    if (recyclerView != null) {
      recyclerView.setHasFixedSize(true);
      this.yearSelector.setLayoutManager((RecyclerView.LayoutManager)new GridLayoutManager((Context)contextThemeWrapper, i, 1, false));
      this.yearSelector.setAdapter(new YearGridAdapter(this));
      this.yearSelector.addItemDecoration(createItemDecoration());
    } 
    if (view.findViewById(R.id.month_navigation_fragment_toggle) != null)
      addActionsToMonthNavigation(view, monthsPagerAdapter); 
    if (!MaterialDatePicker.isFullscreen((Context)contextThemeWrapper))
      (new PagerSnapHelper()).attachToRecyclerView(this.recyclerView); 
    this.recyclerView.scrollToPosition(monthsPagerAdapter.getPosition(this.current));
    setUpForAccessibility();
    return view;
  }
  
  public void onSaveInstanceState(Bundle paramBundle) {
    super.onSaveInstanceState(paramBundle);
    paramBundle.putInt("THEME_RES_ID_KEY", this.themeResId);
    paramBundle.putParcelable("GRID_SELECTOR_KEY", this.dateSelector);
    paramBundle.putParcelable("CALENDAR_CONSTRAINTS_KEY", this.calendarConstraints);
    paramBundle.putParcelable("DAY_VIEW_DECORATOR_KEY", this.dayViewDecorator);
    paramBundle.putParcelable("CURRENT_MONTH_KEY", this.current);
  }
  
  void sendAccessibilityFocusEventToMonthDropdown() {
    MaterialButton materialButton = this.monthDropSelect;
    if (materialButton != null)
      materialButton.sendAccessibilityEvent(8); 
  }
  
  void setCurrentMonth(Month paramMonth) {
    MonthsPagerAdapter monthsPagerAdapter = (MonthsPagerAdapter)this.recyclerView.getAdapter();
    int i = monthsPagerAdapter.getPosition(paramMonth);
    AccessibilityManager accessibilityManager = this.accessibilityManager;
    if (accessibilityManager != null && accessibilityManager.isEnabled()) {
      this.current = paramMonth;
      this.recyclerView.scrollToPosition(i);
    } else {
      int k = i - monthsPagerAdapter.getPosition(this.current);
      int j = Math.abs(k);
      boolean bool = true;
      if (j > 3) {
        j = 1;
      } else {
        j = 0;
      } 
      if (k <= 0)
        bool = false; 
      this.current = paramMonth;
      if (j != 0 && bool) {
        this.recyclerView.scrollToPosition(i - 3);
        postSmoothRecyclerViewScroll(i);
      } else if (j != 0) {
        this.recyclerView.scrollToPosition(i + 3);
        postSmoothRecyclerViewScroll(i);
      } else {
        postSmoothRecyclerViewScroll(i);
      } 
    } 
    updateNavigationButtonsEnabled(i);
  }
  
  void setSelector(CalendarSelector paramCalendarSelector) {
    this.calendarSelector = paramCalendarSelector;
    if (paramCalendarSelector == CalendarSelector.YEAR) {
      this.yearSelector.getLayoutManager().scrollToPosition(((YearGridAdapter)this.yearSelector.getAdapter()).getPositionForYear(this.current.year));
      this.yearFrame.setVisibility(0);
      this.dayFrame.setVisibility(8);
      this.monthPrev.setVisibility(8);
      this.monthNext.setVisibility(8);
    } else if (paramCalendarSelector == CalendarSelector.DAY) {
      this.yearFrame.setVisibility(8);
      this.dayFrame.setVisibility(0);
      this.monthPrev.setVisibility(0);
      this.monthNext.setVisibility(0);
      setCurrentMonth(this.current);
    } 
  }
  
  void toggleVisibleSelector() {
    if (this.calendarSelector == CalendarSelector.YEAR) {
      setSelector(CalendarSelector.DAY);
      this.recyclerView.announceForAccessibility(getString(R.string.mtrl_picker_toggled_to_day_selection));
    } else if (this.calendarSelector == CalendarSelector.DAY) {
      setSelector(CalendarSelector.YEAR);
      this.yearSelector.announceForAccessibility(getString(R.string.mtrl_picker_toggled_to_year_selection));
    } 
  }
  
  enum CalendarSelector {
    DAY, YEAR;
    
    private static final CalendarSelector[] $VALUES = $values();
    
    static {
    
    }
  }
  
  static interface OnDayClickListener {
    void onDayClick(long param1Long);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\datepicker\MaterialCalendar.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */