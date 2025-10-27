class DataModel {
  String? name;
  Flight? flightSelected;
  List<Flight>? list;

  DataModel({this.name, this.flightSelected, this.list});

  static Future<List<DataModel>> list1() async {
    List<DataModel> list = [];
    list.add(DataModel(name: "Title 1",list: await Flight.list1()));
    return list;
  }
  static Future<List<DataModel>> list2() async {
    List<DataModel> list = [];
    list.add(DataModel(name: "Title 2",list: await Flight.list2()));
    return list;
  }
}

class Flight {
  String? id;
  String? flightName;
  String? flightId;
  String? price;
  bool? selected;

  Flight({this.id, this.flightName, this.flightId, this.price, this.selected});
  static Future<List<Flight>> list1() async {
    List<Flight> list = [];
    list.add(Flight(id: "1",flightName: "Flight 1",flightId: "ab",price: "1",selected: false));
    list.add(Flight(id: "2",flightName: "Flight 2",flightId: "ac",price: "11",selected: false));
    list.add(Flight(id: "3",flightName: "Flight 3",flightId: "ad",price: "11",selected: false));
    return list;
  }
  static Future<List<Flight>> list2() async {
    List<Flight> list = [];
    list.add(Flight(id: "4",flightName: "Flight 4",flightId: "ac",price: "1",selected: false));
    list.add(Flight(id: "5",flightName: "Flight 5",flightId: "ad",price: "11",selected: false));
    list.add(Flight(id: "6",flightName: "Flight 6",flightId: "ab",price: "11",selected: false));
    return list;
  }
}
