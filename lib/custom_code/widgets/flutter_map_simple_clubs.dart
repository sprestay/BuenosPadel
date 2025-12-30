// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_marker_cluster/flutter_map_marker_cluster.dart';
import 'package:latlong2/latlong.dart' as ll;
import '/flutter_flow/lat_lng.dart' as ff;
import '/flutter_flow/custom_functions.dart';

class FlutterMapSimpleClubs extends StatefulWidget {
  const FlutterMapSimpleClubs({
    Key? key,
    required this.rows,
    required this.width,
    required this.height,
    required this.markerIconWidget,
    this.defaultCenter,
    this.defaultZoom = 12,
    this.userLocation, // 👈 добавили параметр
  }) : super(key: key);

  final List<ClubsRow> rows;
  final double width;
  final double height;
  final Widget markerIconWidget;
  final ff.LatLng? defaultCenter;
  final double defaultZoom;
  final ff.LatLng? userLocation; // 👈 координаты пользователя (может быть null)

  @override
  State<FlutterMapSimpleClubs> createState() => _FlutterMapSimpleClubsState();
}

class _FlutterMapSimpleClubsState extends State<FlutterMapSimpleClubs> {
  late final MapController _mapController;
  List<Marker> clubMarkers = [];
  double currentZoom = 12;
  bool isLoading = true;

  final Color markerColor = const Color(0xFF79AC2B);

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
    currentZoom = widget.defaultZoom;
    loadMarkers();
  }

  Future<void> loadMarkers() async {
    final result = widget.rows
        .where((club) {
          return club.latlng != null && club.latlng!.contains(',');
        })
        .map((club) {
          final latLngMatch =
              RegExp(r'LatLng\(lat: ([\d\.\-]+), lng: ([\d\.\-]+)\)')
                  .firstMatch(club.latlng!);

          if (latLngMatch == null) return null;

          final lat = double.tryParse(latLngMatch.group(1)!);
          final lng = double.tryParse(latLngMatch.group(2)!);
          if (lat == null || lng == null) return null;

          final point = ll.LatLng(lat, lng);
          final markerSize = (currentZoom * 2.5 * 1.5).clamp(22.5, 75.0);

          return Marker(
            point: point,
            width: markerSize,
            height: markerSize,
            child: GestureDetector(
              onTap: () {
                FFAppState().update(() {
                  FFAppState().choisedClubId = club.id!;
                });
              },
              child: Container(
                width: markerSize,
                height: markerSize,
                decoration: BoxDecoration(
                  color: markerColor,
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(6),
                child: Center(child: widget.markerIconWidget),
              ),
            ),
          );
        })
        .whereType<Marker>()
        .toList();

    if (mounted) {
      setState(() {
        clubMarkers = result;
        isLoading = false;
      });
    }
  }

  void zoomIn() {
    final newZoom = (_mapController.camera.zoom + 1).clamp(1.0, 18.0);
    setState(() {
      currentZoom = newZoom;
      _mapController.move(_mapController.camera.center, currentZoom);
    });
  }

  void zoomOut() {
    final newZoom = (_mapController.camera.zoom - 1).clamp(1.0, 18.0);
    setState(() {
      currentZoom = newZoom;
      _mapController.move(_mapController.camera.center, currentZoom);
    });
  }

  /// Центрировать карту на пользователе (только если координаты заданы)
  void _centerOnUser() {
    final userLoc = widget.userLocation;
    if (userLoc == null || (userLoc.latitude == 0 && userLoc.longitude == 0))
      return;

    final userLatLng = ll.LatLng(userLoc.latitude, userLoc.longitude);
    _mapController.move(userLatLng, 15);
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final hasValidLocation = widget.defaultCenter != null &&
        (widget.defaultCenter!.latitude != 0 ||
            widget.defaultCenter!.longitude != 0);

    final center = hasValidLocation
        ? ll.LatLng(
            widget.defaultCenter!.latitude, widget.defaultCenter!.longitude)
        : ll.LatLng(55.751244, 37.618423); // Москва

    final hasUserLocation = widget.userLocation != null &&
        (widget.userLocation!.latitude != 0 ||
            widget.userLocation!.longitude != 0);

    /// 👇 создаём отдельный список всех маркеров, включая пользователя
    final allMarkers = [
      ...clubMarkers,
      if (hasUserLocation)
        Marker(
          point: ll.LatLng(
            widget.userLocation!.latitude,
            widget.userLocation!.longitude,
          ),
          width: 20,
          height: 20,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF007AFF), // синий кружок
              border: Border.all(
                color: Colors.white,
                width: 3,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
          ),
        ),
    ];

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: center,
              initialZoom: currentZoom,
              maxZoom: 18,
              onPositionChanged: (pos, hasGesture) {
                setState(() {
                  currentZoom = pos.zoom ?? currentZoom;
                });
              },
            ),
            children: [
              TileLayer(
                urlTemplate:
                    'https://mt1.google.com/vt/lyrs=m&x={x}&y={y}&z={z}',
              ),
              MarkerClusterLayerWidget(
                options: MarkerClusterLayerOptions(
                  maxClusterRadius: 120,
                  size: const Size(40, 40),
                  markers: clubMarkers, // 👈 кластеры только для клубов
                  builder: (context, clusterMarkers) {
                    return GestureDetector(
                      onTap: () {
                        _mapController.move(
                          clusterMarkers.first.point,
                          currentZoom + 2,
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: markerColor,
                        ),
                        child: Center(
                          child: Text(
                            '${clusterMarkers.length}',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              MarkerLayer(markers: [
                if (hasUserLocation)
                  allMarkers.last, // 👈 добавляем метку пользователя поверх
              ]),
            ],
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _mapIconButton(icon: Icons.add, onTap: zoomIn),
                  const SizedBox(height: 8),
                  _mapIconButton(icon: Icons.remove, onTap: zoomOut),
                  const SizedBox(height: 8),
                  _mapIconButton(
                    icon: Icons.explore,
                    onTap: hasUserLocation ? _centerOnUser : null,
                    isDisabled: !hasUserLocation,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _mapIconButton({
    required IconData icon,
    required VoidCallback? onTap,
    bool isDisabled = false,
  }) {
    return GestureDetector(
      onTap: isDisabled ? null : onTap,
      child: Opacity(
        opacity: isDisabled ? 0.4 : 1.0,
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: Icon(
              icon,
              color: Colors.black,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}

// Set your widget name, define your parameter, and then add the
// boilerplate code using the green button on the right!
