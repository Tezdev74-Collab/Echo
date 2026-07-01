import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'bulle8_model.dart';
export 'bulle8_model.dart';

/// Crée une page sombre,moderne et preniu ou l'utilisateur qui veut envoyer
/// un vocal peut choisir une bulle de mesage laissé par un autre utilisateur.
///
/// La page doit contenir un titre " Choisis un message" un sous titre "
/// Sélectionne une bulle et réponds avec ton vocal " puis plusieurs bulles
/// élégantes avec de courts messages inspirants ou bien éxprimés. Chaque
/// bulle doit etre cliquables et sélectionable. Quand une bulle est
/// sélectionée, elle doit etre légerement mise en valeur. En bas ajoute un
/// bouton, " Continuer" pour passer a l'enregistrement du vocal. Garde le
/// meme style visuel sombre,propre,doux et cohérent ave le reste de
/// l"aplication Conserve exactement cette page et son style actuel, mais
/// supprime tout les textes fictifs ainsie que les photos visibles et les
/// horraires ; Garde uniquement la structure visuele avec plusieurs bulles
/// vides,pretes a acceuillir de vrais donnée plus tard. Le design doit rester
/// sobre , propre et moderne et cohérent avec l'aplication Conserve cette
/// page et son style actuel, mais retire les lignes grises internes et les
/// faux éléments de chargements dans les bulles . Les bulles doivent etre
/// réellement vides , propres et sobres , sans donner l'impression d'un
/// chargement ; Garde uniquement la structure des cartes , avec un design
/// sombre prenium et minimaliste Consrve exactement cette page et son style
/// actuel. Ajoute un bouton principal en bas de la page " Envoyer un vocal"
/// Ce bouton bouton doit etre bien visibles , élégant cohérent avec le design
/// sombre et placé au dessus de la marge basse ; Ajoute aussi un bouton
/// retour en haut a gauche de l'ecran, simple et disret , avec une fleche
/// vers la gauche. Garde l'ensemble propre,moderne,prenium et cohérent avec
/// l'aplication
class Bulle8Widget extends StatefulWidget {
  const Bulle8Widget({super.key});

  static String routeName = 'bulle8';
  static String routePath = '/bulle8';

  @override
  State<Bulle8Widget> createState() => _Bulle8WidgetState();
}

