import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'profiledetails_model.dart';
export 'profiledetails_model.dart';

class ProfiledetailsWidget extends StatefulWidget {
  const ProfiledetailsWidget({
    super.key,
    this.icon,
    this.heading,
  });

  final Widget? icon;
  final String? heading;

  @override
  State<ProfiledetailsWidget> createState() => _ProfiledetailsWidgetState();
}

class _ProfiledetailsWidgetState extends State<ProfiledetailsWidget> {
  late ProfiledetailsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProfiledetailsModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width * 1.0,
      height: 200.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                widget.icon!,
                Expanded(
                  child: Text(
                    valueOrDefault<String>(
                      widget.heading,
                      'heading',
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w600,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                ),
                Icon(
                  Icons.mode_edit_sharp,
                  color: Color(0xFFFF4C9F),
                  size: 24.0,
                ),
                FlutterFlowIconButton(
                  borderRadius: 100.0,
                  buttonSize: MediaQuery.sizeOf(context).width * 0.12,
                  fillColor: Color(0xFFF1CFDF),
                  icon: Icon(
                    Icons.add,
                    color: Color(0xFFFF4C9F),
                    size: 24.0,
                  ),
                  onPressed: () {
                    print('IconButton pressed ...');
                  },
                ),
              ].divide(SizedBox(width: 16.0)),
            ),
            Divider(
              thickness: 1.0,
              color: Color(0xFFDEE1E7),
            ),
            Text(
              FFLocalizations.of(context).getText(
                'xq9ubi7l' /* Lorem ipsum dolor sit amet, co... */,
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.inter(
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).secondaryText,
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    lineHeight: 1.5,
                  ),
            ),
          ]
              .divide(SizedBox(height: 14.0))
              .addToStart(SizedBox(height: 14.0))
              .addToEnd(SizedBox(height: 14.0)),
        ),
      ),
    );
  }
}
