# Example files

When the WAN connection is down, we want to display a proper status page, but for testing purposes we already want to be able to display a basic page. This folder contains a very basic `index.html` file and a `lighttpd.conf` file to host a webpage on a local port of the router. The `index.html` file should be installed to `/var/www/html/captive-portal/`, and then you can run a lighttpd webserver to host this page. In summary:

```bash
mkdir -p /var/www/html/captive-portal/
cp index.html /var/www/html/captive/portal/
lighttpd -f lighttpd.conf
```

Note that when `opennds` is running (i.e. the WAN is down), it will automatically open up the firewall to reach this page. If you want to test whether the webpage is reachable, you should open up this port manually via the HL-API using `ubus-cli` for example

```bash
Firewall.Service.+{Action="Accept",Alias="captive-portal",DestPort=2080,Enable=1,IPVersion=4,Interface="Device.IP.Interface.3.",Protocol="6"}
```

which is equivalent to

```bash
iptables -t filter -A INPUT_Services -p tcp --dport 2080 -j ACCEPT
```

You can inspect the new iptables rule with

```bash
iptables -L INPUT_Services
```

When the WAN connection is down, you should automatically be redirected to this page, which contains a simple button. Pressing the button will authenticate you to the network and opens up access to the local WebUI, which is the only thing that will be reachable when the WAN is down.
