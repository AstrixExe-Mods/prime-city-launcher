
 // Copyright 2022-2023 Marlon "Eiss" Lorram. All rights reserved.
 // Use of this source code is governed by a BSD-style license that can be
 // found in the LICENSE file.

 import 'package:artplay_launcher/bloc/bloc.dart';
 import 'package:artplay_launcher/services/server_service.dart';
 import 'package:artplay_launcher/state/server_state_event.dart';

 import 'package:logging/logging.dart';
 import 'package:rxdart/rxdart.dart';

 class ServerBloc extends Bloc {
   final log = Logger('ServerBloc');
   final ServerService _serverService;

   final _serverState = BehaviorSubject<ServerState>(sync: true);
   final _serverEvent = PublishSubject<ServerEvent>();

   ServerBloc(this._serverService) {
     _handleServersEvents();
   }

   void _handleServersEvents() {
     _serverEvent.listen((ServerEvent event) {
       if (event is LoadServersEvent) {
         _fetchServersInfo();
       } else if (event is RefreshServersEvent) {
         _refreshServers();
       }
     });
   }

   void _refreshServers() {
     _fetchServersInfo();
   }

   Future<void> _fetchServersInfo() async {
     _serverState.add(ServerLoadInProgress());

     try {
       final serverInfos = await _serverService.fetchServersInfo();

       if (serverInfos.isEmpty) {
         _serverState.add(ServerInitial());
       } else {
         _serverState.add(
           ServerLoadSuccess(serverInfos: serverInfos),
         );
       }
     } catch (error, stackTrace) {
       log.severe('Failed to fetch server information', error, stackTrace);
       _serverState.add(ServerLoadFailure());
     }
   }

   Stream<ServerState> get stateStream => _serverState.stream;

   void Function(ServerEvent) get loadServers => _serverEvent.sink.add;

   @override
   void dispose() {
     _serverEvent.close();
     _serverState.close();
     super.dispose();
   }
 }
