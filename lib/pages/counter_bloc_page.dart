import 'package:bloc_example/bloc/counter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterBlocPage extends StatelessWidget {

  const CounterBlocPage({ super.key });

   @override
   Widget build(BuildContext context) {
       return Scaffold(
           appBar: AppBar(title: const Text('Counter Bloc'),centerTitle: true,),
           body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
            children: [
              BlocBuilder<CounterBloc,CounterState>(
                bloc: context.read<CounterBloc>(),
                buildWhen:(previous, current) {
                  if(previous is CounterStateData && current is CounterStateData){
                    return previous.counter != current.counter;
                  } 
                  return true;
                },
                builder: (BuildContext context, state) { 
                  return Text("Counter: ${state.counter}", style: Theme.of(context).textTheme.headlineMedium,);
                 }),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton.icon(onPressed: (){
                    context.read<CounterBloc>().add(CounterIncrementEvent());
                  }, label: Text(''), icon: Icon(Icons.add),),
                  TextButton.icon(onPressed: (){
                    context.read<CounterBloc>().add(CounterDecrementEvent());
                  }, label: Text(''), icon: Icon(Icons.remove),),
                ],
              )
            ],
           )),
       );
  }
}