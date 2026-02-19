abstract class Homestates{}

class HomeInitState extends Homestates{}

class OnChangeSouraces extends Homestates{}

class GetSourcesLoadingState extends Homestates{}
class GetSourcesSuccesState extends Homestates{}
class GetSourcesErrorStates extends Homestates{}

class GetNewsDataLoadingState extends Homestates{}
class GetNewsDataSuccesState extends Homestates{}
class GetNewsDataErrorState extends Homestates{
  String errorMessage;
  GetNewsDataErrorState(this.errorMessage);
}