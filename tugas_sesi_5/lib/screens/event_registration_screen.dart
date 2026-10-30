import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/event_item.dart';
import '../models/registration_ticket.dart';

class EventRegistrationScreen extends StatefulWidget {
  const EventRegistrationScreen({super.key, required this.event});
  final EventItem event;

  @override
  State<EventRegistrationScreen> createState() =>
      _EventRegistrationScreenState();
}

class _EventRegistrationScreenState extends State<EventRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _nimCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _waCtrl = TextEditingController();
  final _dateCtrl = TextEditingController();

  ParticipantType _participant = ParticipantType.mahasiswa;
  DateTime? _attendanceDate;
  SeminarKit _kit = SeminarKit.none;
  double _donation = 0;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Acara satu hari: tanggal otomatis terisi.
    if (!widget.event.isMultiDay) {
      _attendanceDate = widget.event.startDate;
      _dateCtrl.text = formatTanggal(widget.event.startDate);
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _nimCtrl.dispose();
    _emailCtrl.dispose();
    _waCtrl.dispose();
    _dateCtrl.dispose();
    super.dispose();
  }

  int get _total => widget.event.price + _kit.price + _donation.round();

  // ---------------- Validator ----------------
  String? _validateName(String? v) {
    final s = v?.trim() ?? '';
    if (s.isEmpty) return 'Nama lengkap wajib diisi';
    if (s.length < 3) return 'Nama minimal 3 karakter';
    if (!RegExp(r"^[A-Za-z .,'-]+$").hasMatch(s)) {
      return 'Nama hanya boleh berisi huruf';
    }
    return null;
  }

  String? _validateNim(String? v) {
    final s = v?.trim() ?? '';
    if (s.isEmpty) return 'NIM wajib diisi';
    if (!RegExp(r'^\d{8,12}$').hasMatch(s)) return 'NIM harus 8-12 digit angka';
    return null;
  }

  String? _validateEmail(String? v) {
    final s = v?.trim() ?? '';
    if (s.isEmpty) return 'Email wajib diisi';
    if (!RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$').hasMatch(s)) {
      return 'Format email tidak valid';
    }
    return null;
  }

  String? _validateWa(String? v) {
    final s = (v ?? '').replaceAll(RegExp(r'[\s-]'), '');
    if (s.isEmpty) return 'Nomor WhatsApp wajib diisi';
    if (!RegExp(r'^(\+62|62|0)8\d{8,11}$').hasMatch(s)) {
      return 'Gunakan format 08xx / +628xx (10-14 digit)';
    }
    return null;
  }

  String? _validateDate(String? v) =>
      _attendanceDate == null ? 'Pilih tanggal kehadiran' : null;

  // ---------------- Aksi ----------------
  Future<void> _pickDate() async {
    final e = widget.event;
    final picked = await showDatePicker(
      context: context,
      initialDate: _attendanceDate ?? e.startDate,
      firstDate: e.startDate,
      lastDate: e.endDate,
      helpText: 'Pilih tanggal kehadiran',
      cancelText: 'Batal',
      confirmText: 'Pilih',
    );
    if (picked != null) {
      setState(() {
        _attendanceDate = picked;
        _dateCtrl.text = formatTanggal(picked);
      });
      _formKey.currentState?.validate();
    }
  }

  void _showRules() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tata Tertib Acara'),
        content: const SingleChildScrollView(
          child: Text(
            '1. Peserta hadir 30 menit sebelum acara dimulai.\n'
            '2. Tunjukkan kode tiket dan identitas saat registrasi.\n'
            '3. Tiket tidak dapat dipindahtangankan.\n'
            '4. Peserta wajib menjaga ketertiban dan kebersihan venue.\n'
            '5. Dokumentasi acara boleh digunakan oleh panitia.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(
          content: Text('Periksa kembali isian formulir.'),
          behavior: SnackBarBehavior.floating,
        ));
      return;
    }

    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(seconds: 2)); // simulasi jaringan
    if (!mounted) return;

    final now = DateTime.now();
    final ticket = RegistrationTicket(
      id: '${widget.event.id}-${now.millisecondsSinceEpoch % 100000}',
      event: widget.event,
      name: _nameCtrl.text.trim(),
      nim: _nimCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      whatsapp: _waCtrl.text.trim(),
      participantType: _participant,
      attendanceDate: _attendanceDate!,
      kit: _kit,
      donation: _donation.round(),
      registeredAt: now,
    );
    Navigator.of(context).pop(ticket);
  }

  // ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final event = widget.event;

    return PopScope(
      canPop: !_isLoading,
      child: Scaffold(
        appBar: AppBar(title: const Text('Pendaftaran Tiket')),
        body: Stack(
          children: [
            SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 640),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    child: Form(
                      key: _formKey,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _EventHeader(event: event),
                          const SizedBox(height: 20),
                          _sectionTitle('Data Peserta'),
                          TextFormField(
                            controller: _nameCtrl,
                            enabled: !_isLoading,
                            textInputAction: TextInputAction.next,
                            textCapitalization: TextCapitalization.words,
                            decoration: const InputDecoration(
                              labelText: 'Nama Lengkap',
                              prefixIcon: Icon(Icons.person_outline_rounded),
                            ),
                            validator: _validateName,
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _nimCtrl,
                            enabled: !_isLoading,
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.next,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(12),
                            ],
                            decoration: const InputDecoration(
                              labelText: 'NIM',
                              prefixIcon: Icon(Icons.badge_outlined),
                            ),
                            validator: _validateNim,
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _emailCtrl,
                            enabled: !_isLoading,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                            decoration: const InputDecoration(
                              labelText: 'Email',
                              prefixIcon: Icon(Icons.email_outlined),
                            ),
                            validator: _validateEmail,
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _waCtrl,
                            enabled: !_isLoading,
                            keyboardType: TextInputType.phone,
                            textInputAction: TextInputAction.done,
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                  RegExp(r'[0-9+\s-]')),
                              LengthLimitingTextInputFormatter(16),
                            ],
                            decoration: const InputDecoration(
                              labelText: 'Nomor WhatsApp',
                              hintText: '08123456789',
                              prefixIcon: Icon(Icons.chat_outlined),
                            ),
                            validator: _validateWa,
                          ),
                          const SizedBox(height: 14),
                          DropdownButtonFormField<ParticipantType>(
                            initialValue: _participant,
                            isExpanded: true,
                            decoration: const InputDecoration(
                              labelText: 'Tipe Peserta',
                              prefixIcon: Icon(Icons.groups_outlined),
                            ),
                            items: [
                              for (final p in ParticipantType.values)
                                DropdownMenuItem(
                                  value: p,
                                  child: Text(p.label,
                                      overflow: TextOverflow.ellipsis),
                                ),
                            ],
                            onChanged: _isLoading
                                ? null
                                : (v) => setState(
                                    () => _participant = v ?? _participant),
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _dateCtrl,
                            readOnly: true,
                            enabled: !_isLoading,
                            onTap: _pickDate,
                            decoration: InputDecoration(
                              labelText: 'Tanggal Kehadiran',
                              helperText: event.isMultiDay
                                  ? 'Rentang acara: ${event.dateLabel}'
                                  : null,
                              prefixIcon:
                                  const Icon(Icons.calendar_month_outlined),
                              suffixIcon: IconButton(
                                tooltip: 'Pilih tanggal',
                                icon: const Icon(Icons.edit_calendar_outlined),
                                onPressed: _isLoading ? null : _pickDate,
                              ),
                            ),
                            validator: _validateDate,
                          ),
                          const SizedBox(height: 24),
                          _sectionTitle('Paket Seminar Kit'),
                          for (final k in SeminarKit.values) _kitTile(k),
                          const SizedBox(height: 20),
                          _sectionTitle('Donasi (opsional)'),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Dukung penyelenggaraan acara',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                      color: scheme.onSurfaceVariant),
                                ),
                              ),
                              Text(
                                formatRupiah(_donation.round(),
                                    zeroAsFree: false),
                                style: theme.textTheme.titleSmall
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                          Slider(
                            value: _donation,
                            min: 0,
                            max: 100000,
                            divisions: 10,
                            label: formatRupiah(_donation.round(),
                                zeroAsFree: false),
                            onChanged: _isLoading
                                ? null
                                : (v) => setState(() => _donation = v),
                          ),
                          const SizedBox(height: 12),
                          _SummaryCard(
                            ticketPrice: event.price,
                            kit: _kit,
                            donation: _donation.round(),
                            total: _total,
                          ),
                          const SizedBox(height: 12),
                          FormField<bool>(
                            initialValue: false,
                            validator: (v) => v == true
                                ? null
                                : 'Kamu harus menyetujui tata tertib',
                            builder: (state) => Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CheckboxListTile(
                                  contentPadding: EdgeInsets.zero,
                                  controlAffinity:
                                      ListTileControlAffinity.leading,
                                  value: state.value ?? false,
                                  onChanged: _isLoading
                                      ? null
                                      : (v) => state.didChange(v ?? false),
                                  title: const Text(
                                      'Saya menyetujui tata tertib acara'),
                                  subtitle: Align(
                                    alignment: Alignment.centerLeft,
                                    child: TextButton(
                                      style: TextButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        minimumSize: const Size(0, 32),
                                        tapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                      ),
                                      onPressed: _showRules,
                                      child: const Text('Baca tata tertib'),
                                    ),
                                  ),
                                ),
                                if (state.hasError)
                                  Padding(
                                    padding: const EdgeInsets.only(left: 4),
                                    child: Text(
                                      state.errorText!,
                                      style: theme.textTheme.bodySmall
                                          ?.copyWith(color: scheme.error),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton.icon(
                              style: FilledButton.styleFrom(
                                minimumSize: const Size.fromHeight(52),
                              ),
                              onPressed: _isLoading ? null : _submit,
                              icon: _isLoading
                                  ? const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                          strokeWidth: 2),
                                    )
                                  : const Icon(Icons.check_circle_outline),
                              label: Text(_isLoading
                                  ? 'Memproses...'
                                  : 'Daftar Sekarang'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (_isLoading)
              Positioned.fill(
                child: ColoredBox(
                  color: Colors.black.withValues(alpha: 0.35),
                  child: Center(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const CircularProgressIndicator(),
                            const SizedBox(height: 16),
                            Text('Mendaftarkan kamu...',
                                style: theme.textTheme.bodyMedium),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(
          text,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
      );

  Widget _kitTile(SeminarKit k) {
    final scheme = Theme.of(context).colorScheme;
    final selected = _kit == k;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: selected
            ? scheme.secondaryContainer
            : scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: _isLoading ? null : () => setState(() => _kit = k),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Icon(
                  selected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  color: selected ? scheme.primary : scheme.outline,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(k.label,
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                      Text(k.description,
                          style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  k.price == 0 ? '-' : formatRupiah(k.price),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EventHeader extends StatelessWidget {
  const _EventHeader({required this.event});
  final EventItem event;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: event.category.color.withValues(alpha: 0.12),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: event.category.color,
              child: Icon(event.category.icon, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${event.dateLabel} • ${event.venue}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.ticketPrice,
    required this.kit,
    required this.donation,
    required this.total,
  });

  final int ticketPrice;
  final SeminarKit kit;
  final int donation;
  final int total;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Widget row(String label, String value, {bool bold = false}) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(
            children: [
              Expanded(child: Text(label)),
              Text(
                value,
                style: TextStyle(
                    fontWeight: bold ? FontWeight.w700 : FontWeight.w500),
              ),
            ],
          ),
        );

    return Card(
      color: theme.colorScheme.surfaceContainerHigh,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            row('Tiket', formatRupiah(ticketPrice)),
            row('Seminar kit', formatRupiah(kit.price)),
            row('Donasi', formatRupiah(donation, zeroAsFree: false)),
            const Divider(height: 20),
            row('Total', formatRupiah(total, zeroAsFree: false), bold: true),
          ],
        ),
      ),
    );
  }
}
