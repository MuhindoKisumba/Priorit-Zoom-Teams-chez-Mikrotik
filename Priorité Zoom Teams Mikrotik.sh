
# MARQUAGE TRAFIC ZOOM / TEAMS
############################################

/ip firewall mangle
add chain=forward protocol=udp port=3478-3497 action=mark-packet new-packet-mark=ZOOM_TEAMS passthrough=yes comment="Zoom STUN"
add chain=forward protocol=udp port=50000-60000 action=mark-packet new-packet-mark=ZOOM_TEAMS passthrough=yes comment="Zoom Media"
add chain=forward protocol=tcp port=443 action=mark-packet new-packet-mark=ZOOM_TEAMS passthrough=yes comment="Teams HTTPS"


# QUEUE TYPE (HTB)
/queue type
add name=pcq-download kind=pcq pcq-classifier=dst-address
add name=pcq-upload kind=pcq pcq-classifier=src-address


# QUEUE TREE GLOBAL
############################################

# Parent total bandwidth
/queue tree
add name=TOTAL parent=global max-limit=300M

# PRIORITÉ ZOOM / TEAMS (PRIORITÉ 1)
add name=PRIORITY-ZOOM parent=TOTAL packet-mark=ZOOM_TEAMS \
limit-at=80M max-limit=150M priority=1

# STAFF
add name=STAFF parent=TOTAL \
limit-at=120M max-limit=180M priority=2 packet-mark=""

# INVITÉS
add name=GUEST parent=TOTAL \
limit-at=50M max-limit=100M priority=8


# FIN CONFIGURATION QoS
############################################
