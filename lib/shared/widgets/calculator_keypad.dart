import 'package:flutter/material.dart';


class CalculatorKeypad extends StatelessWidget {

  final Function(String) onKeyPressed;
  final VoidCallback onBackspace;
  final VoidCallback onClear;
  final VoidCallback onDone;


  const CalculatorKeypad({
    super.key,
    required this.onKeyPressed,
    required this.onBackspace,
    required this.onClear,
    required this.onDone,
  });



  @override
  Widget build(BuildContext context) {


    final keys = [

      'C',
      '⌫',
      '%',
      '/',


      '7',
      '8',
      '9',
      '*',


      '4',
      '5',
      '6',
      '-',


      '1',
      '2',
      '3',
      '+',


      '0',
      '.',
      'Done',

    ];



    return Padding(

      padding:
          const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ),


      child: GridView.builder(


        shrinkWrap: true,


        physics:
            const NeverScrollableScrollPhysics(),



        itemCount:
            keys.length,


        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(

          crossAxisCount: 4,

          mainAxisSpacing: 8,

          crossAxisSpacing: 8,

          childAspectRatio:
              2.1,

        ),



        itemBuilder:
            (context,index){


          final key =
              keys[index];



          final isOperator =
              [
                '+',
                '-',
                '*',
                '/',
                '%'
              ].contains(key);



          final isDone =
              key == "Done";



          return Material(


            color:
                isDone

                ? Theme.of(context)
                    .colorScheme
                    .primary

                : isOperator

                ? Theme.of(context)
                    .colorScheme
                    .secondaryContainer

                : Theme.of(context)
                    .colorScheme
                    .surfaceContainerHighest,



            borderRadius:
                BorderRadius.circular(14),



            child:
                InkWell(


              borderRadius:
                  BorderRadius.circular(14),



              onTap: () {


                if(key == "C") {

                  onClear();

                }


                else if(key == "⌫") {

                  onBackspace();

                }


                else if(key == "Done") {

                  onDone();

                }


                else {

                  onKeyPressed(key);

                }

              },



              onLongPress:
                  key == "⌫"
                  ? onClear
                  : null,



              child:
                  Center(

                child:

                    Text(

                  key,


                  style:
                      TextStyle(

                    fontSize:
                        isDone
                        ? 16
                        : 20,


                    fontWeight:
                        FontWeight.w600,


                    color:
                        isDone
                        ? Theme.of(context)
                            .colorScheme
                            .onPrimary
                        : null,

                  ),

                ),

              ),

            ),
          );

        },

      ),
    );

  }

}