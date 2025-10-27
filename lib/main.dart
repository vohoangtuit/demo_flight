import 'package:flutter/material.dart';
import 'package:test_filght/data.dart';
import 'package:test_filght/item.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<DataModel> _listGo =[];
  Flight? _flightGo;
  List<DataModel> _listBack =[];
  Flight? _flightBack;
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: _viewContent(),

    );
  }
  Widget _viewContent(){
    return SingleChildScrollView(
      padding: EdgeInsets.only(left: 10,right: 10,top: 10),
      child:Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _listGo.isNotEmpty?ListView.builder(
              padding: EdgeInsets.zero,
              physics: const ClampingScrollPhysics(),
              shrinkWrap: true,
              itemCount: _listGo.length,
              itemBuilder: (_,index)=>Item(item: _listGo[index],selected: _flightGo, onClick: () {
                _goSelect();
              }, change: (Flight? value) {
               setState(() {
                 _flightGo =value;
               });
              },
              )

          ):Container(),
    SizedBox(height: 10,),
    Text("****************"),
    SizedBox(height: 10,),
    _listBack.isNotEmpty?ListView.builder(
        padding: EdgeInsets.zero,
        physics: const ClampingScrollPhysics(),
        shrinkWrap: true,
        itemCount: _listBack.length,
        itemBuilder: (_,index)=>Item(item: _listBack[index],selected: _flightBack, onClick: () {
          _backSelect();

        }, change: (Flight? value) {
          setState(() {
            _flightBack =value;
          });
        },)
    ):Container()
        ],
      ),
    );
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _init();
  }
  void _init()async{

      await DataModel.list1().then((data){
        setState(() {
          _listGo =data;
        });
      });
      await DataModel.list2().then((data){
        setState(() {
          _listBack =data;
        });
      });
      print("_listGo ${_listGo.length}");
      print("_listBack ${_listBack.length}");
  }
  void _goSelect(){
    if(_flightGo==null){
      print("_flightGo null");
      for(var flight in _listBack){
        for(var item in flight.list!){
          flight.flightSelected =null;
          setState(() {
            item.selected =false;
          });
        }
      }
      setState(() {
        _flightBack =null;
      });
    }else{
      print("_flightGo not null");
      for(var flight in _listBack){
        for(var item in flight.list!){
          if(item.flightId ==_flightGo!.flightId!){
            setState(() {
              //  item.selected =true;
              flight.flightSelected =item;
              _flightBack =item;
            });
            return;
          }

        }
      }
    }
  }
  void _backSelect(){
    if(_flightBack==null){
      print("_flightBack null");
      if(_flightGo!=null){
        for(var flight in _listBack){
          for(var item in flight.list!){
            if(item.flightId ==_flightGo!.flightId!){
              setState(() {
             //  item.selected =true;
                _flightBack =item;
                flight.flightSelected =item;
              });
              return;
            }

          }
        }
      }
    }else{
      print("_flightBack not null");
      if(_flightGo==null){
        for(var  flight in _listGo){
          for(var item in flight.list!){
            if(item.flightId ==_flightBack!.flightId!){
              setState(() {
                _flightGo =item;
                flight.flightSelected =item;
              });
            }
          }
        }
      }
    }
  }
}
