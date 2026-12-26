import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(MyApp());

/*
                  StatelessWidget   StatefulWidget
state                 없음                있음
생명주기              build               iniState, didUpdateWidget....
리빌드                부모 리필드         옆의 조건 + setState()
                      상태관리변화
컨트롤러관리          직접관리X           각 컨트롤러등을 dispose()로 해제
상대적오버헤드        가벼움              State 객체생성,유지 등이 추가


MyApp(StatelessWidget)
   ㄴMyFormPage(StatefulWidget)
      ㄴMyFormPageState(State)
*/
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //디버깅 배너 지우기
      title: "입력폼",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MyFormPage(),
    );
  }
}

class MyFormPage extends StatefulWidget {
  @override
  State<MyFormPage> createState() {
    return MyFormPageState(); //MyFormPageState 연결
  }
}

// State 클래스
class MyFormPageState extends State<MyFormPage> {
  bool obscurePw = true; // 비밀번호 보이기/안보이기 상태
  // true : 안보이기
  double ssVal = 80; //슬라이더 기본값

  RangeValues rrVal = RangeValues(40, 60); //RangeSlider 기본값

  int starNum = 2;

  String? hobbyVal;

  Set<String> _rade = {'손라드', '제라드'}; //private

  final _radeArr = ['발라드', '손라드', '제라드', '눈라드'];

  String _gender = 'f';

  bool _chk1 = false, _chk2 = false, _eventChk = false;

  TimeOfDay? _myTime;

  DateTime? _myDate;

