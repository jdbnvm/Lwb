package androidx.compose.foundation.text.selection;

import com.android.apksig.internal.apk.AndroidBinXmlParser;
import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: SelectionGestures.kt */
@Metadata(m218k = 3, m219mv = {1, 9, 0}, m221xi = 48)
@DebugMetadata(m227c = "androidx.compose.foundation.text.selection.SelectionGesturesKt", m228f = "SelectionGestures.kt", m229i = {0, 0, 1, 1, 1}, m230l = {357, AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP}, m231m = "mouseSelectionBtf2", m232n = {"$this$mouseSelectionBtf2", "observer", "$this$mouseSelectionBtf2", "observer", "dragConsumed"}, m234s = {"L$0", "L$1", "L$0", "L$1", "L$2"})
/* loaded from: classes.dex */
final class SelectionGesturesKt$mouseSelectionBtf2$1 extends ContinuationImpl {
    Object L$0;
    Object L$1;
    Object L$2;
    int label;
    /* synthetic */ Object result;

    SelectionGesturesKt$mouseSelectionBtf2$1(Continuation<? super SelectionGesturesKt$mouseSelectionBtf2$1> continuation) {
        super(continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object mouseSelectionBtf2;
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        mouseSelectionBtf2 = SelectionGesturesKt.mouseSelectionBtf2(null, null, null, null, this);
        return mouseSelectionBtf2;
    }
}
