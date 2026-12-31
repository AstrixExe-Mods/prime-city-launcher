
 // Copyright 2022-2023 Marlon "Eiss" Lorram. All rights reserved.
 // Use of this source code is governed by a BSD-style license that can be
 // found in the LICENSE file.

 import 'package:samp_query/samp_query.dart';

 class ServerRepository {
   static const String serverHost = '10.107.151.166';
   static const int serverPort = 7777;

   List<Server> fetchServers() {
     return [
       Server(serverHost, serverPort),
     ];
   }
 }
