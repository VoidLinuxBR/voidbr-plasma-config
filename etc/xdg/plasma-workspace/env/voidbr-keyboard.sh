# voidbr-keyboard.sh - teclado do Plasma a partir do /etc/rc.conf (voidbr-plasma-config)
#
# O startplasma pede o teclado ao serviço locale1 do systemd, que o Void não
# tem. Este script, que o startplasma lê antes de abrir o KWin, faz o mesmo a
# partir do /etc/rc.conf (XKB_LAYOUT, XKB_VARIANT, XKB_MODEL, XKB_OPTIONS,
# gravados pelo voidbr-keyboard). Se o usuário escolher outro teclado em
# Configurações › Teclado, a escolha dele vale (o KWin só usa estas variáveis
# quando o usuário não escolheu nada).
if [ -r /etc/rc.conf ]; then
	eval "$(
		XKB_LAYOUT= XKB_VARIANT= XKB_MODEL= XKB_OPTIONS=
		. /etc/rc.conf >/dev/null 2>&1
		[ -n "$XKB_LAYOUT" ] || exit 0
		printf 'export XKB_DEFAULT_LAYOUT=%s\n' "'$XKB_LAYOUT'"
		printf 'export XKB_DEFAULT_VARIANT=%s\n' "'$XKB_VARIANT'"
		printf 'export XKB_DEFAULT_MODEL=%s\n' "'${XKB_MODEL:-pc105}'"
		[ -n "$XKB_OPTIONS" ] && printf 'export XKB_DEFAULT_OPTIONS=%s\n' "'$XKB_OPTIONS'"
	)"
fi
