import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';
import '../theme/app_colors.dart';

class ThermostatCard extends StatefulWidget {
  final String title;
  final double initialTemp;
  final double insideNow;
  final double minTemp;
  final double maxTemp;
  final ValueChanged<double>? onChanged;

  const ThermostatCard({
    super.key,
    required this.title,
    required this.initialTemp,
    required this.insideNow,
    required this.minTemp,
    required this.maxTemp,
    this.onChanged,
  });

  @override
  State<ThermostatCard> createState() => _ThermostatCardState();
}

class _ThermostatCardState extends State<ThermostatCard> {
  late double temp;

  static const double _step = 0.5;
  static const double _pixelsPerStep = 14;
  double _dragAccum = 0;

  @override
  void initState() {
    super.initState();
    temp = widget.initialTemp;
  }

  double _clamp(double v) => v.clamp(widget.minTemp, widget.maxTemp);

  void _setTemp(double v) {
    final rounded = double.parse(v.toStringAsFixed(1));
    setState(() => temp = _clamp(rounded));
    widget.onChanged?.call(temp);
  }

  void _applySwipeDelta(double dy) {
    _dragAccum += dy;

    while (_dragAccum.abs() >= _pixelsPerStep) {
      if (_dragAccum < 0) {
        _setTemp(temp - _step);
        _dragAccum += _pixelsPerStep;
      } else {
        _setTemp(temp + _step);
        _dragAccum -= _pixelsPerStep;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;

    final gaugeSize = (w < 360) ? 200.0 : 235.0;
    final centerHitSize = gaugeSize * 0.75;

    const ringThickness = 0.10;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF202022), Color(0xFF151518)],
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black54,
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          // Living room text color white
          Text(
            widget.title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),

          SizedBox(
            height: gaugeSize,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SfRadialGauge(
                  axes: [
                    RadialAxis(
                      minimum: widget.minTemp,
                      maximum: widget.maxTemp,
                      showLabels: false,
                      showTicks: false,
                      radiusFactor: 0.95,
                      axisLineStyle: const AxisLineStyle(
                        thickness: ringThickness,
                        thicknessUnit: GaugeSizeUnit.factor,
                        color: Color(0xFF2A2F3A),
                        cornerStyle: CornerStyle.bothCurve,
                      ),
                      pointers: [
                        RangePointer(
                          value: widget.maxTemp,
                          width: ringThickness,
                          sizeUnit: GaugeSizeUnit.factor,
                          cornerStyle: CornerStyle.bothCurve,
                          enableAnimation: false,
                          gradient: const SweepGradient(
                            colors: [
                              Color(0xFF0F9912),
                              Color(0xFFD49933),
                              Color(0xFFFF383C),
                            ],
                            stops: [0.0, 0.2356, 1.0],
                          ),
                        ),
                        MarkerPointer(
                          value: temp,
                          markerType: MarkerType.circle,
                          markerHeight: 9,
                          markerWidth: 9,
                          color: Colors.white,
                          enableDragging: true,
                          onValueChanging: (args) => _setTemp(args.value),
                        ),
                      ],
                    ),
                  ],
                ),

                // Temp round dial (center circle) color black
                SizedBox(
                  width: centerHitSize,
                  height: centerHitSize,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onVerticalDragStart: (_) => _dragAccum = 0,
                    onVerticalDragUpdate: (d) => _applySwipeDelta(d.delta.dy),
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.black,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "${(temp - 0.5).toStringAsFixed(1)}°C",
                            style: const TextStyle(color: AppColors.textDim),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "${temp.toStringAsFixed(1)}°C",
                            style: TextStyle(
                              fontSize: w < 360 ? 28 : 32,
                              fontWeight: FontWeight.w800,
                              color: Colors.white, // keeps main temp readable on black
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "${(temp + 0.5).toStringAsFixed(1)}°C",
                            style: const TextStyle(color: AppColors.textDim),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 6),

          //  bottom text color 
          Text(
            "Inside now ${widget.insideNow.toStringAsFixed(1)}°C",
            style: const TextStyle(
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

