#!/bin/sh
[ -f /etc/environment ] && source /etc/environment
ulimit -c ${ULIMIT_CONFIGURATION:-0}

case $1 in
    start|boot)
        amx-captive-portal -D
            ;;
    stop)
        killall amx-captive-portal
        ;;
    debuginfo)
        ba-cli "CaptivePortal.?"
        ;;
    restart)
        $0 stop
        $0 start
        ;;
    log)
        echo "TODO log amx-captive-portal"
        ;;
        *)
        echo "Usage : $0 [start|boot|stop|debuginfo|log]"
        ;;
esac
