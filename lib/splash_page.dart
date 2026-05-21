import 'package:flutter/material.dart';

class ExamPage extends StatefulWidget {
  const ExamPage({super.key});

  @override
  State<ExamPage> createState() => _ExamPageState();
}

class _ExamQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;

  const _ExamQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
  });
}

const List<_ExamQuestion> _questions = [
  _ExamQuestion(
    question: '1. Apa kepanjangan dari SDK dalam konteks Flutter?',
    options: [
      'A. Software Development Kit',
      'B. System Design Knowledge',
      'C. Source Data Kernel',
      'D. Structured Design Kit',
    ],
    correctIndex: 0,
  ),
  _ExamQuestion(
    question: '2. Widget mana yang digunakan untuk menampilkan teks di Flutter?',
    options: [
      'A. Label',
      'B. TextView',
      'C. Text',
      'D. TextBox',
    ],
    correctIndex: 2,
  ),
  _ExamQuestion(
    question: '3. Bahasa pemrograman apa yang digunakan dalam pengembangan Flutter?',
    options: [
      'A. Java',
      'B. Kotlin',
      'C. Dart',
      'D. Swift',
    ],
    correctIndex: 2,
  ),
  _ExamQuestion(
    question: '4. Apa fungsi dari widget Scaffold di Flutter?',
    options: [
      'A. Mengelola state aplikasi',
      'B. Menyediakan struktur visual dasar halaman Material',
      'C. Mengatur navigasi antar halaman',
      'D. Menampilkan gambar',
    ],
    correctIndex: 1,
  ),
  _ExamQuestion(
    question: '5. Metode mana yang digunakan untuk memperbarui UI dalam StatefulWidget?',
    options: [
      'A. rebuild()',
      'B. update()',
      'C. refresh()',
      'D. setState()',
    ],
    correctIndex: 3,
  ),
  _ExamQuestion(
    question: '6. Apa perbedaan utama antara StatelessWidget dan StatefulWidget?',
    options: [
      'A. StatelessWidget lebih cepat dari StatefulWidget',
      'B. StatefulWidget dapat berubah setelah dibuat, StatelessWidget tidak',
      'C. StatelessWidget hanya digunakan untuk teks',
      'D. StatefulWidget tidak membutuhkan metode build()',
    ],
    correctIndex: 1,
  ),
  _ExamQuestion(
    question: '7. Apa itu hot reload di Flutter?',
    options: [
      'A. Restart aplikasi dari awal',
      'B. Membersihkan cache build',
      'C. Memperbarui kode yang berjalan tanpa kehilangan state',
      'D. Mengompilasi ulang seluruh proyek',
    ],
    correctIndex: 2,
  ),
  _ExamQuestion(
    question: '8. Widget layout mana yang digunakan untuk menampilkan anak secara vertikal?',
    options: [
      'A. Row',
      'B. Stack',
      'C. Grid',
      'D. Column',
    ],
    correctIndex: 3,
  ),
  _ExamQuestion(
    question: '9. File konfigurasi utama dalam proyek Flutter adalah ...',
    options: [
      'A. build.gradle',
      'B. pubspec.yaml',
      'C. package.json',
      'D. config.xml',
    ],
    correctIndex: 1,
  ),
  _ExamQuestion(
    question: '10. Apa yang dilakukan Navigator.push() di Flutter?',
    options: [
      'A. Menghapus halaman saat ini',
      'B. Menambahkan halaman baru di atas stack navigasi',
      'C. Mengganti halaman saat ini',
      'D. Kembali ke halaman sebelumnya',
    ],
    correctIndex: 1,
  ),
];

class _ExamPageState extends State<ExamPage> {
  int _currentIndex = 0;
  final List<int?> _answers = List.filled(10, null);
  bool _submitted = false;

  int get _score => List.generate(_questions.length, (i) {
        return _answers[i] == _questions[i].correctIndex ? 1 : 0;
      }).fold(0, (a, b) => a + b);

  void _selectAnswer(int optionIndex) {
    if (_submitted) return;
    setState(() {
      _answers[_currentIndex] = optionIndex;
    });
  }

  void _goNext() {
    if (_currentIndex < _questions.length - 1) {
      setState(() => _currentIndex++);
    }
  }

  void _goPrev() {
    if (_currentIndex > 0) {
      setState(() => _currentIndex--);
    }
  }

