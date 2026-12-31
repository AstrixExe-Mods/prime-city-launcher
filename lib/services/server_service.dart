
 // Copyright 2022-2023 Marlon "Eiss" Lorram. All rights reserved.
 // Use of this source code is governed by a BSD-style license that can be
 // found in the LICENSE file.

 import 'package:artplay_launcher/entities/server.dart';
 import 'package:artplay_launcher/repository/server_repository.dart';

 import 'package:logging/logging.dart';
 import 'package:samp_query/samp_query.dart';

 class ServerService {
   final log = Logger('ServerService');
   final ServerRepository _serverRepository;
   final SAMPQuery _sampQuery;

   ServerService(this._serverRepository)
       : _sampQuery = SAMPQuery();

   Future<ServerInfo?> _fetchServerInfo(Server server) async {
     try {
       final info = await _sampQuery.send(server);

       if (info == null) {
         log.warning('No response from server: ${server.address}');
         return null;
       }

       return ServerInfo.fromInfo(info);
     } catch (error, stackTrace) {
       log.warning(
         'Failed to query ${server.address}',
         error,
         stackTrace,
       );
       return null;
     }
   }

   Future<List<ServerInfo>> fetchServersInfo() async {
     try {
       final servers = await _serverRepository.fetchServers();

       if (servers.isEmpty) {
         return [];
       }

       final results = await Future.wait(
         servers.map(_fetchServerInfo),
       );

       return results.whereType<ServerInfo>().toList();
     } catch (error, stackTrace) {
       log.severe(
         'Failed to fetch server list',
         error,
         stackTrace,
       );
       rethrow;
     }
   }
 }
