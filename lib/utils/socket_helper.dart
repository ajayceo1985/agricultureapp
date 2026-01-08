import 'package:flutter/foundation.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;
import '../../data/network/api_constants.dart';
import 'db_helper.dart';

class SocketHelper {
  static final SocketHelper _singleton = SocketHelper._internal();

  SocketHelper._internal();

  factory SocketHelper() => _singleton;

  late io.Socket _socketIO;

  bool isConnected = false, isUserConnected = false;

  void init() {
    _socketIO = io.io(
        ApiConstants.socketUrl,
        io.OptionBuilder()
            .setTransports(['websocket']) // for Flutter or Dart  VM
            .enableAutoConnect()
            .enableForceNew()
            .build());
    _initListener();
  }

  _initListener() {
    _socketIO.onConnect((data) {
      isConnected = true;
      print("myId${DbHelper().getUserModel()?.id}");
      if (DbHelper().getUserModel()?.id != null) {
        connectUser();
      }
      if (kDebugMode) {
        print('socket connected');
      }
    });
    _socketIO.onConnectError((data) {
      isConnected = false;
      if (kDebugMode) {
        print(data.toString());
      }
    });
    _socketIO.onError((data) {
      if (kDebugMode) {
        print(data.toString());
      }
    });

    //--------------------------------Connect User Listener -------------------------//

    _socketIO.on("connectUser", (data) {
      isUserConnected = true;
      if (kDebugMode) {
        print("User Connected --------------->  $data");
      }
    });
  }

  io.Socket getSocket() => _socketIO;

//--------------------------------Connect User Emitter -------------------------//

  connectUser() {
    _socketIO.off("connectUser");
    Map<String, dynamic> map = {};
    map['user_id'] = DbHelper().getUserModel()?.id;
    _socketIO.emit("connectUser", map);

    _socketIO.on("connectUser", (data) {
      isUserConnected = true;

      if (kDebugMode) {
        print(
            "User ${DbHelper().getUserModel()?.id} Connected --------------->  $data");
      }
    });
  }

  void destroyActiveChat() {
    Map<String, dynamic> map = {};
    map["sender_id"] = DbHelper().getUserModel()?.id ?? 0;
    map["room_id"] = 0;
    _socketIO.emit("update_chat_screen_id", map);
    debugPrint("---->>>> User update_chat_screen_id called $map");
  }

  //--------------------------------Disconnect User-------------------------//
  disconnectUser() {
    _socketIO.off("disconnect_user");

    _socketIO.on("disconnect_user", (data) {
      if (kDebugMode) {
        print("User disconnected successfully : $data");
      }
      isUserConnected = false;
    });
  }
}
