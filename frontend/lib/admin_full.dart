import 'package:flutter/material.dart';
import 'package:tourvia_backend_client/tourvia_backend_client.dart' as tv;

import 'backend_service.dart';

const _adminPurple = Color(0xFF6C32E8);

void _showAdminError(BuildContext context, Object error) {
  if (!context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(error.toString().replaceFirst('Exception: ', '')),
    ),
  );
}

class _AdminMetric extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _AdminMetric(this.label, this.value, this.icon);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: _adminPurple, size: 30),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// DASHBOARD
// -----------------------------------------------------------------------------

class FullAdminPage extends StatefulWidget {
  const FullAdminPage({super.key});

  @override
  State<FullAdminPage> createState() => _FullAdminPageState();
}

class _FullAdminPageState extends State<FullAdminPage> {
  bool loading = true;
  Map<String, int> stats = {};
  double revenue = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final newStats = await BackendService.client.admin.getDashboardStats();
      final newRevenue = await BackendService.client.admin.getTotalRevenue();
      if (!mounted) return;
      setState(() {
        stats = newStats;
        revenue = newRevenue;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => loading = false);
      _showAdminError(context, e);
    }
  }

  void _open(Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    ).then((_) => _load());
  }

  @override
  Widget build(BuildContext context) {
    final modules = <(String, IconData, Widget)>[
      ('Users', Icons.people_outline, const AdminUsersPage()),
      ('Packages', Icons.map_outlined, const AdminPackagesPage()),
      ('Bookings', Icons.book_online_outlined, const AdminBookingsPage()),
      ('Vendors', Icons.handshake_outlined, const AdminVendorsPage()),
      ('Content', Icons.campaign_outlined, const AdminContentPage()),
      ('Reports', Icons.analytics_outlined, const AdminReportsPage()),
      ('Reviews', Icons.rate_review_outlined, const AdminReviewsPage()),
      ('Refunds', Icons.currency_exchange, const AdminRefundsPage()),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Panel'),
        actions: [
          IconButton(
            onPressed: _load,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(18),
              children: [
                const Text(
                  'Dashboard',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 14),
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.35,
                  children: [
                    _AdminMetric(
                      'Users',
                      '${stats['users'] ?? 0}',
                      Icons.people_outline,
                    ),
                    _AdminMetric(
                      'Bookings',
                      '${stats['bookings'] ?? 0}',
                      Icons.book_online_outlined,
                    ),
                    _AdminMetric(
                      'Packages',
                      '${stats['tours'] ?? 0}',
                      Icons.map_outlined,
                    ),
                    _AdminMetric(
                      'Paid Revenue',
                      '₹${revenue.toStringAsFixed(0)}',
                      Icons.currency_rupee,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const Text(
                  'Management',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 12),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: modules.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.4,
                  ),
                  itemBuilder: (context, index) {
                    final item = modules[index];
                    return Card(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () => _open(item.$3),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              item.$2,
                              color: _adminPurple,
                              size: 34,
                            ),
                            const SizedBox(height: 9),
                            Text(
                              item.$1,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
    );
  }
}

// -----------------------------------------------------------------------------
// USERS
// -----------------------------------------------------------------------------

class AdminUsersPage extends StatefulWidget {
  const AdminUsersPage({super.key});

  @override
  State<AdminUsersPage> createState() => _AdminUsersPageState();
}

class _AdminUsersPageState extends State<AdminUsersPage> {
  List<tv.UserProfile> users = [];
  bool loading = true;
  String query = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final data = await BackendService.client.admin.getAllUsers();
      if (!mounted) return;
      setState(() {
        users = data;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => loading = false);
      _showAdminError(context, e);
    }
  }

  Future<void> _toggleBlocked(tv.UserProfile user) async {
    try {
      await BackendService.client.admin.setUserBlocked(
        user.userId,
        !(user.blocked ?? false),
      );
      await _load();
    } catch (e) {
      if (mounted) _showAdminError(context, e);
    }
  }

  Future<void> _showHistory(tv.UserProfile user) async {
    try {
      final bookings =
          await BackendService.client.admin.getUserBookings(user.userId);
      if (!mounted) return;

      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        builder: (sheetContext) {
          return SafeArea(
            child: SizedBox(
              height: MediaQuery.of(sheetContext).size.height * .72,
              child: bookings.isEmpty
                  ? const Center(child: Text('No bookings for this user'))
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: bookings.length,
                      itemBuilder: (_, index) {
                        final booking = bookings[index];
                        return Card(
                          child: ListTile(
                            title: Text(booking.tourTitle),
                            subtitle: Text(
                              '${booking.status}\n'
                              '${booking.bookingDate.toLocal().toString().split(' ').first}',
                            ),
                            isThreeLine: true,
                            trailing: Text(
                              '₹${booking.totalAmount.toStringAsFixed(0)}',
                            ),
                          ),
                        );
                      },
                    ),
            ),
          );
        },
      );
    } catch (e) {
      if (mounted) _showAdminError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = users.where((user) {
      final q = query.trim().toLowerCase();
      return q.isEmpty ||
          user.fullName.toLowerCase().contains(q) ||
          user.email.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('User Management')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  TextField(
                    onChanged: (value) => setState(() => query = value),
                    decoration: const InputDecoration(
                      hintText: 'Search users...',
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),
                  const SizedBox(height: 14),
                  ...filtered.map((user) {
                    final blocked = user.blocked ?? false;
                    return Card(
                      child: ListTile(
                        onTap: () => _showHistory(user),
                        leading: CircleAvatar(
                          child: Text(
                            user.fullName.isEmpty
                                ? '?'
                                : user.fullName[0].toUpperCase(),
                          ),
                        ),
                        title: Text(user.fullName),
                        subtitle: Text(
                          '${user.email}\n'
                          'Role: ${user.role} • ${blocked ? 'Blocked' : 'Active'}',
                        ),
                        isThreeLine: true,
                        trailing: TextButton(
                          onPressed: user.role.toLowerCase() == 'admin'
                              ? null
                              : () => _toggleBlocked(user),
                          child: Text(blocked ? 'Unblock' : 'Block'),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
    );
  }
}

// -----------------------------------------------------------------------------
// PACKAGES / DESTINATIONS / SLOTS
// -----------------------------------------------------------------------------

class AdminPackagesPage extends StatefulWidget {
  const AdminPackagesPage({super.key});

  @override
  State<AdminPackagesPage> createState() => _AdminPackagesPageState();
}

class _AdminPackagesPageState extends State<AdminPackagesPage> {
  List<tv.Tour> tours = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final data = await BackendService.client.admin.getAllToursForAdmin();
      if (!mounted) return;
      setState(() {
        tours = data;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => loading = false);
      _showAdminError(context, e);
    }
  }

  Future<void> _edit([tv.Tour? tour]) async {
    final title = TextEditingController(text: tour?.title ?? '');
    final location = TextEditingController(text: tour?.location ?? '');
    final description = TextEditingController(text: tour?.description ?? '');
    final price = TextEditingController(
      text: tour == null ? '' : tour.price.toString(),
    );
    final image = TextEditingController(text: tour?.imageUrl ?? '');
    final category = TextEditingController(text: tour?.category ?? '');
    final duration = TextEditingController(text: tour?.duration ?? '');
    var available = tour?.available ?? true;

    final save = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setLocal) {
            return AlertDialog(
              title: Text(tour == null ? 'Add Package' : 'Edit Package'),
              content: SizedBox(
                width: 430,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      TextField(
                        controller: title,
                        decoration: const InputDecoration(labelText: 'Title'),
                      ),
                      TextField(
                        controller: location,
                        decoration:
                            const InputDecoration(labelText: 'Location'),
                      ),
                      TextField(
                        controller: description,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Itinerary / Description',
                        ),
                      ),
                      TextField(
                        controller: price,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Price'),
                      ),
                      TextField(
                        controller: category,
                        decoration:
                            const InputDecoration(labelText: 'Category'),
                      ),
                      TextField(
                        controller: duration,
                        decoration:
                            const InputDecoration(labelText: 'Duration'),
                      ),
                      TextField(
                        controller: image,
                        decoration: const InputDecoration(
                          labelText: 'Image URL / path',
                        ),
                      ),
                      SwitchListTile(
                        value: available,
                        onChanged: (value) => setLocal(() => available = value),
                        title: const Text('Available'),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext, false),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () => Navigator.pop(dialogContext, true),
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );

    if (save != true) return;

    try {
      if (tour == null) {
        await BackendService.client.admin.createTour(
          tv.Tour(
            title: title.text.trim(),
            location: location.text.trim(),
            description: description.text.trim(),
            price: double.tryParse(price.text.trim()) ?? 0,
            imageUrl: image.text.trim().isEmpty ? null : image.text.trim(),
            category: category.text.trim(),
            duration: duration.text.trim(),
            available: available,
          ),
        );
      } else {
        tour.title = title.text.trim();
        tour.location = location.text.trim();
        tour.description = description.text.trim();
        tour.price = double.tryParse(price.text.trim()) ?? tour.price;
        tour.imageUrl = image.text.trim().isEmpty ? null : image.text.trim();
        tour.category = category.text.trim();
        tour.duration = duration.text.trim();
        tour.available = available;
        await BackendService.client.admin.updateTour(tour);
      }
      await _load();
    } catch (e) {
      if (mounted) _showAdminError(context, e);
    }
  }

  Future<void> _delete(tv.Tour tour) async {
    final id = tour.id;
    if (id == null) return;

    final yes = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete package?'),
        content: Text(tour.title),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (yes != true) return;

    try {
      await BackendService.client.admin.deleteTour(id);
      await _load();
    } catch (e) {
      if (mounted) _showAdminError(context, e);
    }
  }

  void _openSlots(tv.Tour tour) {
    if (tour.id == null) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AdminTourSlotsPage(tour: tour),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Packages / Destinations'),
        actions: [
          IconButton(
            onPressed: () => _edit(),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: tours.length,
                itemBuilder: (_, index) {
                  final tour = tours[index];
                  return Card(
                    child: ListTile(
                      title: Text(tour.title),
                      subtitle: Text(
                        '${tour.location} • ${tour.category}\n'
                        '${tour.duration} • '
                        '${tour.available ? 'Available' : 'Unavailable'}',
                      ),
                      isThreeLine: true,
                      trailing: PopupMenuButton<String>(
                        onSelected: (value) {
                          if (value == 'edit') _edit(tour);
                          if (value == 'slots') _openSlots(tour);
                          if (value == 'delete') _delete(tour);
                        },
                        itemBuilder: (_) => const [
                          PopupMenuItem(
                            value: 'edit',
                            child: Text('Edit'),
                          ),
                          PopupMenuItem(
                            value: 'slots',
                            child: Text('Slots / Dates'),
                          ),
                          PopupMenuItem(
                            value: 'delete',
                            child: Text('Delete'),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}

class AdminTourSlotsPage extends StatefulWidget {
  final tv.Tour tour;

  const AdminTourSlotsPage({
    super.key,
    required this.tour,
  });

  @override
  State<AdminTourSlotsPage> createState() => _AdminTourSlotsPageState();
}

class _AdminTourSlotsPageState extends State<AdminTourSlotsPage> {
  List<tv.TourSlot> slots = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final tourId = widget.tour.id;
    if (tourId == null) return;
    try {
      final data = await BackendService.client.admin.getTourSlots(tourId);
      if (!mounted) return;
      setState(() {
        slots = data;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => loading = false);
      _showAdminError(context, e);
    }
  }

  Future<void> _add() async {
    final tourId = widget.tour.id;
    if (tourId == null) return;

    final date = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      initialDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 730)),
    );
    if (date == null || !mounted) return;

    final controller = TextEditingController(text: '10');
    final save = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Available slots'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Slots'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    if (save != true) return;

    try {
      await BackendService.client.admin.createTourSlot(
        tourId,
        date,
        int.tryParse(controller.text.trim()) ?? 0,
      );
      await _load();
    } catch (e) {
      if (mounted) _showAdminError(context, e);
    }
  }

  Future<void> _delete(tv.TourSlot slot) async {
    if (slot.id == null) return;
    try {
      await BackendService.client.admin.deleteTourSlot(slot.id!);
      await _load();
    } catch (e) {
      if (mounted) _showAdminError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.tour.title} Slots'),
        actions: [
          IconButton(
            onPressed: _add,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: slots.length,
              itemBuilder: (_, index) {
                final slot = slots[index];
                return Card(
                  child: ListTile(
                    title: Text(
                      slot.date.toLocal().toString().split(' ').first,
                    ),
                    subtitle: Text(
                      '${slot.slots} slots • '
                      '${slot.active ? 'Active' : 'Inactive'}',
                    ),
                    trailing: IconButton(
                      onPressed: () => _delete(slot),
                      icon: const Icon(Icons.delete_outline),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

// -----------------------------------------------------------------------------
// BOOKINGS / REFUNDS
// -----------------------------------------------------------------------------

class AdminBookingsPage extends StatefulWidget {
  const AdminBookingsPage({super.key});

  @override
  State<AdminBookingsPage> createState() => _AdminBookingsPageState();
}

class _AdminBookingsPageState extends State<AdminBookingsPage> {
  List<tv.Booking> bookings = [];
  bool loading = true;
  String filter = 'All';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final data = await BackendService.client.admin.getAllBookings();
      if (!mounted) return;
      setState(() {
        bookings = data;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => loading = false);
      _showAdminError(context, e);
    }
  }

  Future<void> _setStatus(tv.Booking booking, String status) async {
    if (booking.id == null) return;
    try {
      await BackendService.client.admin.updateBookingStatus(
        booking.id!,
        status,
        booking.paymentStatus,
      );
      await _load();
    } catch (e) {
      if (mounted) _showAdminError(context, e);
    }
  }

  Future<void> _createRefund(tv.Booking booking) async {
    if (booking.id == null) return;

    final reason = TextEditingController();
    final create = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Refund Request'),
        content: TextField(
          controller: reason,
          decoration: const InputDecoration(labelText: 'Reason'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Create'),
          ),
        ],
      ),
    );
    if (create != true) return;

    try {
      await BackendService.client.admin.createRefundRequest(
        booking.id!,
        reason.text.trim().isEmpty ? null : reason.text.trim(),
      );
      await _load();
    } catch (e) {
      if (mounted) _showAdminError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final visible = filter == 'All'
        ? bookings
        : bookings
            .where(
              (booking) =>
                  booking.status.toLowerCase().contains(filter.toLowerCase()),
            )
            .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Booking Management')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.all(12),
                  child: SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(value: 'All', label: Text('All')),
                      ButtonSegment(
                        value: 'Pending',
                        label: Text('Pending'),
                      ),
                      ButtonSegment(
                        value: 'Confirmed',
                        label: Text('Confirmed'),
                      ),
                      ButtonSegment(
                        value: 'Cancelled',
                        label: Text('Cancelled'),
                      ),
                    ],
                    selected: {filter},
                    onSelectionChanged: (value) {
                      setState(() => filter = value.first);
                    },
                  ),
                ),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: _load,
                    child: ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: visible.length,
                      itemBuilder: (_, index) {
                        final booking = visible[index];
                        return Card(
                          child: ListTile(
                            title: Text(booking.tourTitle),
                            subtitle: Text(
                              '${booking.travellerName}\n'
                              'Status: ${booking.status} • '
                              'Payment: ${booking.paymentStatus}',
                            ),
                            isThreeLine: true,
                            trailing: PopupMenuButton<String>(
                              onSelected: (value) {
                                if (value == 'approve') {
                                  _setStatus(booking, 'Confirmed');
                                }
                                if (value == 'reject') {
                                  _setStatus(booking, 'Cancelled');
                                }
                                if (value == 'refund') {
                                  _createRefund(booking);
                                }
                              },
                              itemBuilder: (_) => const [
                                PopupMenuItem(
                                  value: 'approve',
                                  child: Text('Approve'),
                                ),
                                PopupMenuItem(
                                  value: 'reject',
                                  child: Text('Reject'),
                                ),
                                PopupMenuItem(
                                  value: 'refund',
                                  child: Text('Refund'),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

class AdminRefundsPage extends StatefulWidget {
  const AdminRefundsPage({super.key});

  @override
  State<AdminRefundsPage> createState() => _AdminRefundsPageState();
}

class _AdminRefundsPageState extends State<AdminRefundsPage> {
  List<tv.RefundRequest> refunds = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final data = await BackendService.client.admin.getRefundRequests();
      if (!mounted) return;
      setState(() {
        refunds = data;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => loading = false);
      _showAdminError(context, e);
    }
  }

  Future<void> _process(tv.RefundRequest refund) async {
    if (refund.id == null) return;

    final gateway = TextEditingController(
      text: refund.gatewayRefundId ?? '',
    );
    final save = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Mark Refund Processed'),
        content: TextField(
          controller: gateway,
          decoration: const InputDecoration(
            labelText: 'Gateway refund ID (optional)',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Processed'),
          ),
        ],
      ),
    );
    if (save != true) return;

    try {
      await BackendService.client.admin.updateRefundStatus(
        refund.id!,
        'Processed',
        gateway.text.trim().isEmpty ? null : gateway.text.trim(),
      );
      await _load();
    } catch (e) {
      if (mounted) _showAdminError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Refund Processing')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: refunds.length,
                itemBuilder: (_, index) {
                  final refund = refunds[index];
                  return Card(
                    child: ListTile(
                      title: Text(
                        'Booking #${refund.bookingId} • '
                        '₹${refund.amount.toStringAsFixed(0)}',
                      ),
                      subtitle: Text(
                        '${refund.status}'
                        '${refund.reason == null ? '' : '\n${refund.reason}'}',
                      ),
                      isThreeLine: refund.reason != null,
                      trailing: refund.status == 'Processed'
                          ? const Icon(
                              Icons.check_circle,
                              color: Colors.green,
                            )
                          : FilledButton(
                              onPressed: () => _process(refund),
                              child: const Text('Process'),
                            ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}

// -----------------------------------------------------------------------------
// VENDORS
// -----------------------------------------------------------------------------

class AdminVendorsPage extends StatefulWidget {
  const AdminVendorsPage({super.key});

  @override
  State<AdminVendorsPage> createState() => _AdminVendorsPageState();
}

class _AdminVendorsPageState extends State<AdminVendorsPage> {
  List<tv.Vendor> vendors = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final data = await BackendService.client.admin.getVendors();
      if (!mounted) return;
      setState(() {
        vendors = data;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => loading = false);
      _showAdminError(context, e);
    }
  }

  Future<void> _edit([tv.Vendor? vendor]) async {
    final name = TextEditingController(text: vendor?.name ?? '');
    final type = TextEditingController(text: vendor?.type ?? 'Hotel');
    final contact = TextEditingController(text: vendor?.contactName ?? '');
    final phone = TextEditingController(text: vendor?.phone ?? '');
    final email = TextEditingController(text: vendor?.email ?? '');
    final commission = TextEditingController(
      text: vendor == null ? '10' : vendor.commissionPercent.toString(),
    );

    final save = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(vendor == null ? 'Add Vendor' : 'Edit Vendor'),
        content: SizedBox(
          width: 420,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: name,
                  decoration: const InputDecoration(labelText: 'Business name'),
                ),
                TextField(
                  controller: type,
                  decoration: const InputDecoration(
                    labelText: 'Type: Hotel / Cab',
                  ),
                ),
                TextField(
                  controller: contact,
                  decoration:
                      const InputDecoration(labelText: 'Contact person'),
                ),
                TextField(
                  controller: phone,
                  decoration: const InputDecoration(labelText: 'Phone'),
                ),
                TextField(
                  controller: email,
                  decoration: const InputDecoration(labelText: 'Email'),
                ),
                TextField(
                  controller: commission,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Commission %'),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (save != true) return;

    try {
      if (vendor == null) {
        await BackendService.client.admin.createVendor(
          name.text.trim(),
          type.text.trim(),
          contact.text.trim(),
          phone.text.trim(),
          email.text.trim().isEmpty ? null : email.text.trim(),
          double.tryParse(commission.text.trim()) ?? 0,
        );
      } else {
        vendor.name = name.text.trim();
        vendor.type = type.text.trim();
        vendor.contactName = contact.text.trim();
        vendor.phone = phone.text.trim();
        vendor.email = email.text.trim().isEmpty ? null : email.text.trim();
        vendor.commissionPercent =
            double.tryParse(commission.text.trim()) ?? vendor.commissionPercent;
        await BackendService.client.admin.updateVendor(vendor);
      }
      await _load();
    } catch (e) {
      if (mounted) _showAdminError(context, e);
    }
  }

  Future<void> _delete(tv.Vendor vendor) async {
    if (vendor.id == null) return;
    try {
      await BackendService.client.admin.deleteVendor(vendor.id!);
      await _load();
    } catch (e) {
      if (mounted) _showAdminError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vendor / Partner Management'),
        actions: [
          IconButton(
            onPressed: () => _edit(),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: vendors.length,
                itemBuilder: (_, index) {
                  final vendor = vendors[index];
                  return Card(
                    child: ListTile(
                      title: Text(vendor.name),
                      subtitle: Text(
                        '${vendor.type} • ${vendor.contactName}\n'
                        'Commission: '
                        '${vendor.commissionPercent.toStringAsFixed(1)}%',
                      ),
                      isThreeLine: true,
                      leading: Switch(
                        value: vendor.active,
                        onChanged: (value) async {
                          try {
                            vendor.active = value;
                            await BackendService.client.admin
                                .updateVendor(vendor);
                            await _load();
                          } catch (e) {
                            if (context.mounted) _showAdminError(context, e);
                          }
                        },
                      ),
                      trailing: PopupMenuButton<String>(
                        onSelected: (value) {
                          if (value == 'edit') _edit(vendor);
                          if (value == 'delete') _delete(vendor);
                        },
                        itemBuilder: (_) => const [
                          PopupMenuItem(
                            value: 'edit',
                            child: Text('Edit'),
                          ),
                          PopupMenuItem(
                            value: 'delete',
                            child: Text('Delete'),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}

// -----------------------------------------------------------------------------
// CONTENT
// -----------------------------------------------------------------------------

class AdminContentPage extends StatefulWidget {
  const AdminContentPage({super.key});

  @override
  State<AdminContentPage> createState() => _AdminContentPageState();
}

class _AdminContentPageState extends State<AdminContentPage> {
  List<tv.ContentItem> items = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final data = await BackendService.client.admin.getContentItems();
      if (!mounted) return;
      setState(() {
        items = data;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => loading = false);
      _showAdminError(context, e);
    }
  }

  Future<void> _edit([tv.ContentItem? item]) async {
    final title = TextEditingController(text: item?.title ?? '');
    final subtitle = TextEditingController(text: item?.subtitle ?? '');
    final image = TextEditingController(text: item?.imageUrl ?? '');
    final type = TextEditingController(text: item?.type ?? 'Banner');

    final save = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(item == null ? 'Add Content' : 'Edit Content'),
        content: SizedBox(
          width: 420,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: title,
                  decoration: const InputDecoration(labelText: 'Title'),
                ),
                TextField(
                  controller: subtitle,
                  decoration: const InputDecoration(labelText: 'Subtitle'),
                ),
                TextField(
                  controller: image,
                  decoration:
                      const InputDecoration(labelText: 'Image URL / path'),
                ),
                TextField(
                  controller: type,
                  decoration: const InputDecoration(
                    labelText: 'Type: Banner / Offer / Blog',
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (save != true) return;

    try {
      if (item == null) {
        await BackendService.client.admin.createContentItem(
          title.text.trim(),
          subtitle.text.trim().isEmpty ? null : subtitle.text.trim(),
          image.text.trim().isEmpty ? null : image.text.trim(),
          type.text.trim(),
        );
      } else {
        item.title = title.text.trim();
        item.subtitle =
            subtitle.text.trim().isEmpty ? null : subtitle.text.trim();
        item.imageUrl = image.text.trim().isEmpty ? null : image.text.trim();
        item.type = type.text.trim();
        await BackendService.client.admin.updateContentItem(item);
      }
      await _load();
    } catch (e) {
      if (mounted) _showAdminError(context, e);
    }
  }

  Future<void> _delete(tv.ContentItem item) async {
    if (item.id == null) return;
    try {
      await BackendService.client.admin.deleteContentItem(item.id!);
      await _load();
    } catch (e) {
      if (mounted) _showAdminError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Content Management'),
        actions: [
          IconButton(
            onPressed: () => _edit(),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: items.length,
                itemBuilder: (_, index) {
                  final item = items[index];
                  return Card(
                    child: ListTile(
                      leading: Switch(
                        value: item.active,
                        onChanged: (value) async {
                          try {
                            item.active = value;
                            await BackendService.client.admin
                                .updateContentItem(item);
                            await _load();
                          } catch (e) {
                            if (context.mounted) _showAdminError(context, e);
                          }
                        },
                      ),
                      title: Text(item.title),
                      subtitle: Text(
                        '${item.type}'
                        '${item.subtitle == null ? '' : '\n${item.subtitle}'}',
                      ),
                      isThreeLine: item.subtitle != null,
                      trailing: PopupMenuButton<String>(
                        onSelected: (value) {
                          if (value == 'edit') _edit(item);
                          if (value == 'delete') _delete(item);
                        },
                        itemBuilder: (_) => const [
                          PopupMenuItem(
                            value: 'edit',
                            child: Text('Edit'),
                          ),
                          PopupMenuItem(
                            value: 'delete',
                            child: Text('Delete'),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}

// -----------------------------------------------------------------------------
// REPORTS
// -----------------------------------------------------------------------------

class AdminReportsPage extends StatefulWidget {
  const AdminReportsPage({super.key});

  @override
  State<AdminReportsPage> createState() => _AdminReportsPageState();
}

class _AdminReportsPageState extends State<AdminReportsPage> {
  bool loading = true;
  double revenue = 0;
  Map<String, int> monthly = {};
  Map<String, int> top = {};
  Map<String, int> growth = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final newRevenue = await BackendService.client.admin.getTotalRevenue();
      final newMonthly =
          await BackendService.client.admin.getMonthlyBookingCounts();
      final newTop = await BackendService.client.admin.getTopDestinations();
      final newGrowth = await BackendService.client.admin.getUserGrowth();

      if (!mounted) return;
      setState(() {
        revenue = newRevenue;
        monthly = newMonthly;
        top = newTop;
        growth = newGrowth;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => loading = false);
      _showAdminError(context, e);
    }
  }

  Widget _chart(String title, Map<String, int> data) {
    final entries = data.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final max = entries.isEmpty ? 1 : entries.first.value;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 12),
            if (entries.isEmpty) const Text('No data yet'),
            ...entries.take(10).map(
                  (entry) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${entry.key} • ${entry.value}'),
                        const SizedBox(height: 5),
                        LinearProgressIndicator(
                          value: entry.value / max,
                        ),
                      ],
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reports & Analytics')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  SizedBox(
                    height: 130,
                    child: _AdminMetric(
                      'Paid Revenue',
                      '₹${revenue.toStringAsFixed(0)}',
                      Icons.currency_rupee,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _chart('Monthly Bookings', monthly),
                  _chart('Top Destinations', top),
                  _chart('User Growth', growth),
                ],
              ),
            ),
    );
  }
}

// -----------------------------------------------------------------------------
// REVIEWS
// -----------------------------------------------------------------------------

class AdminReviewsPage extends StatefulWidget {
  const AdminReviewsPage({super.key});

  @override
  State<AdminReviewsPage> createState() => _AdminReviewsPageState();
}

class _AdminReviewsPageState extends State<AdminReviewsPage> {
  List<tv.Review> reviews = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final data = await BackendService.client.admin.getReviews();
      if (!mounted) return;
      setState(() {
        reviews = data;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => loading = false);
      _showAdminError(context, e);
    }
  }

  Future<void> _moderate(tv.Review review, String status) async {
    if (review.id == null) return;
    try {
      await BackendService.client.admin.moderateReview(
        review.id!,
        status,
      );
      await _load();
    } catch (e) {
      if (mounted) _showAdminError(context, e);
    }
  }

  Future<void> _delete(tv.Review review) async {
    if (review.id == null) return;
    try {
      await BackendService.client.admin.deleteReview(review.id!);
      await _load();
    } catch (e) {
      if (mounted) _showAdminError(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Review Moderation')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: reviews.length,
                itemBuilder: (_, index) {
                  final review = reviews[index];
                  return Card(
                    child: ListTile(
                      title: Text(
                        '${review.tourTitle} • ${review.rating}/5',
                      ),
                      subtitle: Text(
                        '${review.comment}\nStatus: ${review.status}',
                      ),
                      isThreeLine: true,
                      trailing: PopupMenuButton<String>(
                        onSelected: (value) {
                          if (value == 'approve') {
                            _moderate(review, 'Approved');
                          }
                          if (value == 'reject') {
                            _moderate(review, 'Rejected');
                          }
                          if (value == 'delete') {
                            _delete(review);
                          }
                        },
                        itemBuilder: (_) => const [
                          PopupMenuItem(
                            value: 'approve',
                            child: Text('Approve'),
                          ),
                          PopupMenuItem(
                            value: 'reject',
                            child: Text('Reject'),
                          ),
                          PopupMenuItem(
                            value: 'delete',
                            child: Text('Delete'),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
