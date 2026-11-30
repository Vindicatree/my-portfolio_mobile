import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({super.key, required this.experience});
  final Experience experience;

  @override
  Widget build(BuildContext context) {
    String formatDate(DateTime? date) =>
        date?.toLocal().toString().split(' ').first ?? '—';

    return Scaffold(
      appBar: AppBar(title: Text(experience.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (experience.thumbnail.isNotEmpty) ...[
            Image.network(
              experience.thumbnail,
              errorBuilder: (_, _, _) => const SizedBox.shrink(),
            ),
            const SizedBox(height: 8),
          ],
          Text(
            experience.title,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          _DetailField(label: 'ID', value: experience.id ?? '—'),
          _DetailField(label: 'Deskripsi', value: experience.description),
          _DetailField(label: 'Kategori', value: experience.category),
          _DetailField(
            label: 'Thumbnail URL',
            value: experience.thumbnail.isEmpty ? '—' : experience.thumbnail,
          ),
          _DetailField(
            label: 'Tanggal mulai',
            value: formatDate(experience.startedAt),
          ),
          _DetailField(
            label: 'Tanggal selesai',
            value: formatDate(experience.endedAt),
          ),
          _DetailField(
            label: 'ID pengguna yang memberi bintang',
            value: experience.starredBy.isEmpty
                ? 'Belum ada'
                : experience.starredBy.join(', '),
          ),
          _DetailField(
            label: 'Jumlah bintang',
            value: '${experience.starCount}',
          ),
          _DetailField(
            label: 'Diberi bintang oleh pengguna saat ini',
            value: experience.isStarred ? 'Ya' : 'Tidak',
          ),
          _DetailField(
            label: 'Nama pengguna yang memberi bintang',
            value: experience.starredByNames.isEmpty
                ? 'Belum ada'
                : experience.starredByNames,
          ),
        ],
      ),
    );
  }
}

class _DetailField extends StatelessWidget {
  const _DetailField({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 2),
        SelectableText(value),
      ],
    ),
  );
}
