class task {
  String title;
  bool iscompleted;
  DateTime createat;
  task({required this.title, this.iscompleted = false, DateTime? createat})
    : createat = createat ?? DateTime.now();
}
