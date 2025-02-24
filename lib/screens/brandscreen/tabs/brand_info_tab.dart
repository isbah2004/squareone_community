import 'package:squareone_community/constants/app_exports.dart';

class BrandInfoTab extends StatelessWidget {
  final Brand brand;
  const BrandInfoTab({super.key, required this.brand});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        minHeight: context.height - (context.height / 2.7),
      ),
      width: context.width,
      decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Theme.of(context)
                  .colorScheme
                  .onSecondary
                  .withValues(alpha: 0.2),
              spreadRadius: 1,
              offset: const Offset(0, -5),
              blurRadius: 5,
            ),
          ],),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Align(
              alignment: Alignment.topLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    textAlign: TextAlign.left,
                    brand.brandName,
                    style: AppTheme.darkText(
                        context: context, isBold: true, fontSize: 24),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    textAlign: TextAlign.left,
                    brand.description,
                    style: AppTheme.darkText(
                        context: context, isBold: false, fontSize: 17),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                      borderRadius: BorderRadius.circular(
                        20,
                      ),
                    ),
                    child: ListTile(
                      leading: const Icon(Icons.phone, color: AppTheme.red),
                      title: Text(
                        'Phone Number',
                        style:
                            AppTheme.darkText(context: context, isBold: true),
                      ),
                      subtitle: Text(
                        brand.brandWhatsappNo,
                        style:
                            AppTheme.darkText(context: context, fontSize: 14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ExpandableTile(
                    title: 'Timing',
                    icon: Icons.access_time,
                    children: [
                      ...List.generate(
                        brand.workingHours.length,
                        (index) {
                          String day = brand.workingHours[index].day;
                          String start = brand.workingHours[index].start;
                          String end = brand.workingHours[index].end;
                          bool closes = brand.workingHours[index].closes;
                          return Column(
                            children: [
                              const SizedBox(
                                height: 10,
                              ),
                              SizedBox(
                                child: Text(
                                  closes
                                      ? '$day: Closed'
                                      : '$day: $start - $end',
                                  style: AppTheme.darkText(
                                      context: context, fontSize: 14),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      SizedBox(
                        height: 10,
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ExpandableTile extends StatefulWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const ExpandableTile({
    required this.title,
    required this.icon,
    required this.children,
    super.key,
  });

  @override
  State<ExpandableTile> createState() => _ExpandableTileState();
}

class _ExpandableTileState extends State<ExpandableTile>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _heightFactor;
  late Animation<double> _iconRotation;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _heightFactor = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _iconRotation = Tween<double>(begin: 0, end: 0.5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onPrimaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: Icon(widget.icon, color: Colors.red),
            title: Text(widget.title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            trailing: AnimatedBuilder(
              animation: _iconRotation,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _iconRotation.value * 3.1416, // Rotate half turn
                  child: Icon(Icons.expand_more, color: Colors.red),
                );
              },
            ),
            onTap: _handleTap,
          ),
          ClipRect(
            child: AnimatedBuilder(
              animation: _heightFactor,
              builder: (context, child) {
                return Align(
                  alignment: Alignment.topLeft,
                  heightFactor: _heightFactor.value,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 40, bottom: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: widget.children,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
