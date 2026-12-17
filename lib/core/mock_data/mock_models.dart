import 'package:latlong2/latlong.dart';

// --- Customer Model ---
class CustomerModel {
  final String id;
  final String name;
  final String companyName;
  final String email;
  final String phone;
  final String address;
  final String city;
  final LatLng location;
  final String customerType; // Commercial, Residential, Industrial
  final String notes;

  const CustomerModel({
    required this.id,
    required this.name,
    required this.companyName,
    required this.email,
    required this.phone,
    required this.address,
    required this.city,
    required this.location,
    required this.customerType,
    required this.notes,
  });
}

// --- Technician Model ---
class TechnicianModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String role;
  final String designation;
  final String department;
  final LatLng location;
  final bool isAvailable;
  final double rating;
  final int completedJobs;

  const TechnicianModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    required this.designation,
    required this.department,
    required this.location,
    required this.isAvailable,
    required this.rating,
    required this.completedJobs,
  });
}

// --- Checklist Item ---
class ChecklistItem {
  final String id;
  final String title;
  bool isCompleted;

  ChecklistItem({
    required this.id,
    required this.title,
    this.isCompleted = false,
  });

  ChecklistItem copyWith({String? id, String? title, bool? isCompleted}) {
    return ChecklistItem(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

// --- Job Model ---
enum JobStatus { pending, inProgress, completed, overdue, unscheduled }
enum JobPriority { low, medium, high, urgent }

class JobModel {
  final String id;
  final String title;
  final String description;
  final String customerId;
  final String customerName;
  final String customerPhone;
  final String address;
  final LatLng location;
  final String technicianId;
  final String technicianName;
  final DateTime scheduledDate;
  final String scheduledTime;
  final JobStatus status;
  final JobPriority priority;
  final List<ChecklistItem> checklist;
  final String? notes;
  final double estimatedCost;
  final int estimatedDurationMinutes;

  const JobModel({
    required this.id,
    required this.title,
    required this.description,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.address,
    required this.location,
    required this.technicianId,
    required this.technicianName,
    required this.scheduledDate,
    required this.scheduledTime,
    required this.status,
    required this.priority,
    required this.checklist,
    this.notes,
    required this.estimatedCost,
    required this.estimatedDurationMinutes,
  });

  JobModel copyWith({
    String? id,
    String? title,
    String? description,
    String? customerId,
    String? customerName,
    String? customerPhone,
    String? address,
    LatLng? location,
    String? technicianId,
    String? technicianName,
    DateTime? scheduledDate,
    String? scheduledTime,
    JobStatus? status,
    JobPriority? priority,
    List<ChecklistItem>? checklist,
    String? notes,
    double? estimatedCost,
    int? estimatedDurationMinutes,
  }) {
    return JobModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      customerId: customerId ?? this.customerId,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      address: address ?? this.address,
      location: location ?? this.location,
      technicianId: technicianId ?? this.technicianId,
      technicianName: technicianName ?? this.technicianName,
      scheduledDate: scheduledDate ?? this.scheduledDate,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      checklist: checklist ?? this.checklist,
      notes: notes ?? this.notes,
      estimatedCost: estimatedCost ?? this.estimatedCost,
      estimatedDurationMinutes: estimatedDurationMinutes ?? this.estimatedDurationMinutes,
    );
  }
}

// --- Attendance Model ---
class AttendanceModel {
  final String id;
  final String date;
  final String punchInTime;
  final String? punchOutTime;
  final String locationName;
  final LatLng punchInLocation;
  final LatLng? punchOutLocation;
  final String status; // Present, Half-Day, Late
  final String workingHours;

  const AttendanceModel({
    required this.id,
    required this.date,
    required this.punchInTime,
    this.punchOutTime,
    required this.locationName,
    required this.punchInLocation,
    this.punchOutLocation,
    required this.status,
    required this.workingHours,
  });
}

// --- Material Model ---
class MaterialModel {
  final String id;
  final String name;
  final String sku;
  final String category;
  final double unitPrice;
  final int stockQuantity;
  final String unit;
  int quantityUsed;

  MaterialModel({
    required this.id,
    required this.name,
    required this.sku,
    required this.category,
    required this.unitPrice,
    required this.stockQuantity,
    required this.unit,
    this.quantityUsed = 0,
  });

  MaterialModel copyWith({
    String? id,
    String? name,
    String? sku,
    String? category,
    double? unitPrice,
    int? stockQuantity,
    String? unit,
    int? quantityUsed,
  }) {
    return MaterialModel(
      id: id ?? this.id,
      name: name ?? this.name,
      sku: sku ?? this.sku,
      category: category ?? this.category,
      unitPrice: unitPrice ?? this.unitPrice,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      unit: unit ?? this.unit,
      quantityUsed: quantityUsed ?? this.quantityUsed,
    );
  }
}

// --- Expense Model ---
class ExpenseModel {
  final String id;
  final String title;
  final String category; // Fuel, Travel, Parking, Tolls, Food, Materials
  final double amount;
  final DateTime date;
  final String? jobId;
  final String? customerName;
  final String status; // Approved, Pending, Rejected
  final String notes;

  const ExpenseModel({
    required this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
    this.jobId,
    this.customerName,
    required this.status,
    required this.notes,
  });
}

// --- Route Stop Model ---
class RouteStopModel {
  final int stopNumber;
  final String jobId;
  final String customerName;
  final String address;
  final LatLng location;
  final String estimatedArrival;
  final String estimatedDuration;
  final double distanceKm;
  final bool isCompleted;

  const RouteStopModel({
    required this.stopNumber,
    required this.jobId,
    required this.customerName,
    required this.address,
    required this.location,
    required this.estimatedArrival,
    required this.estimatedDuration,
    required this.distanceKm,
    this.isCompleted = false,
  });

  RouteStopModel copyWith({
    int? stopNumber,
    String? jobId,
    String? customerName,
    String? address,
    LatLng? location,
    String? estimatedArrival,
    String? estimatedDuration,
    double? distanceKm,
    bool? isCompleted,
  }) {
    return RouteStopModel(
      stopNumber: stopNumber ?? this.stopNumber,
      jobId: jobId ?? this.jobId,
      customerName: customerName ?? this.customerName,
      address: address ?? this.address,
      location: location ?? this.location,
      estimatedArrival: estimatedArrival ?? this.estimatedArrival,
      estimatedDuration: estimatedDuration ?? this.estimatedDuration,
      distanceKm: distanceKm ?? this.distanceKm,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

// --- Notification Model ---
class NotificationModel {
  final String id;
  final String title;
  final String message;
  final DateTime timestamp;
  final String type; // job, alert, attendance, expense
  bool isRead;

  NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.timestamp,
    required this.type,
    this.isRead = false,
  });
}
