
 // Copyright 2022-2023 Marlon "Eiss" Lorram. All rights reserved.
 // Use of this source code is governed by a BSD-style license that can be
 // found in the LICENSE file.

 import 'package:samp_query/samp_query.dart';

 class ServerInfo {
   final String hostname;
   final String address;
   final String gamemode;
   final int players;
   final int maxPlayers;

   const ServerInfo(
     this.hostname,
     this.address,
     this.gamemode,
     this.players,
     this.maxPlayers,
   );

   factory ServerInfo.fromInfo(Info info) {
     return ServerInfo(
       info.hostname,
       info.address,
       info.gamemode,
       info.players,
       info.maxPlayers,
     );
   }

   @override
   String toString() {
     return 'ServerInfo('
         'hostname: $hostname, '
         'address: $address, '
         'gamemode: $gamemode, '
         'players: $players/$maxPlayers'
         ')';
   }
 }
