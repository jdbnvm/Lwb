package androidx.compose.material3.internal;

import androidx.compose.material3.C0520R;
import androidx.compose.p000ui.C0632R;
import com.reandroid.arsc.value.ResTableEntry;
import kotlin.Metadata;
import kotlin.jvm.JvmInline;
import kotlin.jvm.internal.DefaultConstructorMarker;

/* compiled from: Strings.android.kt */
@Metadata(m216d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0006\n\u0002\u0010\u000e\n\u0002\b\u0004\b\u0081@\u0018\u0000 \u00132\u00020\u0001:\u0001\u0013B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u001a\u0010\b\u001a\u00020\t2\b\u0010\n\u001a\u0004\u0018\u00010\u0001HÖ\u0003¢\u0006\u0004\b\u000b\u0010\fJ\u0010\u0010\r\u001a\u00020\u0003HÖ\u0001¢\u0006\u0004\b\u000e\u0010\u0005J\u0010\u0010\u000f\u001a\u00020\u0010HÖ\u0001¢\u0006\u0004\b\u0011\u0010\u0012R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007\u0088\u0001\u0002¨\u0006\u0014"}, m217d2 = {"Landroidx/compose/material3/internal/Strings;", "", ResTableEntry.NAME_value, "", "constructor-impl", "(I)I", "getValue", "()I", "equals", "", "other", "equals-impl", "(ILjava/lang/Object;)Z", "hashCode", "hashCode-impl", "toString", "", "toString-impl", "(I)Ljava/lang/String;", "Companion", "material3"}, m218k = 1, m219mv = {2, 0, 0}, m221xi = 48)
@JvmInline
/* loaded from: classes.dex */
public final class Strings {

    /* renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private final int value;

    /* renamed from: box-impl, reason: not valid java name */
    public static final /* synthetic */ Strings m3218boximpl(int i) {
        return new Strings(i);
    }

    /* renamed from: constructor-impl, reason: not valid java name */
    public static int m3219constructorimpl(int i) {
        return i;
    }

    /* renamed from: equals-impl, reason: not valid java name */
    public static boolean m3220equalsimpl(int i, Object obj) {
        return (obj instanceof Strings) && i == ((Strings) obj).m3224unboximpl();
    }

    /* renamed from: equals-impl0, reason: not valid java name */
    public static final boolean m3221equalsimpl0(int i, int i2) {
        return i == i2;
    }

    /* renamed from: hashCode-impl, reason: not valid java name */
    public static int m3222hashCodeimpl(int i) {
        return Integer.hashCode(i);
    }

    /* renamed from: toString-impl, reason: not valid java name */
    public static String m3223toStringimpl(int i) {
        return "Strings(value=" + i + ')';
    }

    public boolean equals(Object obj) {
        return m3220equalsimpl(this.value, obj);
    }

    public int hashCode() {
        return m3222hashCodeimpl(this.value);
    }

    public String toString() {
        return m3223toStringimpl(this.value);
    }

    /* renamed from: unbox-impl, reason: not valid java name */
    public final /* synthetic */ int m3224unboximpl() {
        return this.value;
    }

    /* compiled from: Strings.android.kt */
    @Metadata(m216d1 = {"\u0000\u0015\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0003\b\u0093\u0001\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003R\u0012\u0010\u0004\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b\u0006\u0010\u0007R\u0012\u0010\b\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b\t\u0010\u0007R\u0012\u0010\n\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b\u000b\u0010\u0007R\u0012\u0010\f\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b\r\u0010\u0007R\u0012\u0010\u000e\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b\u000f\u0010\u0007R\u0012\u0010\u0010\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b\u0011\u0010\u0007R\u0012\u0010\u0012\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b\u0013\u0010\u0007R\u0012\u0010\u0014\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b\u0015\u0010\u0007R\u0012\u0010\u0016\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b\u0017\u0010\u0007R\u0012\u0010\u0018\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b\u0019\u0010\u0007R\u0012\u0010\u001a\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b\u001b\u0010\u0007R\u0012\u0010\u001c\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b\u001d\u0010\u0007R\u0012\u0010\u001e\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b\u001f\u0010\u0007R\u0012\u0010 \u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b!\u0010\u0007R\u0012\u0010\"\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b#\u0010\u0007R\u0012\u0010$\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b%\u0010\u0007R\u0012\u0010&\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b'\u0010\u0007R\u0012\u0010(\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b)\u0010\u0007R\u0012\u0010*\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b+\u0010\u0007R\u0012\u0010,\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b-\u0010\u0007R\u0012\u0010.\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b/\u0010\u0007R\u0012\u00100\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b1\u0010\u0007R\u0012\u00102\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b3\u0010\u0007R\u0012\u00104\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b5\u0010\u0007R\u0012\u00106\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b7\u0010\u0007R\u0012\u00108\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b9\u0010\u0007R\u0012\u0010:\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b;\u0010\u0007R\u0012\u0010<\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b=\u0010\u0007R\u0012\u0010>\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b?\u0010\u0007R\u0012\u0010@\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bA\u0010\u0007R\u0012\u0010B\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bC\u0010\u0007R\u0012\u0010D\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bE\u0010\u0007R\u0012\u0010F\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bG\u0010\u0007R\u0012\u0010H\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bI\u0010\u0007R\u0012\u0010J\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bK\u0010\u0007R\u0012\u0010L\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bM\u0010\u0007R\u0012\u0010N\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bO\u0010\u0007R\u0012\u0010P\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bQ\u0010\u0007R\u0012\u0010R\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bS\u0010\u0007R\u0012\u0010T\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bU\u0010\u0007R\u0012\u0010V\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bW\u0010\u0007R\u0012\u0010X\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bY\u0010\u0007R\u0012\u0010Z\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b[\u0010\u0007R\u0012\u0010\\\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b]\u0010\u0007R\u0012\u0010^\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b_\u0010\u0007R\u0012\u0010`\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\ba\u0010\u0007R\u0012\u0010b\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bc\u0010\u0007R\u0012\u0010d\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\be\u0010\u0007R\u0012\u0010f\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bg\u0010\u0007R\u0012\u0010h\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bi\u0010\u0007R\u0012\u0010j\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bk\u0010\u0007R\u0012\u0010l\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bm\u0010\u0007R\u0012\u0010n\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bo\u0010\u0007R\u0012\u0010p\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bq\u0010\u0007R\u0012\u0010r\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bs\u0010\u0007R\u0012\u0010t\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bu\u0010\u0007R\u0012\u0010v\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\bw\u0010\u0007R\u0012\u0010x\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\by\u0010\u0007R\u0012\u0010z\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b{\u0010\u0007R\u0012\u0010|\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b}\u0010\u0007R\u0012\u0010~\u001a\u00020\u00058Æ\u0002¢\u0006\u0006\u001a\u0004\b\u007f\u0010\u0007R\u0014\u0010\u0080\u0001\u001a\u00020\u00058Æ\u0002¢\u0006\u0007\u001a\u0005\b\u0081\u0001\u0010\u0007R\u0014\u0010\u0082\u0001\u001a\u00020\u00058Æ\u0002¢\u0006\u0007\u001a\u0005\b\u0083\u0001\u0010\u0007R\u0014\u0010\u0084\u0001\u001a\u00020\u00058Æ\u0002¢\u0006\u0007\u001a\u0005\b\u0085\u0001\u0010\u0007R\u0014\u0010\u0086\u0001\u001a\u00020\u00058Æ\u0002¢\u0006\u0007\u001a\u0005\b\u0087\u0001\u0010\u0007R\u0014\u0010\u0088\u0001\u001a\u00020\u00058Æ\u0002¢\u0006\u0007\u001a\u0005\b\u0089\u0001\u0010\u0007R\u0014\u0010\u008a\u0001\u001a\u00020\u00058Æ\u0002¢\u0006\u0007\u001a\u0005\b\u008b\u0001\u0010\u0007R\u0014\u0010\u008c\u0001\u001a\u00020\u00058Æ\u0002¢\u0006\u0007\u001a\u0005\b\u008d\u0001\u0010\u0007R\u0014\u0010\u008e\u0001\u001a\u00020\u00058Æ\u0002¢\u0006\u0007\u001a\u0005\b\u008f\u0001\u0010\u0007R\u0014\u0010\u0090\u0001\u001a\u00020\u00058Æ\u0002¢\u0006\u0007\u001a\u0005\b\u0091\u0001\u0010\u0007R\u0014\u0010\u0092\u0001\u001a\u00020\u00058Æ\u0002¢\u0006\u0007\u001a\u0005\b\u0093\u0001\u0010\u0007R\u0014\u0010\u0094\u0001\u001a\u00020\u00058Æ\u0002¢\u0006\u0007\u001a\u0005\b\u0095\u0001\u0010\u0007R\u0014\u0010\u0096\u0001\u001a\u00020\u00058Æ\u0002¢\u0006\u0007\u001a\u0005\b\u0097\u0001\u0010\u0007¨\u0006\u0098\u0001"}, m217d2 = {"Landroidx/compose/material3/internal/Strings$Companion;", "", "<init>", "()V", "DefaultErrorMessage", "Landroidx/compose/material3/internal/Strings;", "getDefaultErrorMessage-8iCLdWM", "()I", "ExposedDropdownMenu", "getExposedDropdownMenu-8iCLdWM", "SliderRangeStart", "getSliderRangeStart-8iCLdWM", "SliderRangeEnd", "getSliderRangeEnd-8iCLdWM", "Dialog", "getDialog-8iCLdWM", "MenuExpanded", "getMenuExpanded-8iCLdWM", "MenuCollapsed", "getMenuCollapsed-8iCLdWM", "ToggleDropdownMenu", "getToggleDropdownMenu-8iCLdWM", "SnackbarDismiss", "getSnackbarDismiss-8iCLdWM", "SnackbarPaneTitle", "getSnackbarPaneTitle-8iCLdWM", "SearchBarSearch", "getSearchBarSearch-8iCLdWM", "SuggestionsAvailable", "getSuggestionsAvailable-8iCLdWM", "DatePickerTitle", "getDatePickerTitle-8iCLdWM", "DatePickerHeadline", "getDatePickerHeadline-8iCLdWM", "DatePickerYearPickerPaneTitle", "getDatePickerYearPickerPaneTitle-8iCLdWM", "DatePickerSwitchToYearSelection", "getDatePickerSwitchToYearSelection-8iCLdWM", "DatePickerSwitchToDaySelection", "getDatePickerSwitchToDaySelection-8iCLdWM", "DatePickerSwitchToNextMonth", "getDatePickerSwitchToNextMonth-8iCLdWM", "DatePickerSwitchToPreviousMonth", "getDatePickerSwitchToPreviousMonth-8iCLdWM", "DatePickerNavigateToYearDescription", "getDatePickerNavigateToYearDescription-8iCLdWM", "DatePickerHeadlineDescription", "getDatePickerHeadlineDescription-8iCLdWM", "DatePickerNoSelectionDescription", "getDatePickerNoSelectionDescription-8iCLdWM", "DatePickerTodayDescription", "getDatePickerTodayDescription-8iCLdWM", "DatePickerScrollToShowLaterYears", "getDatePickerScrollToShowLaterYears-8iCLdWM", "DatePickerScrollToShowEarlierYears", "getDatePickerScrollToShowEarlierYears-8iCLdWM", "DateInputTitle", "getDateInputTitle-8iCLdWM", "DateInputHeadline", "getDateInputHeadline-8iCLdWM", "DateInputLabel", "getDateInputLabel-8iCLdWM", "DateInputHeadlineDescription", "getDateInputHeadlineDescription-8iCLdWM", "DateInputNoInputDescription", "getDateInputNoInputDescription-8iCLdWM", "DateInputInvalidNotAllowed", "getDateInputInvalidNotAllowed-8iCLdWM", "DateInputInvalidForPattern", "getDateInputInvalidForPattern-8iCLdWM", "DateInputInvalidYearRange", "getDateInputInvalidYearRange-8iCLdWM", "DatePickerSwitchToCalendarMode", "getDatePickerSwitchToCalendarMode-8iCLdWM", "DatePickerSwitchToInputMode", "getDatePickerSwitchToInputMode-8iCLdWM", "DateRangePickerTitle", "getDateRangePickerTitle-8iCLdWM", "DateRangePickerStartHeadline", "getDateRangePickerStartHeadline-8iCLdWM", "DateRangePickerEndHeadline", "getDateRangePickerEndHeadline-8iCLdWM", "DateRangePickerScrollToShowNextMonth", "getDateRangePickerScrollToShowNextMonth-8iCLdWM", "DateRangePickerScrollToShowPreviousMonth", "getDateRangePickerScrollToShowPreviousMonth-8iCLdWM", "DateRangePickerDayInRange", "getDateRangePickerDayInRange-8iCLdWM", "DateRangeInputTitle", "getDateRangeInputTitle-8iCLdWM", "DateRangeInputInvalidRangeInput", "getDateRangeInputInvalidRangeInput-8iCLdWM", "FloatingToolbarCollapse", "getFloatingToolbarCollapse-8iCLdWM", "FloatingToolbarExpand", "getFloatingToolbarExpand-8iCLdWM", "BottomSheetPaneTitle", "getBottomSheetPaneTitle-8iCLdWM", "BottomSheetDragHandleDescription", "getBottomSheetDragHandleDescription-8iCLdWM", "BottomSheetPartialExpandDescription", "getBottomSheetPartialExpandDescription-8iCLdWM", "BottomSheetDismissDescription", "getBottomSheetDismissDescription-8iCLdWM", "BottomSheetExpandDescription", "getBottomSheetExpandDescription-8iCLdWM", "TooltipLongPressLabel", "getTooltipLongPressLabel-8iCLdWM", "TimePickerAM", "getTimePickerAM-8iCLdWM", "TimePickerPM", "getTimePickerPM-8iCLdWM", "TimePickerPeriodToggle", "getTimePickerPeriodToggle-8iCLdWM", "TimePickerMinuteSelection", "getTimePickerMinuteSelection-8iCLdWM", "TimePickerHourSelection", "getTimePickerHourSelection-8iCLdWM", "TimePickerHourSuffix", "getTimePickerHourSuffix-8iCLdWM", "TimePickerMinuteSuffix", "getTimePickerMinuteSuffix-8iCLdWM", "TimePicker24HourSuffix", "getTimePicker24HourSuffix-8iCLdWM", "TimePickerHour", "getTimePickerHour-8iCLdWM", "TimePickerMinute", "getTimePickerMinute-8iCLdWM", "TimePickerHourTextField", "getTimePickerHourTextField-8iCLdWM", "TimePickerMinuteTextField", "getTimePickerMinuteTextField-8iCLdWM", "TimePickerDialogTitle", "getTimePickerDialogTitle-8iCLdWM", "TimeInputDialogTitle", "getTimeInputDialogTitle-8iCLdWM", "TimePickerToggleKeyboard", "getTimePickerToggleKeyboard-8iCLdWM", "TimePickerToggleTouch", "getTimePickerToggleTouch-8iCLdWM", "TooltipPaneDescription", "getTooltipPaneDescription-8iCLdWM", "NavigationMenu", "getNavigationMenu-8iCLdWM", "CloseDrawer", "getCloseDrawer-8iCLdWM", "CloseRail", "getCloseRail-8iCLdWM", "CloseSheet", "getCloseSheet-8iCLdWM", "WideNavigationRailPaneTitle", "getWideNavigationRailPaneTitle-8iCLdWM", "material3"}, m218k = 1, m219mv = {2, 0, 0}, m221xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        /* renamed from: getDefaultErrorMessage-8iCLdWM, reason: not valid java name */
        public final int m3264getDefaultErrorMessage8iCLdWM() {
            return Strings.m3219constructorimpl(C0632R.string.default_error_message);
        }

        /* renamed from: getExposedDropdownMenu-8iCLdWM, reason: not valid java name */
        public final int m3266getExposedDropdownMenu8iCLdWM() {
            return Strings.m3219constructorimpl(C0632R.string.dropdown_menu);
        }

        /* renamed from: getSliderRangeStart-8iCLdWM, reason: not valid java name */
        public final int m3274getSliderRangeStart8iCLdWM() {
            return Strings.m3219constructorimpl(C0632R.string.range_start);
        }

        /* renamed from: getSliderRangeEnd-8iCLdWM, reason: not valid java name */
        public final int m3273getSliderRangeEnd8iCLdWM() {
            return Strings.m3219constructorimpl(C0632R.string.range_end);
        }

        /* renamed from: getDialog-8iCLdWM, reason: not valid java name */
        public final int m3265getDialog8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_dialog);
        }

        /* renamed from: getMenuExpanded-8iCLdWM, reason: not valid java name */
        public final int m3270getMenuExpanded8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_dropdown_menu_expanded);
        }

        /* renamed from: getMenuCollapsed-8iCLdWM, reason: not valid java name */
        public final int m3269getMenuCollapsed8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_dropdown_menu_collapsed);
        }

        /* renamed from: getToggleDropdownMenu-8iCLdWM, reason: not valid java name */
        public final int m3294getToggleDropdownMenu8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_dropdown_menu_toggle);
        }

        /* renamed from: getSnackbarDismiss-8iCLdWM, reason: not valid java name */
        public final int m3275getSnackbarDismiss8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_snackbar_dismiss);
        }

        /* renamed from: getSnackbarPaneTitle-8iCLdWM, reason: not valid java name */
        public final int m3276getSnackbarPaneTitle8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_snackbar_pane_title);
        }

        /* renamed from: getSearchBarSearch-8iCLdWM, reason: not valid java name */
        public final int m3272getSearchBarSearch8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_search_bar_search);
        }

        /* renamed from: getSuggestionsAvailable-8iCLdWM, reason: not valid java name */
        public final int m3277getSuggestionsAvailable8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_suggestions_available);
        }

        /* renamed from: getDatePickerTitle-8iCLdWM, reason: not valid java name */
        public final int m3253getDatePickerTitle8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_picker_title);
        }

        /* renamed from: getDatePickerHeadline-8iCLdWM, reason: not valid java name */
        public final int m3241getDatePickerHeadline8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_picker_headline);
        }

        /* renamed from: getDatePickerYearPickerPaneTitle-8iCLdWM, reason: not valid java name */
        public final int m3255getDatePickerYearPickerPaneTitle8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_picker_year_picker_pane_title);
        }

        /* renamed from: getDatePickerSwitchToYearSelection-8iCLdWM, reason: not valid java name */
        public final int m3252getDatePickerSwitchToYearSelection8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_picker_switch_to_year_selection);
        }

        /* renamed from: getDatePickerSwitchToDaySelection-8iCLdWM, reason: not valid java name */
        public final int m3248getDatePickerSwitchToDaySelection8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_picker_switch_to_day_selection);
        }

        /* renamed from: getDatePickerSwitchToNextMonth-8iCLdWM, reason: not valid java name */
        public final int m3250getDatePickerSwitchToNextMonth8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_picker_switch_to_next_month);
        }

        /* renamed from: getDatePickerSwitchToPreviousMonth-8iCLdWM, reason: not valid java name */
        public final int m3251getDatePickerSwitchToPreviousMonth8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_picker_switch_to_previous_month);
        }

        /* renamed from: getDatePickerNavigateToYearDescription-8iCLdWM, reason: not valid java name */
        public final int m3243getDatePickerNavigateToYearDescription8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_picker_navigate_to_year_description);
        }

        /* renamed from: getDatePickerHeadlineDescription-8iCLdWM, reason: not valid java name */
        public final int m3242getDatePickerHeadlineDescription8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_picker_headline_description);
        }

        /* renamed from: getDatePickerNoSelectionDescription-8iCLdWM, reason: not valid java name */
        public final int m3244getDatePickerNoSelectionDescription8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_picker_no_selection_description);
        }

        /* renamed from: getDatePickerTodayDescription-8iCLdWM, reason: not valid java name */
        public final int m3254getDatePickerTodayDescription8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_picker_today_description);
        }

        /* renamed from: getDatePickerScrollToShowLaterYears-8iCLdWM, reason: not valid java name */
        public final int m3246getDatePickerScrollToShowLaterYears8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_picker_scroll_to_later_years);
        }

        /* renamed from: getDatePickerScrollToShowEarlierYears-8iCLdWM, reason: not valid java name */
        public final int m3245getDatePickerScrollToShowEarlierYears8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_picker_scroll_to_earlier_years);
        }

        /* renamed from: getDateInputTitle-8iCLdWM, reason: not valid java name */
        public final int m3240getDateInputTitle8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_input_title);
        }

        /* renamed from: getDateInputHeadline-8iCLdWM, reason: not valid java name */
        public final int m3233getDateInputHeadline8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_input_headline);
        }

        /* renamed from: getDateInputLabel-8iCLdWM, reason: not valid java name */
        public final int m3238getDateInputLabel8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_input_label);
        }

        /* renamed from: getDateInputHeadlineDescription-8iCLdWM, reason: not valid java name */
        public final int m3234getDateInputHeadlineDescription8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_input_headline_description);
        }

        /* renamed from: getDateInputNoInputDescription-8iCLdWM, reason: not valid java name */
        public final int m3239getDateInputNoInputDescription8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_input_no_input_description);
        }

        /* renamed from: getDateInputInvalidNotAllowed-8iCLdWM, reason: not valid java name */
        public final int m3236getDateInputInvalidNotAllowed8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_input_invalid_not_allowed);
        }

        /* renamed from: getDateInputInvalidForPattern-8iCLdWM, reason: not valid java name */
        public final int m3235getDateInputInvalidForPattern8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_input_invalid_for_pattern);
        }

        /* renamed from: getDateInputInvalidYearRange-8iCLdWM, reason: not valid java name */
        public final int m3237getDateInputInvalidYearRange8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_input_invalid_year_range);
        }

        /* renamed from: getDatePickerSwitchToCalendarMode-8iCLdWM, reason: not valid java name */
        public final int m3247getDatePickerSwitchToCalendarMode8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_picker_switch_to_calendar_mode);
        }

        /* renamed from: getDatePickerSwitchToInputMode-8iCLdWM, reason: not valid java name */
        public final int m3249getDatePickerSwitchToInputMode8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_picker_switch_to_input_mode);
        }

        /* renamed from: getDateRangePickerTitle-8iCLdWM, reason: not valid java name */
        public final int m3263getDateRangePickerTitle8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_range_picker_title);
        }

        /* renamed from: getDateRangePickerStartHeadline-8iCLdWM, reason: not valid java name */
        public final int m3262getDateRangePickerStartHeadline8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_range_picker_start_headline);
        }

        /* renamed from: getDateRangePickerEndHeadline-8iCLdWM, reason: not valid java name */
        public final int m3259getDateRangePickerEndHeadline8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_range_picker_end_headline);
        }

        /* renamed from: getDateRangePickerScrollToShowNextMonth-8iCLdWM, reason: not valid java name */
        public final int m3260getDateRangePickerScrollToShowNextMonth8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_range_picker_scroll_to_next_month);
        }

        /* renamed from: getDateRangePickerScrollToShowPreviousMonth-8iCLdWM, reason: not valid java name */
        public final int m3261getDateRangePickerScrollToShowPreviousMonth8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_range_picker_scroll_to_previous_month);
        }

        /* renamed from: getDateRangePickerDayInRange-8iCLdWM, reason: not valid java name */
        public final int m3258getDateRangePickerDayInRange8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_range_picker_day_in_range);
        }

        /* renamed from: getDateRangeInputTitle-8iCLdWM, reason: not valid java name */
        public final int m3257getDateRangeInputTitle8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_range_input_title);
        }

        /* renamed from: getDateRangeInputInvalidRangeInput-8iCLdWM, reason: not valid java name */
        public final int m3256getDateRangeInputInvalidRangeInput8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_date_range_input_invalid_range_input);
        }

        /* renamed from: getFloatingToolbarCollapse-8iCLdWM, reason: not valid java name */
        public final int m3267getFloatingToolbarCollapse8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_floating_toolbar_collapse);
        }

        /* renamed from: getFloatingToolbarExpand-8iCLdWM, reason: not valid java name */
        public final int m3268getFloatingToolbarExpand8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_floating_toolbar_expand);
        }

        /* renamed from: getBottomSheetPaneTitle-8iCLdWM, reason: not valid java name */
        public final int m3228getBottomSheetPaneTitle8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_bottom_sheet_pane_title);
        }

        /* renamed from: getBottomSheetDragHandleDescription-8iCLdWM, reason: not valid java name */
        public final int m3226getBottomSheetDragHandleDescription8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_bottom_sheet_drag_handle_description);
        }

        /* renamed from: getBottomSheetPartialExpandDescription-8iCLdWM, reason: not valid java name */
        public final int m3229getBottomSheetPartialExpandDescription8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_bottom_sheet_collapse_description);
        }

        /* renamed from: getBottomSheetDismissDescription-8iCLdWM, reason: not valid java name */
        public final int m3225getBottomSheetDismissDescription8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_bottom_sheet_dismiss_description);
        }

        /* renamed from: getBottomSheetExpandDescription-8iCLdWM, reason: not valid java name */
        public final int m3227getBottomSheetExpandDescription8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_bottom_sheet_expand_description);
        }

        /* renamed from: getTooltipLongPressLabel-8iCLdWM, reason: not valid java name */
        public final int m3295getTooltipLongPressLabel8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_tooltip_long_press_label);
        }

        /* renamed from: getTimePickerAM-8iCLdWM, reason: not valid java name */
        public final int m3280getTimePickerAM8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_time_picker_am);
        }

        /* renamed from: getTimePickerPM-8iCLdWM, reason: not valid java name */
        public final int m3290getTimePickerPM8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_time_picker_pm);
        }

        /* renamed from: getTimePickerPeriodToggle-8iCLdWM, reason: not valid java name */
        public final int m3291getTimePickerPeriodToggle8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_time_picker_period_toggle_description);
        }

        /* renamed from: getTimePickerMinuteSelection-8iCLdWM, reason: not valid java name */
        public final int m3287getTimePickerMinuteSelection8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_time_picker_minute_selection);
        }

        /* renamed from: getTimePickerHourSelection-8iCLdWM, reason: not valid java name */
        public final int m3283getTimePickerHourSelection8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_time_picker_hour_selection);
        }

        /* renamed from: getTimePickerHourSuffix-8iCLdWM, reason: not valid java name */
        public final int m3284getTimePickerHourSuffix8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_time_picker_hour_suffix);
        }

        /* renamed from: getTimePickerMinuteSuffix-8iCLdWM, reason: not valid java name */
        public final int m3288getTimePickerMinuteSuffix8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_time_picker_minute_suffix);
        }

        /* renamed from: getTimePicker24HourSuffix-8iCLdWM, reason: not valid java name */
        public final int m3279getTimePicker24HourSuffix8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_time_picker_hour_24h_suffix);
        }

        /* renamed from: getTimePickerHour-8iCLdWM, reason: not valid java name */
        public final int m3282getTimePickerHour8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_time_picker_hour);
        }

        /* renamed from: getTimePickerMinute-8iCLdWM, reason: not valid java name */
        public final int m3286getTimePickerMinute8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_time_picker_minute);
        }

        /* renamed from: getTimePickerHourTextField-8iCLdWM, reason: not valid java name */
        public final int m3285getTimePickerHourTextField8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_time_picker_hour_text_field);
        }

        /* renamed from: getTimePickerMinuteTextField-8iCLdWM, reason: not valid java name */
        public final int m3289getTimePickerMinuteTextField8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_time_picker_minute_text_field);
        }

        /* renamed from: getTimePickerDialogTitle-8iCLdWM, reason: not valid java name */
        public final int m3281getTimePickerDialogTitle8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_time_picker_dialog_title);
        }

        /* renamed from: getTimeInputDialogTitle-8iCLdWM, reason: not valid java name */
        public final int m3278getTimeInputDialogTitle8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_time_input_dialog_title);
        }

        /* renamed from: getTimePickerToggleKeyboard-8iCLdWM, reason: not valid java name */
        public final int m3292getTimePickerToggleKeyboard8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_time_picker_toggle_keyboard);
        }

        /* renamed from: getTimePickerToggleTouch-8iCLdWM, reason: not valid java name */
        public final int m3293getTimePickerToggleTouch8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_time_picker_toggle_touch);
        }

        /* renamed from: getTooltipPaneDescription-8iCLdWM, reason: not valid java name */
        public final int m3296getTooltipPaneDescription8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_tooltip_pane_description);
        }

        /* renamed from: getNavigationMenu-8iCLdWM, reason: not valid java name */
        public final int m3271getNavigationMenu8iCLdWM() {
            return Strings.m3219constructorimpl(C0632R.string.navigation_menu);
        }

        /* renamed from: getCloseDrawer-8iCLdWM, reason: not valid java name */
        public final int m3230getCloseDrawer8iCLdWM() {
            return Strings.m3219constructorimpl(C0632R.string.close_drawer);
        }

        /* renamed from: getCloseRail-8iCLdWM, reason: not valid java name */
        public final int m3231getCloseRail8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_wide_navigation_rail_close_rail);
        }

        /* renamed from: getCloseSheet-8iCLdWM, reason: not valid java name */
        public final int m3232getCloseSheet8iCLdWM() {
            return Strings.m3219constructorimpl(C0632R.string.close_sheet);
        }

        /* renamed from: getWideNavigationRailPaneTitle-8iCLdWM, reason: not valid java name */
        public final int m3297getWideNavigationRailPaneTitle8iCLdWM() {
            return Strings.m3219constructorimpl(C0520R.string.m3c_wide_navigation_rail_pane_title);
        }
    }

    private /* synthetic */ Strings(int i) {
        this.value = i;
    }

    public final int getValue() {
        return this.value;
    }
}
