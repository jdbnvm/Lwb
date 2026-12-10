package androidx.savedstate;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import org.antlr.stringtemplate.language.ASTExpr;

/* compiled from: SavedStateReader.kt */
@Metadata(m216d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0001\n\u0000\n\u0002\u0010\u000e\n\u0000\u001a\u0010\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\u0001¨\u0006\u0004"}, m217d2 = {"keyOrValueNotFoundError", "", ASTExpr.DEFAULT_MAP_KEY_NAME, "", "savedstate_release"}, m218k = 5, m219mv = {2, 0, 0}, m221xi = 48, m222xs = "androidx/savedstate/SavedStateReaderKt")
/* loaded from: classes2.dex */
final /* synthetic */ class SavedStateReaderKt__SavedStateReaderKt {
    public static final Void keyOrValueNotFoundError(String key) {
        Intrinsics.checkNotNullParameter(key, "key");
        throw new IllegalArgumentException("No valid saved state was found for the key '" + key + "'. It may be missing, null, or not of the expected type. This can occur if the value was saved with a different type or if the saved state was modified unexpectedly.");
    }
}