  final weekTitle = ' 월화수목금토일';
  //           월 ~ 일
  // weekday   1 -> 7

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("입력폼"),
        centerTitle: true,
        backgroundColor: Colors.red,
        elevation: 0,
      ),

      // 스크롤 가능한 뷰
      body: ListView(
        padding: EdgeInsets.all(10),
        children: [
          /// 1. 텍스트
          //일반 텍스트
          TextField(
            decoration: InputDecoration(
              labelText: "이름",
              hintText: "장동건",
              prefixIcon: Icon(Icons.person_outline),
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 10),

          TextField(
            // 이메일입력형식
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              labelText: "이메일",
              hintText: "aaa@aaa.com",
              prefixIcon: Icon(Icons.email_outlined),
              suffixIcon: IconButton(
                onPressed: () => {print("이메일버튼눌렀어요")},
                icon: Icon(Icons.clear),
              ),
              border: UnderlineInputBorder(),
            ),
          ),

          SizedBox(height: 10),

          TextField(
            // 비밀번호
            //obscureText: true, //비밀번호 내용 가리기
            obscureText: obscurePw, //비밀번호 내용 가리기
            decoration: InputDecoration(
              labelText: "비밀번호",
              prefixIcon: Icon(Icons.lock_outline),
              suffixIcon: IconButton(
                onPressed: () {
                  //obscurePw = !obscurePw; // 값은 변경되었으나 화면 갱신은 하지 않음
                  setState(() {
                    // 리빌드 : 변수값의 변화에 따른 화면 갱신
                    // setState : StatefulWidget 에서 호출가능
                    obscurePw = !obscurePw;
                  });
                  print("비밀번호버튼눌렀어요 ${obscurePw}");
                },
                icon: Icon(obscurePw ? Icons.visibility_off : Icons.visibility),
              ),
              border: UnderlineInputBorder(),
            ),
          ),

          SizedBox(height: 10),

          TextField(
            // 연락처입력형식
            keyboardType: TextInputType.number,
            // 숫자만 입력 가능
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              labelText: "연락처",
              hintText: "01012345678",
              prefixIcon: Icon(Icons.phone_outlined),
              border: UnderlineInputBorder(),
            ),
          ),

          SizedBox(height: 10),

          //다중 행
          TextField(
            maxLines: 3,
            maxLength: 100,
            decoration: InputDecoration(
              labelText: "자기소개",
              prefixIcon: Icon(Icons.person_outline),
              border: OutlineInputBorder(),
            ),
          ),

          //2. 슬라이더
          SizedBox(height: 10),
          Text('슬라이더 : ${ssVal}'),
          Slider(
            min: 20,
            max: 160,
            divisions: 20,
            value: ssVal,
            label: '${ssVal}이지',
            onChanged: (vv) {
              //vv : 슬라이더에서 선택한 값
              setState(() {
                ssVal = vv;
              });
            },
          ),

          SizedBox(height: 10),
          Text('구간 슬라이더 : ${rrVal.start} => ${rrVal.end}'),
          RangeSlider(
            min: 10,
            max: 100,
            //labels: RangeLabels('40부터', '60까지'),
            divisions: 10,
            labels: RangeLabels('${rrVal.start}부터', '${rrVal.end}까지'),
            //values: RangeValues(40, 60), //구간으로 표시
            values: rrVal, //구간으로 표시
            onChanged: (vv) {
              setState(() {
                rrVal = vv;
              });
            },
          ),

          SizedBox(height: 10),
          Text('별점 : ${starNum + 1}'),
          Row(
            children: List.generate(5, (i) {
              print(i);
              // 5개의 별(외곽선)
              // return IconButton(
              //   icon: Icon(Icons.star_border_outlined, color: Colors.amber),
              //   onPressed: () {},
              // );
              return IconButton(
                icon: Icon(
                  i <= starNum ? Icons.star : Icons.star_border_outlined,
                  color: Colors.amber,
                ),
                onPressed: () => setState(() => starNum = i),
              );
            }),
          ),

          SizedBox(height: 10),
          Text('드랍다운 : ${hobbyVal}'),
          DropdownButtonFormField(
            initialValue: hobbyVal, //초기값
            decoration: InputDecoration(
              labelText: "취미선택하세요",
              prefix: Icon(Icons.work_outline),
              border: OutlineInputBorder(),
            ),
            items: [
              DropdownMenuItem(value: "등산", child: Text("등산")),
              DropdownMenuItem(value: "코딩", child: Text("코딩")),
              DropdownMenuItem(value: "공부", child: Text("공부")),
              DropdownMenuItem(value: "개발", child: Text("개발")),
            ],
            onChanged: (vv) => setState(() => hobbyVal = vv),
            // 변경한 DropdownMenuItem 의 value 가 vv 로 들어옴
          ),

          SizedBox(height: 10),
          Text('Wrap : ${_rade}'),
          Wrap(
            spacing: 8, //가로간격
            runSpacing: 8, //세로간격 - 항목이 많아 다음행으로 배치되었을때 행과 행사이
            /*children: [
              FilterChip(label: Text("발라드"), onSelected: (vv) {}),
              FilterChip(
                label: Text("손라드"),
                onSelected: (vv) {},
                selected: true,
              ),
              FilterChip(
                label: Text("제라드"),
                onSelected: (vv) {},
                selected: false,
              ),
              FilterChip(
                label: Text("눈라드"),
                onSelected: (vv) {},
                selected: true,
              ),
            ], */
            children: _radeArr.map((ee) {
              return FilterChip(
                label: Text(ee),
                selected: _rade.contains(ee),
                onSelected: (vv) {
                  // vv : select 상태
                  //print("${ee} : ${vv}");
                  setState(() {
                    if (vv) {
                      //선택상태로 된다면
                      _rade.add(ee); //선택항목에 추가
                    } else {
                      //선택해제상태로 된다면
                      _rade.remove(ee); //선택항목에서 제거
                    }
                    print("${ee} : ${vv}, ${_rade}");
                  });
                },
              );
            }).toList(),
          ),

          SizedBox(height: 10),
          Text('Radio : ${_gender}'),
          RadioGroup(
            groupValue: _gender,
            onChanged: (vv) => setState(() => _gender = vv!),
            child: Row(
              children: [
                SizedBox(
                  width: 120,
                  child: RadioListTile(value: 'f', title: Text("여")),
                ),
                SizedBox(
                  width: 120,
                  child: RadioListTile(value: 'm', title: Text("남")),
                ),
              ],
            ),
          ),

          Divider(), // 수평선
          CheckboxListTile(
            title: Text("일용약관"),
            onChanged: (vv) => setState(() => _chk1 = vv ?? false),
            value: _chk1,
          ),
          CheckboxListTile(
            title: Text("이용약관"),
            onChanged: (vv) => setState(() => _chk2 = vv ?? false),
            value: _chk2,
          ),

          Divider(), // 수평선
          SwitchListTile(
            title: Text("이벤트 수신"),
            value: _eventChk,
            onChanged: (vv) => setState(() => _eventChk = vv ?? false),
          ),

          Divider(), // 수평선
          Expanded(
            //화면 가로 크기 전부 차지
            child: OutlinedButton.icon(
              icon: Icon(Icons.calendar_today_outlined),
              label: Text(
                _myDate == null
                    ? '날짜선택'
                    : '${_myDate!.year}-${_myDate!.month}-${_myDate!.day} (${weekTitle[_myDate!.weekday]})',
              ),
              onPressed: () async {
                // 눌렀을때 날짜 선택 픽커를 열고 선택하여 시간 대입

                // await 비동기 처리 ==> async 설정 필수
                final selDate = await showDatePicker(
                  context: context, //현재앱의 설정값
                  initialDate: _myDate ?? DateTime.now(), //기본날짜 ? 현재날짜
                  firstDate: DateTime(2010),
                  lastDate: DateTime(2030),
                );
                if (selDate != null) {
                  setState(() => _myDate = selDate);
                }
              },
            ),
          ),

          Divider(), // 수평선
          Expanded(
            //화면 가로 크기 전부 차지
            child: OutlinedButton.icon(
              icon: Icon(Icons.access_time),
              label: Text(_myTime == null ? '시간선택' : _myTime!.format(context)),
              onPressed: () async {
                // 눌렀을때 시간 선택 픽커를 열고 선택하여 시간 대입

                // await 비동기 처리 ==> async 설정 필수
                final selTime = await showTimePicker(
                  context: context, //현재앱의 설정값
                  initialTime: _myTime ?? TimeOfDay.now(), //초기시간
                );
                if (selTime != null) {
                  setState(() => _myTime = selTime);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
