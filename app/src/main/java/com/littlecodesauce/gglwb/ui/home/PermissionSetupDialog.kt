package com.littlecodesauce.gglwb.ui.home

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.layout.widthIn
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.Folder
import androidx.compose.material.icons.rounded.Layers
import androidx.compose.material.icons.rounded.Notifications
import androidx.compose.material.icons.rounded.Security
import androidx.compose.material3.Icon
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.key
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.window.Dialog
import androidx.compose.ui.window.DialogProperties
import com.littlecodesauce.gglwb.ui.components.GgBadge
import com.littlecodesauce.gglwb.ui.components.GgDivider
import com.littlecodesauce.gglwb.ui.components.GgSurfaceCard
import com.littlecodesauce.gglwb.ui.components.RoseButton
import com.littlecodesauce.gglwb.ui.components.fsp
import com.littlecodesauce.gglwb.ui.components.tr
import com.littlecodesauce.gglwb.ui.theme.GgIconSize
import com.littlecodesauce.gglwb.ui.theme.GgShapes
import com.littlecodesauce.gglwb.ui.theme.GgSpacing
import com.littlecodesauce.gglwb.ui.theme.Rose

@Composable
fun PermissionSetupDialog(
    refreshVersion: Int,
    hasRootPermission: Boolean,
    overlayGranted: Boolean,
    allFilesGranted: Boolean,
    notificationGranted: Boolean,
    onRequestOverlay: () -> Unit,
    onRequestAllFiles: () -> Unit,
    onRequestNotifications: () -> Unit,
    onRefreshRoot: () -> Unit,
    onComplete: () -> Unit
) {
    Dialog(
        onDismissRequest = {},
        properties = DialogProperties(
            dismissOnBackPress = false,
            dismissOnClickOutside = false,
            usePlatformDefaultWidth = false
        )
    ) {
        Box(
            modifier = Modifier
                .fillMaxSize()
                .padding(20.dp),
            contentAlignment = Alignment.Center
        ) {
            GgSurfaceCard(
                modifier = Modifier
                    .fillMaxWidth()
                    .widthIn(max = 460.dp)
                    .heightIn(max = 720.dp),
                shape = GgShapes.Dialog,
                borderColor = Rose.Primary.copy(alpha = 0.24f),
                contentPadding = androidx.compose.foundation.layout.PaddingValues(0.dp)
            ) {
                Column(
                    modifier = Modifier
                        .fillMaxWidth()
                        .verticalScroll(rememberScrollState())
                        .padding(GgSpacing.Xxl),
                    verticalArrangement = Arrangement.spacedBy(GgSpacing.MdPlus)
                ) {
                    Text(
                        text = tr("首次使用权限设置"),
                        color = Rose.Text,
                        fontSize = fsp(23f),
                        fontWeight = FontWeight.Bold
                    )
                    Text(
                        text = tr("必须授予以下全部权限后才能使用。未授权时请点击右侧按钮前往系统设置。"),
                        color = Rose.TextSecond,
                        fontSize = fsp(12.5f),
                        lineHeight = fsp(19f)
                    )
                    Spacer(Modifier.height(GgSpacing.Xs))
                    PermissionActionRow(
                        icon = Icons.Rounded.Layers,
                        title = "悬浮窗权限",
                        subtitle = "启动跨应用悬浮球与修改器面板的必需权限",
                        actionLabel = if (overlayGranted) "已授权" else "去授权",
                        actionIsStatus = overlayGranted,
                        onClick = onRequestOverlay
                    )
                    GgDivider(startInset = 0.dp, endInset = 0.dp)
                    PermissionActionRow(
                        icon = Icons.Rounded.Folder,
                        title = "所有文件访问",
                        subtitle = "音乐、脚本、导入导出与文件浏览的必需权限",
                        actionLabel = if (allFilesGranted) "已授权" else "去授权",
                        actionIsStatus = allFilesGranted,
                        onClick = onRequestAllFiles
                    )
                    GgDivider(startInset = 0.dp, endInset = 0.dp)
                    PermissionActionRow(
                        icon = Icons.Rounded.Notifications,
                        title = "通知权限",
                        subtitle = "显示悬浮窗与音乐后台服务状态",
                        actionLabel = if (notificationGranted) "已授权" else "去授权",
                        actionIsStatus = notificationGranted,
                        onClick = onRequestNotifications
                    )
                    GgDivider(startInset = 0.dp, endInset = 0.dp)
                    key(refreshVersion) {
                        PermissionActionRow(
                            icon = Icons.Rounded.Security,
                            title = "Root 权限（可选）",
                            subtitle = if (hasRootPermission) "Root 模式 · 已授权" else "未检测到 Root，将使用虚拟空间免 Root 模式",
                            actionLabel = if (hasRootPermission) "已授权" else "检测",
                            actionIsStatus = hasRootPermission,
                            onClick = onRefreshRoot
                        )
                    }
                    Spacer(Modifier.height(GgSpacing.Xs))
                    val allGranted = overlayGranted && allFilesGranted && notificationGranted
                    RoseButton(
                        label = if (allGranted) "完成并进入" else "请先授予全部权限",
                        filled = true,
                        enabled = allGranted,
                        modifier = Modifier.fillMaxWidth(),
                        onClick = onComplete
                    )
                }
            }
        }
    }
}

@Composable
private fun PermissionActionRow(
    icon: ImageVector,
    title: String,
    subtitle: String,
    actionLabel: String,
    actionIsStatus: Boolean = false,
    onClick: () -> Unit
) {
    Row(
        modifier = Modifier.fillMaxWidth(),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Box(
            modifier = Modifier
                .size(44.dp)
                .background(Rose.PrimarySoft, CircleShape),
            contentAlignment = Alignment.Center
        ) {
            Icon(
                imageVector = icon,
                contentDescription = null,
                tint = if (actionIsStatus) Rose.Green else Rose.Primary,
                modifier = Modifier.size(GgIconSize.Xl)
            )
        }
        Spacer(Modifier.width(GgSpacing.Lg))
        Column(Modifier.weight(1f)) {
            Text(
                text = tr(title),
                color = Rose.Text,
                fontSize = fsp(14.5f),
                fontWeight = FontWeight.SemiBold
            )
            Spacer(Modifier.height(GgSpacing.Xs))
            Text(
                text = tr(subtitle),
                color = Rose.TextSecond,
                fontSize = fsp(11f),
                lineHeight = fsp(16f)
            )
        }
        Spacer(Modifier.width(GgSpacing.Sm))
        GgBadge(
            text = actionLabel,
            textColor = if (actionIsStatus) Rose.Green else Rose.Primary,
            backgroundColor = if (actionIsStatus) Rose.Green.copy(alpha = 0.12f) else Rose.PrimarySoft,
            borderColor = if (actionIsStatus) Rose.Green.copy(alpha = 0.32f) else Rose.Primary.copy(alpha = 0.30f),
            shape = GgShapes.Pill,
            fontSize = 10.5f,
            fontWeight = FontWeight.SemiBold,
            onClick = if (actionIsStatus) null else onClick
        )
    }
}
