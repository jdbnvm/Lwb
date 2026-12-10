package androidx.compose.p000ui.text.input;

import androidx.compose.p000ui.text.TextRange;
import androidx.compose.p000ui.text.TextRangeKt;
import kotlin.Metadata;

/* compiled from: EditingBuffer.kt */
@Metadata(m216d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\u001a\"\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u0001H\u0000ø\u0001\u0000¢\u0006\u0004\b\u0004\u0010\u0005\u0082\u0002\u0007\n\u0005\b¡\u001e0\u0001¨\u0006\u0006"}, m217d2 = {"updateRangeAfterDelete", "Landroidx/compose/ui/text/TextRange;", "target", "deleted", "updateRangeAfterDelete-pWDy79M", "(JJ)J", "ui-text_release"}, m218k = 2, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class EditingBufferKt {
    /* renamed from: updateRangeAfterDelete-pWDy79M, reason: not valid java name */
    public static final long m7005updateRangeAfterDeletepWDy79M(long j, long j2) {
        int m6839getLengthimpl;
        int m6841getMinimpl = TextRange.m6841getMinimpl(j);
        int m6840getMaximpl = TextRange.m6840getMaximpl(j);
        if (TextRange.m6845intersects5zctL8(j2, j)) {
            if (TextRange.m6833contains5zctL8(j2, j)) {
                m6841getMinimpl = TextRange.m6841getMinimpl(j2);
                m6840getMaximpl = m6841getMinimpl;
            } else {
                if (TextRange.m6833contains5zctL8(j, j2)) {
                    m6839getLengthimpl = TextRange.m6839getLengthimpl(j2);
                } else if (TextRange.m6834containsimpl(j2, m6841getMinimpl)) {
                    m6841getMinimpl = TextRange.m6841getMinimpl(j2);
                    m6839getLengthimpl = TextRange.m6839getLengthimpl(j2);
                } else {
                    m6840getMaximpl = TextRange.m6841getMinimpl(j2);
                }
                m6840getMaximpl -= m6839getLengthimpl;
            }
        } else if (m6840getMaximpl > TextRange.m6841getMinimpl(j2)) {
            m6841getMinimpl -= TextRange.m6839getLengthimpl(j2);
            m6839getLengthimpl = TextRange.m6839getLengthimpl(j2);
            m6840getMaximpl -= m6839getLengthimpl;
        }
        return TextRangeKt.TextRange(m6841getMinimpl, m6840getMaximpl);
    }
}
