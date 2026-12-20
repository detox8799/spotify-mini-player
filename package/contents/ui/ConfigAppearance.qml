import QtQuick
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import org.kde.kcmutils as KCM
import org.kde.kquickcontrols as KQC

KCM.SimpleKCM {
    property alias cfg_progressColor: startColor.color
    property alias cfg_useGradient: gradient.checked
    property alias cfg_progressEndColor: endColor.color
    property alias cfg_playerWidth: widthBox.value

    Kirigami.FormLayout {
        KQC.ColorButton {
            id: startColor
            Kirigami.FormData.label: "Progress bar color:"
        }
        QQC2.CheckBox {
            id: gradient
            text: "Fade into a second color"
        }
        KQC.ColorButton {
            id: endColor
            Kirigami.FormData.label: "Second color:"
            enabled: gradient.checked
        }
        QQC2.SpinBox {
            id: widthBox
            Kirigami.FormData.label: "Player width (px):"
            from: 180
            to: 600
            stepSize: 10
        }
    }
}
