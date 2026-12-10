package kotlin.collections.jdk8;

import com.reandroid.arsc.value.ResTableEntry;
import com.reandroid.dex.sections.Marker;
import java.util.Map;
import kotlin.IgnorableReturnValue;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.TypeIntrinsics;
import org.antlr.stringtemplate.language.ASTExpr;

/* compiled from: Collections.kt */
@Metadata(m216d1 = {"\u00000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0010$\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0010%\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\u001aT\u0010\u0000\u001a\u0002H\u0001\"\t\b\u0000\u0010\u0002¢\u0006\u0002\b\u0003\"\u0004\b\u0001\u0010\u0001*\u0010\u0012\u0006\b\u0001\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\u00010\u00042\u0006\u0010\u0005\u001a\u0002H\u00022\u0006\u0010\u0006\u001a\u0002H\u0001H\u0087\u0088\u0004b\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\nb\u0002\b\u000b¢\u0006\u0002\u0010\u0007\u001a_\u0010\f\u001a\u00020\r\"\t\b\u0000\u0010\u0002¢\u0006\u0002\b\u0003\"\t\b\u0001\u0010\u0001¢\u0006\u0002\b\u0003*\u0012\u0012\u0006\b\u0001\u0012\u0002H\u0002\u0012\u0006\b\u0001\u0012\u0002H\u00010\u000e2\u0006\u0010\u0005\u001a\u0002H\u00022\u0006\u0010\u000f\u001a\u0002H\u0001H\u0087\u0088\bb\f\b\b\u0012\b\b\t\u0012\u0004\b\b(\nb\u0002\b\u000bb\u0002\b\u0011¢\u0006\u0002\u0010\u0010¨\u0006\u0012"}, m217d2 = {"getOrDefault", "V", "K", "Lkotlin/internal/OnlyInputTypes;", "", ASTExpr.DEFAULT_MAP_KEY_NAME, "defaultValue", "(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", "Lkotlin/SinceKotlin;", Marker.VERSION, "1.2", "Lkotlin/internal/InlineOnly;", "remove", "", "", ResTableEntry.NAME_value, "(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Z", "Lkotlin/IgnorableReturnValue;", "kotlin-stdlib-jdk8"}, m218k = 2, m219mv = {2, 4, 0}, m220pn = "kotlin.collections", m221xi = 48)
/* loaded from: classes2.dex */
public final class CollectionsJDK8Kt {
    /* JADX WARN: Multi-variable type inference failed */
    private static final <K, V> V getOrDefault(Map<? extends K, ? extends V> map, K k, V v) {
        Intrinsics.checkNotNullParameter(map, "<this>");
        return map.getOrDefault(k, v);
    }

    @IgnorableReturnValue
    private static final <K, V> boolean remove(Map<? extends K, ? extends V> map, K k, V v) {
        Intrinsics.checkNotNullParameter(map, "<this>");
        return TypeIntrinsics.asMutableMap(map).remove(k, v);
    }
}
