package androidx.compose.foundation.text.input.internal;

import android.view.inputmethod.EditorInfo;
import androidx.compose.foundation.text.handwriting.StylusHandwriting_androidKt;
import androidx.compose.p000ui.text.TextRange;
import androidx.compose.p000ui.text.input.ImeAction;
import androidx.compose.p000ui.text.input.ImeOptions;
import androidx.compose.p000ui.text.input.KeyboardCapitalization;
import androidx.compose.p000ui.text.input.KeyboardType;
import androidx.compose.p000ui.text.input.PlatformImeOptions;
import androidx.core.view.inputmethod.EditorInfoCompat;
import com.reandroid.apkeditor.Options;
import com.reandroid.arsc.chunk.SpecBlock;
import kotlin.Metadata;

/* compiled from: EditorInfo.android.kt */
@Metadata(m216d1 = {"\u00008\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0010\u000e\n\u0002\b\u0003\u001a\u0018\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0003H\u0002\u001a@\u0010\u0005\u001a\u00020\u0006*\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\r2\u0010\b\u0002\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000fH\u0000ø\u0001\u0000¢\u0006\u0004\b\u0011\u0010\u0012\u0082\u0002\u0007\n\u0005\b¡\u001e0\u0001¨\u0006\u0013"}, m217d2 = {"hasFlag", "", "bits", "", SpecBlock.NAME_flag, "update", "", "Landroid/view/inputmethod/EditorInfo;", Options.TYPE_TEXT, "", "selection", "Landroidx/compose/ui/text/TextRange;", "imeOptions", "Landroidx/compose/ui/text/input/ImeOptions;", "contentMimeTypes", "", "", "update-pLxbY9I", "(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;JLandroidx/compose/ui/text/input/ImeOptions;[Ljava/lang/String;)V", "foundation_release"}, m218k = 2, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class EditorInfo_androidKt {
    private static final boolean hasFlag(int i, int i2) {
        return (i & i2) == i2;
    }

    /* renamed from: update-pLxbY9I$default, reason: not valid java name */
    public static /* synthetic */ void m1602updatepLxbY9I$default(EditorInfo editorInfo, CharSequence charSequence, long j, ImeOptions imeOptions, String[] strArr, int i, Object obj) {
        if ((i & 8) != 0) {
            strArr = null;
        }
        m1601updatepLxbY9I(editorInfo, charSequence, j, imeOptions, strArr);
    }

    /* JADX WARN: Removed duplicated region for block: B:20:0x0148  */
    /* JADX WARN: Removed duplicated region for block: B:23:0x0157  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x01b2  */
    /* renamed from: update-pLxbY9I, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final void m1601updatepLxbY9I(EditorInfo editorInfo, CharSequence charSequence, long j, ImeOptions imeOptions, String[] strArr) {
        String privateImeOptions;
        int imeAction = imeOptions.getImeAction();
        int i = 3;
        int i2 = 6;
        if (ImeAction.m7009equalsimpl0(imeAction, ImeAction.INSTANCE.m7022getDefaulteUduSuo())) {
            if (!imeOptions.getSingleLine()) {
                i2 = 0;
            }
        } else if (ImeAction.m7009equalsimpl0(imeAction, ImeAction.INSTANCE.m7026getNoneeUduSuo())) {
            i2 = 1;
        } else if (ImeAction.m7009equalsimpl0(imeAction, ImeAction.INSTANCE.m7024getGoeUduSuo())) {
            i2 = 2;
        } else if (ImeAction.m7009equalsimpl0(imeAction, ImeAction.INSTANCE.m7025getNexteUduSuo())) {
            i2 = 5;
        } else if (ImeAction.m7009equalsimpl0(imeAction, ImeAction.INSTANCE.m7027getPreviouseUduSuo())) {
            i2 = 7;
        } else if (ImeAction.m7009equalsimpl0(imeAction, ImeAction.INSTANCE.m7028getSearcheUduSuo())) {
            i2 = 3;
        } else if (ImeAction.m7009equalsimpl0(imeAction, ImeAction.INSTANCE.m7029getSendeUduSuo())) {
            i2 = 4;
        } else if (!ImeAction.m7009equalsimpl0(imeAction, ImeAction.INSTANCE.m7023getDoneeUduSuo())) {
            throw new IllegalStateException("invalid ImeAction".toString());
        }
        editorInfo.imeOptions = i2;
        PlatformImeOptions platformImeOptions = imeOptions.getPlatformImeOptions();
        if (platformImeOptions != null && (privateImeOptions = platformImeOptions.getPrivateImeOptions()) != null) {
            editorInfo.privateImeOptions = privateImeOptions;
        }
        LocaleListHelper.INSTANCE.setHintLocales(editorInfo, imeOptions.getHintLocales());
        int keyboardType = imeOptions.getKeyboardType();
        if (!KeyboardType.m7062equalsimpl0(keyboardType, KeyboardType.INSTANCE.m7083getTextPjHm6EE())) {
            if (KeyboardType.m7062equalsimpl0(keyboardType, KeyboardType.INSTANCE.m7076getAsciiPjHm6EE())) {
                editorInfo.imeOptions |= Integer.MIN_VALUE;
            } else {
                if (KeyboardType.m7062equalsimpl0(keyboardType, KeyboardType.INSTANCE.m7079getNumberPjHm6EE())) {
                    i = 2;
                } else if (!KeyboardType.m7062equalsimpl0(keyboardType, KeyboardType.INSTANCE.m7082getPhonePjHm6EE())) {
                    if (KeyboardType.m7062equalsimpl0(keyboardType, KeyboardType.INSTANCE.m7085getUriPjHm6EE())) {
                        i = 17;
                    } else if (KeyboardType.m7062equalsimpl0(keyboardType, KeyboardType.INSTANCE.m7078getEmailPjHm6EE())) {
                        i = 33;
                    } else if (KeyboardType.m7062equalsimpl0(keyboardType, KeyboardType.INSTANCE.m7081getPasswordPjHm6EE())) {
                        i = 129;
                    } else if (KeyboardType.m7062equalsimpl0(keyboardType, KeyboardType.INSTANCE.m7080getNumberPasswordPjHm6EE())) {
                        i = 18;
                    } else {
                        if (!KeyboardType.m7062equalsimpl0(keyboardType, KeyboardType.INSTANCE.m7077getDecimalPjHm6EE())) {
                            throw new IllegalStateException("Invalid Keyboard Type".toString());
                        }
                        i = 8194;
                    }
                }
                editorInfo.inputType = i;
                if (!imeOptions.getSingleLine() && hasFlag(editorInfo.inputType, 1)) {
                    editorInfo.inputType |= 131072;
                    if (ImeAction.m7009equalsimpl0(imeOptions.getImeAction(), ImeAction.INSTANCE.m7022getDefaulteUduSuo())) {
                        editorInfo.imeOptions |= 1073741824;
                    }
                }
                if (hasFlag(editorInfo.inputType, 1)) {
                    int capitalization = imeOptions.getCapitalization();
                    if (KeyboardCapitalization.m7045equalsimpl0(capitalization, KeyboardCapitalization.INSTANCE.m7054getCharactersIUNYP9k())) {
                        editorInfo.inputType |= 4096;
                    } else if (KeyboardCapitalization.m7045equalsimpl0(capitalization, KeyboardCapitalization.INSTANCE.m7058getWordsIUNYP9k())) {
                        editorInfo.inputType |= 8192;
                    } else if (KeyboardCapitalization.m7045equalsimpl0(capitalization, KeyboardCapitalization.INSTANCE.m7056getSentencesIUNYP9k())) {
                        editorInfo.inputType |= 16384;
                    }
                    if (imeOptions.getAutoCorrect()) {
                        editorInfo.inputType |= 32768;
                    }
                }
                editorInfo.initialSelStart = TextRange.m6843getStartimpl(j);
                editorInfo.initialSelEnd = TextRange.m6838getEndimpl(j);
                EditorInfoCompat.setInitialSurroundingText(editorInfo, charSequence);
                if (strArr != null) {
                    EditorInfoCompat.setContentMimeTypes(editorInfo, strArr);
                }
                editorInfo.imeOptions |= 33554432;
                if (!StylusHandwriting_androidKt.isStylusHandwritingSupported() && !KeyboardType.m7062equalsimpl0(imeOptions.getKeyboardType(), KeyboardType.INSTANCE.m7081getPasswordPjHm6EE()) && !KeyboardType.m7062equalsimpl0(imeOptions.getKeyboardType(), KeyboardType.INSTANCE.m7080getNumberPasswordPjHm6EE())) {
                    EditorInfoCompat.setStylusHandwritingEnabled(editorInfo, true);
                    EditorInfoApi34.INSTANCE.setHandwritingGestures(editorInfo);
                    return;
                } else {
                    EditorInfoCompat.setStylusHandwritingEnabled(editorInfo, false);
                }
            }
        }
        i = 1;
        editorInfo.inputType = i;
        if (!imeOptions.getSingleLine()) {
            editorInfo.inputType |= 131072;
            if (ImeAction.m7009equalsimpl0(imeOptions.getImeAction(), ImeAction.INSTANCE.m7022getDefaulteUduSuo())) {
            }
        }
        if (hasFlag(editorInfo.inputType, 1)) {
        }
        editorInfo.initialSelStart = TextRange.m6843getStartimpl(j);
        editorInfo.initialSelEnd = TextRange.m6838getEndimpl(j);
        EditorInfoCompat.setInitialSurroundingText(editorInfo, charSequence);
        if (strArr != null) {
        }
        editorInfo.imeOptions |= 33554432;
        if (!StylusHandwriting_androidKt.isStylusHandwritingSupported()) {
        }
        EditorInfoCompat.setStylusHandwritingEnabled(editorInfo, false);
    }
}
