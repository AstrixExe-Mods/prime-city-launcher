
import 'package:flutter/material.dart';

import 'package:artplay_launcher/bloc/server/server_bloc.dart';
import 'package:artplay_launcher/state/server_state_event.dart';
import 'package:artplay_launcher/ui/colors.dart';
import 'package:artplay_launcher/ui/widgets/server_tile.dart';

import 'package:logging/logging.dart';
import 'package:provider/provider.dart';

class Servers extends StatefulWidget {
  const Servers({super.key});

  @override
  State<Servers> createState() => _ServersState();
}

class _ServersState extends State<Servers> {
  final log = Logger('PrimeCityServers');
  late ServerBloc _serverBloc;

  @override
  void initState() {
    super.initState();

    log.fine('Loading PrimeCity servers');

    _serverBloc = Provider.of<ServerBloc>(context, listen: false);
    _serverBloc.loadServers(LoadServersEvent());
  }

  void _handleRefresh() {
    log.fine('Refreshing PrimeCity servers');
    _serverBloc.loadServers(RefreshServersEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBody: true,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: RefreshIndicator(
                color: AppColors.primary,
                backgroundColor: AppColors.background,
                onRefresh: () async {
                  _handleRefresh();
                },
                child: StreamBuilder<ServerState>(
                  initialData: ServerInitial(),
                  stream: _serverBloc.stateStream,
                  builder: (context, snapshot) {
                    final state = snapshot.data;

                    if (state is ServerInitial ||
                        state is ServerLoadInProgress) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      );
                    }

                    if (state is ServerLoadFailure) {
                      return ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: [
                          const SizedBox(height: 180),
                          const Icon(
                            Icons.cloud_off_rounded,
                            size: 55,
                            color: Colors.white54,
                          ),
                          const SizedBox(height: 16),
                          const Center(
                            child: Text(
                              'Unable to load servers',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Center(
                            child: TextButton.icon(
                              onPressed: _handleRefresh,
                              icon: const Icon(Icons.refresh),
                              label: const Text('Try again'),
                            ),
                          ),
                        ],
                      );
                    }

                    if (state is ServerLoadSuccess) {
                      final servers = state.serverInfos ?? [];

                      if (servers.isEmpty) {
                        return ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: const [
                            SizedBox(height: 180),
                            Icon(
                              Icons.dns_rounded,
                              size: 55,
                              color: Colors.white54,
                            ),
                            SizedBox(height: 16),
                            Center(
                              child: Text(
                                'No servers available',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        );
                      }

                      return ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.all(12),
                        itemCount: servers.length,
                        itemBuilder: (context, index) {
                          final server = servers[index];

                          return ServerTile(
                            hostname: server.hostname,
                            address: server.address,
                            gamemode: server.gamemode,
                            players:
                                '${server.players}/${server.maxPlayers}',
                            onTap: () {},
                          );
                        },
                      );
                    }

                    return const SizedBox.shrink();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
