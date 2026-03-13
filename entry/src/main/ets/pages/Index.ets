//程序入口
@Entry
// 修饰组件
@Component
struct Index {
  @State message: string = '请输入圆的半径';
  @State num:number=0

  build() {
    Column({space:10}){
      Text(this.message)
        .fontSize("25")
      TextInput()
        .fontSize("25")
        .width("80%")
        .onChange((value)=>{
          this.num=parseInt(value)
        })
      Button("按钮")
        .fontSize("25")
        .onClick(()=>{
          let res = myMAX(6,10);
          let res1 = myName("","张");
          let arr = [1,3,5,7,9];
          // let res3 = myAdd(...arr);
          // this.message = res + "";
          // this.message = res3 +"";
          let res4 = circle(this.num);
          this.message = res4 +""
        })
      Divider()
    }.width("100%")

  }
}
function myMAX(a:number,b:number) {
  return a > b ? a : b;
}

function myName(FirstName:string,LastName?:string) {
  if(LastName == undefined) {
    return FirstName;
  } else {
    return FirstName + LastName;
  }
}

function myAdd(...arr:number[]) {
  let sum = 0;
  for(let i of arr) {
    sum = sum + i;
  }
  return sum;
}

function circle(r:number) {
  return Math.PI * r;
}