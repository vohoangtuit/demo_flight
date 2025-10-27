import 'package:flutter/material.dart';
import 'package:test_filght/data.dart';

class Item extends StatefulWidget {
  final DataModel item;
  final Flight? selected;
  final ValueChanged<Flight?> change;
  final VoidCallback onClick;
  const Item({super.key, required this.item, this.selected, required this.onClick, required this.change});

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  @override
  Widget build(BuildContext context) {
    return _viewCheck();
  }
  Widget _viewCheck(){
    if(widget.item.list!.isEmpty){
      return Container();
    }
    return _viewItem();

  }
  Widget _viewItem(){
   return Container(
      margin: EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(widget.item.name!,style: TextStyle(color: Colors.blue),),
          widget.item.flightSelected==null?_viewList():_vieFlight(widget.item.flightSelected!)
        ],
      ),
    );
  }
  Widget _viewList(){
    return ListView.builder(
        itemCount: widget.item.list!.length,
        physics: const ClampingScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (_,index){
          Flight f =widget.item.list![index];
          return _vieFlight(f);
        }
    );
  }
  Widget _vieFlight(Flight f){
    return  Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(height: 10,),
        Row(
          children: [
            Expanded(child: Text(f.flightName!)),
            InkWell(
              onTap: (){
                setState(() {
                  if(f.selected!){
                    f.selected =false;
                    widget.item.flightSelected =null;
                    widget.change(null);
                  }else{
                    f.selected=true;
                    widget.item.flightSelected =f;
                    widget.change(f);
                  }
                });

                widget.onClick();
              },
              child:Text( f.selected!?"Dang chon":"Chon"),
            )
          ],
        ),
      ],
    );
  }
}
