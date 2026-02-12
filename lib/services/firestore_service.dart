import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/visit_model.dart';
import '../models/user_model.dart';
import '../core/constants/app_constants.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ==================== VISITS ====================

  /// Create new visitor entry (USED BY GUARD)
  Future<String> createVisit({
    required String visitorName,
    required String visitorPhone,
    required String flatNumber,
    required String wing,
    required String purpose,
    required String guardId,
    required String guardName,
    String? visitorPhoto,
  }) async {
    try {
      final docRef = await _firestore.collection('visits').add({
        'visitorName': visitorName,
        'visitorPhone': visitorPhone,
        'flatNumber': flatNumber,
        'wing': wing,
        'purpose': purpose,
        'visitorPhoto': visitorPhoto,
        'status': AppConstants.statusPending,
        'guardId': guardId,
        'guardName': guardName,
        'residentId': null,
        'residentName': null,
        'createdAt': FieldValue.serverTimestamp(),
        'approvedAt': null,
        'rejectedAt': null,
        'checkinTime': null,
        'checkoutTime': null,
        'rejectionReason': null,
        'approvalComment': null,
      });

      await docRef.update({'id': docRef.id});
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to create visit: $e');
    }
  }

  /// Pending visits (GUARD dashboard)
  Stream<List<VisitModel>> getPendingVisits() {
    return _firestore
        .collection('visits')
        .where('status', isEqualTo: AppConstants.statusPending)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((s) => s.docs.map((d) => VisitModel.fromMap(d.data())).toList());
  }

  /// Pending approvals (RESIDENT)
  Stream<List<VisitModel>> getPendingApprovalsForFlat(
      String flatNumber, String wing) {
    return _firestore
        .collection('visits')
        .where('flatNumber', isEqualTo: flatNumber)
        .where('wing', isEqualTo: wing)
        .where('status', isEqualTo: AppConstants.statusPending)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((s) => s.docs.map((d) => VisitModel.fromMap(d.data())).toList());
  }

  /// Approve visit (RESIDENT)
  Future<void> approveVisit({
    required String visitId,
    required String residentId,
    required String residentName,
    String? comment,
  }) async {
    await _firestore.collection('visits').doc(visitId).update({
      'status': AppConstants.statusApproved,
      'residentId': residentId,
      'residentName': residentName,
      'approvedAt': FieldValue.serverTimestamp(),
      'approvalComment': comment,
    });
  }

  /// Reject visit (RESIDENT)
  Future<void> rejectVisit({
    required String visitId,
    required String residentId,
    required String residentName,
    String? reason,
  }) async {
    await _firestore.collection('visits').doc(visitId).update({
      'status': AppConstants.statusRejected,
      'residentId': residentId,
      'residentName': residentName,
      'rejectedAt': FieldValue.serverTimestamp(),
      'rejectionReason': reason,
    });
  }

  /// Check-in visitor (GUARD)
  Future<void> checkInVisitor(String visitId) async {
    await _firestore.collection('visits').doc(visitId).update({
      'status': AppConstants.statusCheckedIn,
      'checkinTime': FieldValue.serverTimestamp(),
    });
  }

  /// Check-out visitor (GUARD)
  Future<void> checkOutVisitor(String visitId) async {
    await _firestore.collection('visits').doc(visitId).update({
      'status': AppConstants.statusCheckedOut,
      'checkoutTime': FieldValue.serverTimestamp(),
    });
  }

  /// Approved visitors
  Stream<List<VisitModel>> getApprovedVisits() {
    return _firestore
        .collection('visits')
        .where('status', isEqualTo: AppConstants.statusApproved)
        .orderBy('approvedAt', descending: true)
        .snapshots()
        .map((s) => s.docs.map((d) => VisitModel.fromMap(d.data())).toList());
  }

  /// Checked-in visitors
  Stream<List<VisitModel>> getCheckedInVisits() {
    return _firestore
        .collection('visits')
        .where('status', isEqualTo: AppConstants.statusCheckedIn)
        .orderBy('checkinTime', descending: true)
        .snapshots()
        .map((s) => s.docs.map((d) => VisitModel.fromMap(d.data())).toList());
  }

  // ==================== USERS ====================

  Stream<List<UserModel>> getAllUsers() {
    return _firestore
        .collection('users')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((s) => s.docs.map((d) => UserModel.fromMap(d.data())).toList());
  }

  Stream<List<UserModel>> getUsersByRole(String role) {
    return _firestore
        .collection('users')
        .where('role', isEqualTo: role)
        .snapshots()
        .map((s) => s.docs.map((d) => UserModel.fromMap(d.data())).toList());
  }

  Future<void> updateUserStatus(String userId, bool isActive) async {
    await _firestore.collection('users').doc(userId).update({
      'isActive': isActive,
    });
  }

  // ==================== DASHBOARD STATS ====================

  Future<int> getTodayVisitCount() async {
    final today = DateTime.now();
    final start = DateTime(today.year, today.month, today.day);

    final snap = await _firestore
        .collection('visits')
        .where('createdAt', isGreaterThanOrEqualTo: start)
        .get();

    return snap.docs.length;
  }

  Future<int> getPendingCount() async {
    final snap = await _firestore
        .collection('visits')
        .where('status', isEqualTo: AppConstants.statusPending)
        .get();
    return snap.docs.length;
  }

  Future<int> getCurrentlyInsideCount() async {
    final snap = await _firestore
        .collection('visits')
        .where('status', isEqualTo: AppConstants.statusCheckedIn)
        .get();
    return snap.docs.length;
  }
}
