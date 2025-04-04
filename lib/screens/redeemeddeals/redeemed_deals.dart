import 'package:squareone_community/constants/app_exports.dart';

class RedeemedDeals extends StatefulWidget {
  const RedeemedDeals({super.key});

  @override
  State<RedeemedDeals> createState() => _RedeemedDealsState();
}

class _RedeemedDealsState extends State<RedeemedDeals> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<RedeemDataProvider>(context, listen: false)
          .fetchRedeemData(context: context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Redeemed Deals',
          style:
              AppTheme.darkText(context: context, fontSize: 22, isBold: true),
        ),
        leading: IconButton(
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => DashboardScreen()),
              (route) => false,
            );
          },
          icon: Icon(
            Icons.arrow_back_ios,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Consumer<RedeemDataProvider>(
        builder: (context, redeemDataProvider, child) {
          if (redeemDataProvider.loading) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).colorScheme.primary,
              ),
            );
          }
          if (redeemDataProvider.redeemedDeals.isEmpty) {
            return NoData();
          }
          return ListView.builder(
            itemCount: redeemDataProvider.redeemedDeals.length,
            itemBuilder: (context, index) {
              final Deal deal = redeemDataProvider.redeemedDeals[index];
              return DiscountCard(
                deal: deal,
                brandId: deal.brandId,
                isRedeemed: true,
              );
            },
          );
        },
      ),
    );
  }
}
