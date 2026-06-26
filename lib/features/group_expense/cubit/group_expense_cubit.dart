import 'package:flutter_bloc/flutter_bloc.dart';

import 'group_expense_state.dart';


class GroupExpenseCubit
    extends Cubit<GroupExpenseState> {

  GroupExpenseCubit()
      : super(
          GroupExpenseState.initial(),
        );


  void setDescription(
    String value,
  ) {

    emit(
      state.copyWith(
        description: value,
      ),
    );

  }



  void setPayer(
    String value,
  ) {

    emit(
      state.copyWith(
        payer: value,
      ),
    );

  }




  void setDate(
    DateTime date,
  ) {

    emit(
      state.copyWith(
        date: date,
      ),
    );

  }




  void changeSplitType(
    SplitType splitType,
  ) {

    emit(
      state.copyWith(
        splitType: splitType,
      ),
    );


    if(splitType == SplitType.equal){

      calculateEqualSplit();

    }

  }





  // Calculator editing total

  void setCalculatorOwnerForTotal() {

    emit(
      state.copyWith(

        calculatorOwner:
            CalculatorOwner.totalAmount,

        selectedMemberId:
            null,

      ),
    );

  }





  // Calculator editing member

  void setCalculatorOwnerForMember(
    String memberId,
  ) {

    emit(
      state.copyWith(

        calculatorOwner:
            CalculatorOwner.member,

        selectedMemberId:
            memberId,

      ),
    );

  }






  void addMember(
    MemberShare member,
  ) {

    emit(
      state.copyWith(

        members:[
          ...state.members,
          member,
        ],

      ),
    );


    calculateEqualSplit();

  }






  void removeMember(
    String memberId,
  ) {

    emit(
      state.copyWith(

        members:
            state.members
                .where(
                  (member) =>
                      member.id != memberId,
                )
                .toList(),

      ),
    );


    calculateEqualSplit();

  }







  void calculateEqualSplit() {


    final total =
        double.tryParse(
          state.amountDisplay,
        ) ??
        0;



    if(state.members.isEmpty){
      return;
    }



    final share =
        total /
        state.members.length;



    emit(
      state.copyWith(

        members:
            state.members
                .map(
                  (member) {

                    return member.copyWith(
                      share: share,
                    );

                  },
                )
                .toList(),

      ),
    );

  }







  void updateMemberShare(
    String memberId,
    double amount,
  ) {


    final updatedMembers =
        state.members.map(
          (member) {


            if(member.id == memberId){

              return member.copyWith(
                share: amount,
              );

            }


            return member;


          },
        ).toList();




    emit(
      state.copyWith(
        members: updatedMembers,
      ),
    );

  }







  void updateTotalAmount(
    double amount,
  ) {


    emit(
      state.copyWith(

        amountDisplay:
            amount.toString(),

      ),
    );



    if(state.splitType ==
        SplitType.equal){

      calculateEqualSplit();

    }

  }







  void loadDummyMembers() {


    if(state.members.isNotEmpty){
      return;
    }



    emit(
      state.copyWith(

        members: const [

          MemberShare(
            id:'1',
            name:'Ram',
            share:0,
          ),


          MemberShare(
            id:'2',
            name:'Shyam',
            share:0,
          ),


          MemberShare(
            id:'3',
            name:'Hari',
            share:0,
          ),

        ],

      ),
    );

  }






  // Called when calculator Done button pressed

  void applyCalculatorValue(
    String value,
  ) {


    final amount =
        double.tryParse(value) ?? 0;




    if(
      state.calculatorOwner ==
          CalculatorOwner.totalAmount
    ){


      updateTotalAmount(
        amount,
      );


    } else {



      if(state.selectedMemberId == null){
        return;
      }



      updateMemberShare(
        state.selectedMemberId!,
        amount,
      );


    }

  }


}