# Faux service FTP de formation (fictif) : envoie seulement une bannière d'accueil.
import socket, threading

def handle(conn):
    conn.sendall(b"220 Serveur FTP de formation (fictif)\r\n")
    conn.close()

srv = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
srv.bind(("127.0.0.1", 2121))
srv.listen(20)
while True:
    conn, _ = srv.accept()
    threading.Thread(target=handle, args=(conn,), daemon=True).start()
