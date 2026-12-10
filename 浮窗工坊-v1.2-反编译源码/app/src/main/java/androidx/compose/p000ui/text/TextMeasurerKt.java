package androidx.compose.p000ui.text;

import androidx.compose.p000ui.text.style.TextOverflow;
import kotlin.Metadata;

/* compiled from: TextMeasurer.kt */
@Metadata(m216d1 = {"\u0000\u0014\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\b\u0003\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u0018\u0010\u0002\u001a\u00020\u0003*\u00020\u00048BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0007"}, m217d2 = {"DefaultCacheSize", "", "isEllipsis", "", "Landroidx/compose/ui/text/style/TextOverflow;", "isEllipsis-MW5-ApA", "(I)Z", "ui-text_release"}, m218k = 2, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class TextMeasurerKt {
    private static final int DefaultCacheSize = 8;

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: isEllipsis-MW5-ApA, reason: not valid java name */
    public static final boolean m6821isEllipsisMW5ApA(int i) {
        return TextOverflow.m7303equalsimpl0(i, TextOverflow.INSTANCE.m7313getEllipsisgIe3tQ8()) || TextOverflow.m7303equalsimpl0(i, TextOverflow.INSTANCE.m7315getStartEllipsisgIe3tQ8()) || TextOverflow.m7303equalsimpl0(i, TextOverflow.INSTANCE.m7314getMiddleEllipsisgIe3tQ8());
    }
}