  void _submit() {
    final unanswered = _answers.where((a) => a == null).length;
    if (unanswered > 0) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Peringatan'),
          content: Text('Masih ada $unanswered soal yang belum dijawab. Yakin ingin mengumpulkan?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() => _submitted = true);
              },
              child: const Text('Kumpulkan'),
            ),
          ],
        ),
      );
    } else {
      setState(() => _submitted = true);
    }
  }

  void _reset() {
    setState(() {
      _currentIndex = 0;
      _answers.fillRange(0, _answers.length, null);
      _submitted = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_submitted) return _buildResult(context);
    return _buildExam(context);
  }

  Widget _buildExam(BuildContext context) {
    final q = _questions[_currentIndex];
    final answered = _answers.where((a) => a != null).length;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: theme.colorScheme.onPrimary,
        title: const Text(
          'Soal Sample Ujian',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(6),
          child: LinearProgressIndicator(
            value: answered / _questions.length,
            backgroundColor: theme.colorScheme.primaryContainer,
            color: theme.colorScheme.onPrimary,
            minHeight: 6,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Soal ${_currentIndex + 1} dari ${_questions.length}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                Text(
                  'Dijawab: $answered/${_questions.length}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      q.question,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        height: 1.5,
                        color: theme.colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ...List.generate(q.options.length, (i) {
                    final selected = _answers[_currentIndex] == i;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: InkWell(
                        onTap: () => _selectAnswer(i),
                        borderRadius: BorderRadius.circular(12),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: selected
                                ? theme.colorScheme.primary
                                : theme.colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: selected
                                  ? theme.colorScheme.primary
                                  : theme.colorScheme.outline.withValues(alpha: 0.3),
                              width: selected ? 2 : 1,
                            ),
                          ),
                          child: Text(
                            q.options[i],
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: selected
                                  ? theme.colorScheme.onPrimary
                                  : theme.colorScheme.onSurface,
                              fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
          _buildNavigation(context),
        ],
      ),
    );
  }

  Widget _buildNavigation(BuildContext context) {
    final theme = Theme.of(context);
    final isLast = _currentIndex == _questions.length - 1;
    final isFirst = _currentIndex == 0;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          if (!isFirst)
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _goPrev,
                icon: const Icon(Icons.arrow_back_ios, size: 16),
                label: const Text('Sebelumnya'),
              ),
            ),
          if (!isFirst) const SizedBox(width: 12),
          Expanded(
            flex: isLast ? 1 : 1,
            child: isLast
                ? FilledButton.icon(
                    onPressed: _submit,
                    icon: const Icon(Icons.check_circle_outline, size: 18),
                    label: const Text('Kumpulkan'),
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.green.shade600,
                    ),
                  )
                : FilledButton.icon(
                    onPressed: _goNext,
                    icon: const Icon(Icons.arrow_forward_ios, size: 16),
                    label: const Text('Berikutnya'),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildResult(BuildContext context) {
    final theme = Theme.of(context);
    final score = _score;
    final total = _questions.length;
    final percentage = (score / total * 100).round();
    final passed = percentage >= 60;

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 24),
              Icon(
                passed ? Icons.emoji_events_rounded : Icons.sentiment_dissatisfied_rounded,
                size: 80,
                color: passed ? Colors.amber : Colors.redAccent,
              ),
              const SizedBox(height: 16),
              Text(
                passed ? 'Selamat! Kamu Lulus!' : 'Belum Lulus, Coba Lagi!',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: passed ? Colors.green.shade700 : Colors.red.shade700,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Nilai kamu: $percentage',
                style: theme.textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: passed ? Colors.green.shade700 : Colors.red.shade700,
                ),
              ),
              Text(
                '$score dari $total soal benar',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 32),
              Text(
                'Rincian Jawaban',
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ...List.generate(_questions.length, (i) {
                final q = _questions[i];
                final userAnswer = _answers[i];
                final correct = userAnswer == q.correctIndex;
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: correct
                        ? Colors.green.shade50
                        : Colors.red.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: correct ? Colors.green.shade300 : Colors.red.shade300,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            correct ? Icons.check_circle : Icons.cancel,
                            color: correct ? Colors.green : Colors.red,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              q.question,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      if (!correct && userAnswer != null)
                        Text(
                          'Jawaban kamu: ${q.options[userAnswer]}',
                          style: TextStyle(
                            color: Colors.red.shade700,
                            fontSize: 12,
                          ),
                        ),
                      if (!correct && userAnswer == null)
                        Text(
                          'Tidak dijawab',
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                        ),
                      Text(
                        'Jawaban benar: ${q.options[q.correctIndex]}',
                        style: TextStyle(
                          color: Colors.green.shade700,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _reset,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Coba Lagi'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
