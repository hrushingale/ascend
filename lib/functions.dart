bool isSameDay(DateTime one,DateTime two){
  // print("one:"+one.toString()+"two:"+two.toString());
  if(DateTime(one.year,one.month,one.day)==DateTime(two.year,two.month,two.day)){

    return true;
  }
  return false;
}