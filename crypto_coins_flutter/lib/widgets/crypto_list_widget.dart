import 'package:material_ui/material_ui.dart';

class CryptoListWidget extends StatelessWidget {
  final List<MaterialColor> _colors = [
    Colors.blue,
    Colors.indigo,
    Colors.red,
    Colors.orange,
    Colors.purple,
    Colors.pink,
    Colors.teal,
    Colors.cyan,
  ];
  final List _currencies;

  CryptoListWidget(this._currencies, {super.key});

  @override
  Widget build(BuildContext context) {
      return Scaffold(
        body: _buildBody(),
        backgroundColor: Colors.grey[200]
    );
  }

Widget _buildBody() {
    return Container(
      // A top margin of 56.0. A left and right margin of 8.0. And a bottom margin of 0.0.
      margin: const EdgeInsets.fromLTRB(8.0, 56.0, 8.0, 0.0),
      child: Column(
        // A column widget can have several widgets that are placed in a top down fashion
        children: <Widget>[
          _getAppTitleWidget(),
          _getListViewWidget()
        ],
      ),
    );
  }
  

  Widget _getAppTitleWidget() {
    return Text(
      'Cryptocurrencies',
      style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 24.0),
    );
  }

  Widget _getListViewWidget() {
    // We want the ListView to have the flexibility to expand to fill the
    // available space in the vertical axis
    print(_currencies.length);
    return Flexible(
      child: ListView.builder(
        // The number of items to show
        itemCount: _currencies.length,
        // Callback that should return ListView children
        // The index parameter = 0...(itemCount-1)
        itemBuilder: (context, index) {
          // Get the currency at this position
          final Map currency = _currencies[index];

          // Get the icon color. Since x mod y, will always be less than y,
          // this will be within bounds
          final MaterialColor color = _colors[index % _colors.length];

          return _getListItemWidget(currency, color);
        },
      )
    );
  }

  CircleAvatar _getLeadingWidget(String currencyName, MaterialColor color) {
    return CircleAvatar(
      backgroundColor: color,
      child: Text(currencyName[0]),
    );
  }

  Text _getTitleWidget(String currencyName) {
    return Text(
      currencyName,
      style: TextStyle(fontWeight: FontWeight.bold),
    );
  }

  Text _getSubtitleWidget(String priceUsd, String percentChange1h) {
    return Text('\$$priceUsd\n1 hour: $percentChange1h%');
  }

  ListTile _getListTile(Map currency, MaterialColor color) {
    return ListTile(
      leading: _getLeadingWidget(currency['name'], color),
      title: _getTitleWidget(currency['name']),
      subtitle: _getSubtitleWidget(
          currency['name'], currency['url']),
      isThreeLine: true,
    );
  }

  Container _getListItemWidget(Map currency, MaterialColor color) {
    // Returns a container widget that has a card child and a top margin of 5.0
    return Container(
      margin: const EdgeInsets.only(top: 5.0),
      child: Card(
        child: _getListTile(currency, color),
      ),
    );
  }
}