class _Bulle8WidgetState extends State<Bulle8Widget> {
  late Bulle8Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Bulle8Model());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<VocalRequestsRecord>>(
      stream: queryVocalRequestsRecord(
        queryBuilder: (vocalRequestsRecord) => vocalRequestsRecord
            .where(
              'isActive',
              isEqualTo: true,
            )
            .orderBy('createAt', descending: true),
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: Color(0xFF0D0D0D),
            body: Center(
              child: SizedBox(
                width: 50.0,
                height: 50.0,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    FlutterFlowTheme.of(context).primary,
                  ),
                ),
              ),
            ),
          );
        }
        List<VocalRequestsRecord> bulle8VocalRequestsRecordList =
            snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: Color(0xFF0D0D0D),
            body: SafeArea(
              top: true,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Align(
                              alignment: AlignmentDirectional(-1.0, -1.0),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    20.0, 0.0, 0.0, 0.0),
                                child: FlutterFlowIconButton(
                                  borderRadius: 8.0,
                                  buttonSize: 37.9,
                                  fillColor: Color(0xFF0B0B0B),
                                  icon: Icon(
                                    Icons.arrow_back,
                                    color: FlutterFlowTheme.of(context).info,
                                    size: 24.0,
                                  ),
                                  onPressed: () async {
                                    context.pushNamed(MurWidget.routeName);
                                  },
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  24.0, 0.0, 2.0, 0.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    'Choisis un message',
                                    style: FlutterFlowTheme.of(context)
                                        .headlineMedium
                                        .override(
                                          font: GoogleFonts.interTight(
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .headlineMedium
                                                    .fontStyle,
                                          ),
                                          color: Colors.white,
                                          fontSize: 24.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .headlineMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                  Text(
                                    'Sélectionne une bulle et réponds avec ton vocal',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight: FontWeight.normal,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF888888),
                                          fontSize: 14.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.normal,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                          lineHeight: 1.5,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            StreamBuilder<List<VocalRequestsRecord>>(
                              stream: queryVocalRequestsRecord(
                                queryBuilder: (vocalRequestsRecord) =>
                                    vocalRequestsRecord
                                        .where(
                                          'isActive',
                                          isEqualTo: true,
                                        )
                                        .orderBy('createAt', descending: true),
                                limit: 10,
                              ),
                              builder: (context, snapshot) {
                                // Customize what your widget looks like when it's loading.
                                if (!snapshot.hasData) {
                                  return Center(
                                    child: SizedBox(
                                      width: 50.0,
                                      height: 50.0,
                                      child: CircularProgressIndicator(
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                          FlutterFlowTheme.of(context).primary,
                                        ),
                                      ),
                                    ),
                                  );
                                }
                                List<VocalRequestsRecord>
                                    listViewVocalRequestsRecordList =
                                    snapshot.data!;

                                return ListView.builder(
                                  padding: EdgeInsets.zero,
                                  shrinkWrap: true,
                                  scrollDirection: Axis.vertical,
                                  itemCount:
                                      listViewVocalRequestsRecordList.length,
                                  itemBuilder: (context, listViewIndex) {
                                    final listViewVocalRequestsRecord =
                                        listViewVocalRequestsRecordList[
                                            listViewIndex];
                                    return Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 12.0, 16.0, 12.0),
                                      child: StreamBuilder<UsersRecord>(
                                        stream: UsersRecord.getDocument(
                                            listViewVocalRequestsRecord
                                                .userRef!),
                                        builder: (context, snapshot) {
                                          // Customize what your widget looks like when it's loading.
                                          if (!snapshot.hasData) {
                                            return Center(
                                              child: SizedBox(
                                                width: 50.0,
                                                height: 50.0,
                                                child:
                                                    CircularProgressIndicator(
                                                  valueColor:
                                                      AlwaysStoppedAnimation<
                                                          Color>(
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                  ),
                                                ),
                                              ),
                                            );
                                          }

                                          final containerUsersRecord =
                                              snapshot.data!;

                                          return InkWell(
                                            splashColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            onTap: () async {
                                              context.pushNamed(
                                                EnvoyervocalWidget.routeName,
                                                queryParameters: {
                                                  'selectedRequest':
                                                      serializeParam(
                                                    listViewVocalRequestsRecord
                                                        .reference,
                                                    ParamType.DocumentReference,
                                                  ),
                                                  'photoUrl': serializeParam(
                                                    '',
                                                    ParamType.String,
                                                  ),
                                                  'receiverRef': serializeParam(
                                                    listViewVocalRequestsRecord
                                                        .userRef,
                                                    ParamType.DocumentReference,
                                                  ),
                                                }.withoutNulls,
                                              );
                                            },
                                            child: Container(
                                              width: double.infinity,
                                              height: 96.89,
                                              decoration: BoxDecoration(
                                                color: Color(0xFF1A1A1A),
                                                boxShadow: [
                                                  BoxShadow(
                                                    blurRadius: 12.0,
                                                    color: Color(0x1AFFFFFF),
                                                    offset: Offset(
                                                      0.0,
                                                      2.0,
                                                    ),
                                                  )
                                                ],
                                                borderRadius:
                                                    BorderRadius.circular(20.0),
                                                border: Border.all(
                                                  color: Color(0xFF2A2A2A),
                                                  width: 1.0,
                                                ),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  StreamBuilder<UsersRecord>(
                                                    stream: UsersRecord.getDocument(
                                                        listViewVocalRequestsRecord
                                                            .userRef!),
                                                    builder:
                                                        (context, snapshot) {
                                                      // Customize what your widget looks like when it's loading.
                                                      if (!snapshot.hasData) {
                                                        return Center(
                                                          child: SizedBox(
                                                            width: 50.0,
                                                            height: 50.0,
                                                            child:
                                                                CircularProgressIndicator(
                                                              valueColor:
                                                                  AlwaysStoppedAnimation<
                                                                      Color>(
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .primary,
                                                              ),
                                                            ),
                                                          ),
                                                        );
                                                      }

                                                      final circleImageUsersRecord =
                                                          snapshot.data!;

                                                      return Container(
                                                        width: 54.0,
                                                        height: 54.0,
                                                        clipBehavior:
                                                            Clip.antiAlias,
                                                        decoration:
                                                            BoxDecoration(
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                        child: Image.network(
                                                          listViewVocalRequestsRecord
                                                              .userPhotoUrl,
                                                          fit: BoxFit.cover,
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                  Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            -1.0, -1.0),
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  18.0,
                                                                  0.0,
                                                                  10.0),
                                                      child: Text(
                                                        listViewVocalRequestsRecord
                                                            .message,
                                                        textAlign:
                                                            TextAlign.start,
                                                        maxLines: 3,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .interTight(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Color(
                                                                      0xFFFEFEFE),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ),
                                                  ),
                                                  if (listViewVocalRequestsRecord
                                                          .userRef ==
                                                      currentUserReference)
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  170.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: InkWell(
                                                        splashColor:
                                                            Colors.transparent,
                                                        focusColor:
                                                            Colors.transparent,
                                                        hoverColor:
                                                            Colors.transparent,
                                                        highlightColor:
                                                            Colors.transparent,
                                                        onTap: () async {
                                                          await listViewVocalRequestsRecord
                                                              .reference
                                                              .delete();
                                                        },
                                                        child: Icon(
                                                          Icons.delete_outline,
                                                          color: Colors.white,
                                                          size: 24.0,
                                                        ),
                                                      ),
                                                    ),
                                                ].divide(SizedBox(width: 12.0)),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
