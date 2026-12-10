package androidx.compose.foundation.gestures;

import com.android.apksig.internal.apk.AndroidBinXmlParser;
import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: TapGestureDetector.kt */
@Metadata(m218k = 3, m219mv = {1, 9, 0}, m221xi = 48)
@DebugMetadata(m227c = "androidx.compose.foundation.gestures.TapGestureDetectorKt", m228f = "TapGestureDetector.kt", m229i = {0}, m230l = {AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP}, m231m = "waitForLongPress", m232n = {"result"}, m234s = {"L$0"})
/* loaded from: classes.dex */
final class TapGestureDetectorKt$waitForLongPress$1 extends ContinuationImpl {
    Object L$0;
    int label;
    /* synthetic */ Object result;

    TapGestureDetectorKt$waitForLongPress$1(Continuation<? super TapGestureDetectorKt$waitForLongPress$1> continuation) {
        super(continuation);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        return TapGestureDetectorKt.waitForLongPress(null, null, this);
    }
}
