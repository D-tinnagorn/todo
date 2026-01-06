import 'package:socket_io_client/socket_io_client.dart' as IO;

class TodoSocket {
  late IO.Socket socket;

  void connect(String url) {
    socket = IO.io(url, <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': true,
    });

    socket.onConnect((_) {
      print('Socket connected');
    });

    socket.onDisconnect((_) {
      print('Socket disconnected');
    });
  }

  void onUpdate(Function callback) {
    socket.on('todo_updated', (data) {
      callback(data);
    });
  }

  void emitUpdate(Map<String, dynamic> data) {
    socket.emit('update_todo', data);
  }

  void dispose() {
    socket.dispose();
  }
}
