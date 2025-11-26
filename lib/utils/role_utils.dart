// lib/utils/role_utils.dart

// Constantes de rôles
const String roleDemandeur = 'demandeur';
const String roleAgent = 'agent';
const String roleResponsable = 'responsable';

/// Normalise le rôle : minuscules, trim, et compat avec l'ancien "etudiant"
String? normalizeRole(String? rawRole) {
  if (rawRole == null) return null;
  final r = rawRole.toLowerCase().trim();
  if (r == 'etudiant') return roleDemandeur; // ancien nom -> nouveau
  return r;
}

/// Retourne le nom de la collection Firestore en fonction du rôle
String? collectionForRole(String? role) {
  final r = normalizeRole(role);
  switch (r) {
    case roleDemandeur:
      return 'demandeurs';
    case roleAgent:
      return 'agents';
    case roleResponsable:
      return 'responsables';
    default:
      return null;
  }
}

/// Retourne la route d'accueil en fonction du rôle
/// (doit être cohérent avec ce que tu as dans main.dart)
String? homeRouteForRole(String? role) {
  final r = normalizeRole(role);
  switch (r) {
    case roleDemandeur:
      return '/demande_options';
    case roleAgent:
      // garde la même orthographe que ta route dans main.dart
      return '/cunsulter_les_demandes';
    case roleResponsable:
      return '/consulter_les_rendezvous';
    default:
      return null;
  }
}
