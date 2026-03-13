@Entry
@Component
struct Index {
  @State message: string = 'Hello World';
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
      Button("计算")
        .fontSize("25")
        .onClick(()=>{

        })
    }.width("100%")
  }
}