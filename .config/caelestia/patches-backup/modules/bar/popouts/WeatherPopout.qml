pragma ComponentBehavior: Bound

import QtQuick
import Caelestia.Config
import Caelestia.I18n
import qs.components
import qs.services

Column {
    id: root

    spacing: Tokens.spacing.medium
    width: Tokens.sizes.bar.networkWidth

    StyledText {
        anchors.horizontalCenter: parent.horizontalCenter

        text: Weather.city || Tr.tr("Loading...")
        font: Tokens.font.title.small
    }

    Row {
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: Tokens.spacing.medium

        MaterialIcon {
            anchors.verticalCenter: parent.verticalCenter

            text: Weather.icon
            fontStyle: Tokens.font.icon.large
            color: Colours.palette.m3primary
            fill: 1
        }

        Column {
            anchors.verticalCenter: parent.verticalCenter

            StyledText {
                text: Weather.temp
                font: Tokens.font.title.small
            }

            StyledText {
                text: Weather.description
                color: Colours.palette.m3onSurfaceVariant
            }
        }
    }

    StyledText {
        anchors.horizontalCenter: parent.horizontalCenter

        text: Tr.tr("Feels like %1 · Humidity %2%").arg(Weather.feelsLike).arg(Weather.humidity)
        color: Colours.palette.m3onSurfaceVariant
    }

    StyledText {
        anchors.horizontalCenter: parent.horizontalCenter

        text: Tr.tr("Sunrise %1 · Sunset %2").arg(Weather.sunrise).arg(Weather.sunset)
        color: Colours.palette.m3onSurfaceVariant
    }
}
