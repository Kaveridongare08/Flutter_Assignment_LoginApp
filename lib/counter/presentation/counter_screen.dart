import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:my_app/counter/bloc/counter_bloc.dart';
import 'package:my_app/counter/bloc/counter_event.dart';
import 'package:my_app/counter/bloc/counter_state.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterBloc(),
      child: Scaffold(
        body: Center(
          child: BlocListener<CounterBloc, CounterState>(
            listener: (context, state) {
            },
            child: Scaffold(
              appBar: AppBar(
                title: const Text('Counter App'),
                centerTitle: true,
              ),
              body: BlocBuilder<CounterBloc, CounterState>(
                builder: (context, state) {
                  return SizedBox(
                    child: 
                    Column(
                      children: [
                        Expanded(
                          child: Center(
                            child: Text(
                              'Counter Value: ${state.counter}',
                              style: const TextStyle(fontSize: 24),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(40),
                          child: Row(
                            children: [
                              FloatingActionButton.extended(
                                backgroundColor: state.counter < 10 ? Colors.green : Colors.grey,
                                onPressed: state.counter < 10
                                    ? () {
                                        context.read<CounterBloc>().add(Increment());
                                      }
                                    : () {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'Counter is at maximum value!',
                                            ),
                                            duration: Duration(seconds: 2),
                                          ),
                                        );
                                      },
                                icon: const Icon(Icons.add),
                                label: const Text('Increment'),
                              ),
                              SizedBox(width: 20),
                              FloatingActionButton.extended(
                                backgroundColor: state.counter <0 ?Colors.red:Colors.grey,
                                onPressed: state.counter > 0
                                    ? () {
                                        context.read<CounterBloc>().add(Decrement());
                                      }
                                    : null,
                                icon: const Icon(Icons.remove),
                                label: const Text('Decrement'),
                              ),
                              SizedBox(width: 20),
                              FloatingActionButton.extended(
                                onPressed: () {
                                  context.read<CounterBloc>().add(Reset());
                                  () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Counter is Reset'),
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                  };
                                },
                                icon: const Icon(Icons.refresh),
                                label: const Text('Reset'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                  // Center(
                  //   child: Column(
                  //     mainAxisAlignment: MainAxisAlignment.center,
                  //     children: [
                  //       Text(
                  //         'Counter Value: ${state.counter}',
                  //         style: const TextStyle(fontSize: 24),
                  //       ),
                  //        SizedBox(height: 56),
                  //        Row(
                  //         mainAxisAlignment: .center,
                  //         children: [
                  //           Expanded(
                  //             child: SizedBox(
                  //               height: 50,
                  //               child: ElevatedButton(onPressed: state.counter>0?(){
                  //                 context.read<CounterBloc>()
                  //                 .add(Decrement());
                  //               }:null, child: Text('Decrement')),
                  //             ),
                  //           ),
                  //           SizedBox(height: 20),
                  //           Expanded(
                  //             child: SizedBox(
                  //               height: 50,
                  //               child: ElevatedButton(onPressed: state.counter<10?(){
                  //                 context.read<CounterBloc>()
                  //                 .add(Increment());
                  //               }:(){
                  //                 ScaffoldMessenger.of(context).showSnackBar(
                  //                   const SnackBar(
                  //                     content: Text('Counter is at maximum value!'),
                  //                     duration: Duration(seconds: 2),
                  //                   ),
                  //                 );
                  //               }, child: Text('Increment')),
                  //             ),
                  //           ),

                  //           SizedBox(height: 20),

                  //           Expanded(
                  //             child: SizedBox(
                  //               height: 50,
                  //               child: ElevatedButton(onPressed:(){
                  //                   context.read<CounterBloc>().add(Reset());
                  //                   (){
                  //                 ScaffoldMessenger.of(context).showSnackBar(
                  //                   const SnackBar(
                  //                     content: Text('Counter is Reset'),
                  //                     duration: Duration(seconds: 2),
                  //                   ),
                  //                 );
                  //               };
                  //               }, child: Text('Reset')),
                  //             ),
                  //           ),
                  //           SizedBox(height: 20),
                  //       ],
                  //        )
                  //     ],
                  //   ),
                  // );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
