
# Ubuntu 26.04's systemd-ssh-generator creates sshd-vsock.socket with
# PollLimitIntervalSec=30s and PollLimitBurst=50. Lima reaches the guest's sshd
# over that socket, so a burst of more than 50 coop commands in 30 seconds
# pauses it for the rest of the window and SSH fails with "Connection timed
# out during banner exchange". MaxConnections=64 still bounds concurrent
# sessions. Older images have no such unit and ignore the drop-in.
echo '  [guest] Removing the sshd-vsock.socket poll limit...'
mkdir -p /etc/systemd/system/sshd-vsock.socket.d
cat >/etc/systemd/system/sshd-vsock.socket.d/coop-poll-limit.conf <<'SSHDVSOCKEOF'
[Socket]
PollLimitIntervalSec=0
SSHDVSOCKEOF
