package androidx.compose.material3;

import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: TimePicker.kt */
@Metadata(m218k = 3, m219mv = {2, 0, 0}, m221xi = 48)
@DebugMetadata(m227c = "androidx.compose.material3.TimePickerKt", m228f = "TimePicker.kt", m229i = {0, 0, 1, 1}, m230l = {920, 923}, m231m = "onTap-uYHVD98", m232n = {"$this$onTap_u2duYHVD98", "autoSwitchToMinute", "$this$onTap_u2duYHVD98", "autoSwitchToMinute"}, m234s = {"L$0", "Z$0", "L$0", "Z$0"})
/* loaded from: classes.dex */
final class TimePickerKt$onTap$1 extends ContinuationImpl {
    Object L$0;
    boolean Z$0;
    int label;
    /* synthetic */ Object result;

    TimePickerKt$onTap$1(Continuation<? super TimePickerKt$onTap$1> continuation) {
        super(continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object m2972onTapuYHVD98;
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        m2972onTapuYHVD98 = TimePickerKt.m2972onTapuYHVD98(null, 0.0f, 0.0f, 0.0f, false, 0L, null, this);
        return m2972onTapuYHVD98;
    }
}
