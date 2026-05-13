import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

// qr_flutter багцын жишээ дэлгэц.
// Text/URL-аас QR код үүсгэж, өнгө, embedded image,
// error correction level зэргийг удирдахыг харуулна.
class QrScreen extends StatefulWidget {
  const QrScreen({super.key});

  @override
  State<QrScreen> createState() => _QrScreenState();
}

class _QrScreenState extends State<QrScreen> {
  final TextEditingController _controller = TextEditingController(
    text: 'https://pub.dev/packages/qr_flutter',
  );
  Color _foregroundColor = Colors.black;
  Color _backgroundColor = Colors.white;

  void _copyToClipboard() {
    Clipboard.setData(ClipboardData(text: _controller.text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Хуулагдлаа!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'qr_flutter: QR Code Generator',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'Доорх текст боксод QR кодонд хөрвүүлэх мэдээлэл оруулна уу.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey,
                ),
          ),
          const SizedBox(height: 16),

          // Text input
          TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'QR кодонд хөрвүүлэх текст / URL',
              border: OutlineInputBorder(),
              suffixIcon: Icon(Icons.qr_code),
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),

          // Color pickers
          Row(
            children: [
              Expanded(
                child: ListTile(
                  title: const Text('Foreground'),
                  trailing: CircleAvatar(
                    backgroundColor: _foregroundColor,
                  ),
                  onTap: () async {
                    // Энгийннэр 5 өнгийн сонголт
                    final colors = [
                      Colors.black,
                      Colors.teal,
                      Colors.blue,
                      Colors.purple,
                      Colors.red,
                    ];
                    final picked = await showDialog<Color>(
                      context: context,
                      builder: (context) => SimpleDialog(
                        title: const Text('Өнгө сонгох'),
                        children: colors.map((c) {
                          return SimpleDialogOption(
                            onPressed: () => Navigator.pop(context, c),
                            child: Row(
                              children: [
                                CircleAvatar(backgroundColor: c),
                                const SizedBox(width: 8),
                                Text(c.toString()),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    );
                    if (picked != null) {
                      setState(() => _foregroundColor = picked);
                    }
                  },
                ),
              ),
              Expanded(
                child: ListTile(
                  title: const Text('Background'),
                  trailing: CircleAvatar(
                    backgroundColor: _backgroundColor,
                  ),
                  onTap: () async {
                    final colors = [
                      Colors.white,
                      Colors.grey.shade200,
                      Colors.yellow.shade100,
                      Colors.green.shade100,
                      Colors.blue.shade100,
                    ];
                    final picked = await showDialog<Color>(
                      context: context,
                      builder: (context) => SimpleDialog(
                        title: const Text('Background өнгө'),
                        children: colors.map((c) {
                          return SimpleDialogOption(
                            onPressed: () => Navigator.pop(context, c),
                            child: Row(
                              children: [
                                CircleAvatar(backgroundColor: c),
                                const SizedBox(width: 8),
                                Text(c.toString()),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    );
                    if (picked != null) {
                      setState(() => _backgroundColor = picked);
                    }
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // QR Image
          Card(
            elevation: 6,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: QrImageView(
                data: _controller.text,
                version: QrVersions.auto,
                size: 280,
                foregroundColor: _foregroundColor,
                backgroundColor: _backgroundColor,
                errorCorrectionLevel: QrErrorCorrectLevel.H,
                gapless: false,
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: _copyToClipboard,
            icon: const Icon(Icons.copy),
            label: const Text('Текст хуулах'),
          ),

          const SizedBox(height: 24),
          Text(
            'qr_flutter property:\n'
            '• data: String → QR кодонд хөрвүүлэх текст\n'
            '• version: QrVersions.auto (хамгийн бага зайд тааруулна)\n'
            '• size: double → зургийн хэмжээ\n'
            '• foregroundColor / backgroundColor → өнгө\n'
            '• errorCorrectionLevel: L/M/Q/H → баталгаажуулалт\n'
            '• embeddedImage: ImageProvider → дунд оруулах зураг',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey,
                ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
