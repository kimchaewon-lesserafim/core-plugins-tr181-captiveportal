#!/bin/sh
[ -f /etc/environment ] && source /etc/environment
ulimit -c ${ULIMIT_CONFIGURATION:-0}

case $1 in
    start|boot)
        tr181-captiveportal -D
            ;;
    stop)
        killall tr181-captiveportal
        ;;
    debuginfo)
        ba-cli "CaptivePortal.?"
        ;;
    restart)
        $0 stop
        $0 start
        ;;
    log)
        echo "TODO log tr181-captiveportal"
        ;;
        *)
        echo "Usage : $0 [start|boot|stop|debuginfo|log]"
        ;;
esac
