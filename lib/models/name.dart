class Name {
  String email, name;
  Name(this.name, this.email);
  factory Name.fromJson(json) {
    return Name(json['name'], json['email']);
  }
}
