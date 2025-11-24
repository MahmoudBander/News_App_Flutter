class ArticlesResponse {
  ArticlesResponse({
      this.instrument, 
      this.articles, 
      this.title, 
      this.url,});

  ArticlesResponse.fromJson(dynamic json) {
    instrument = json['Instrument'] != null ? Instrument.fromJson(json['Instrument']) : null;
    if (json['Articles'] != null) {
      articles = [];
      json['Articles'].forEach((v) {
        articles?.add(Articles.fromJson(v));
      });
    }
    title = json['Title'];
    url = json['Url'];
  }
  Instrument? instrument;
  List<Articles>? articles;
  String? title;
  String? url;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (instrument != null) {
      map['Instrument'] = instrument?.toJson();
    }
    if (articles != null) {
      map['Articles'] = articles?.map((v) => v.toJson()).toList();
    }
    map['Title'] = title;
    map['Url'] = url;
    return map;
  }

}

class Articles {
  Articles({
      this.title, 
      this.url,});

  Articles.fromJson(dynamic json) {
    title = json['Title'];
    url = json['Url'];
  }
  String? title;
  String? url;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Title'] = title;
    map['Url'] = url;
    return map;
  }

}

class Instrument {
  Instrument({
      this.name, 
      this.symbol, 
      this.price, 
      this.previousClosePrice, 
      this.changeInPercentage, 
      this.changeInAmount,});

  Instrument.fromJson(dynamic json) {
    name = json['Name'];
    symbol = json['Symbol'];
    price = json['Price'] != null ? Price.fromJson(json['Price']) : null;
    previousClosePrice = json['PreviousClosePrice'] != null ? PreviousClosePrice.fromJson(json['PreviousClosePrice']) : null;
    changeInPercentage = json['ChangeInPercentage'];
    changeInAmount = json['ChangeInAmount'] != null ? ChangeInAmount.fromJson(json['ChangeInAmount']) : null;
  }
  String? name;
  String? symbol;
  Price? price;
  PreviousClosePrice? previousClosePrice;
  num? changeInPercentage;
  ChangeInAmount? changeInAmount;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Name'] = name;
    map['Symbol'] = symbol;
    if (price != null) {
      map['Price'] = price?.toJson();
    }
    if (previousClosePrice != null) {
      map['PreviousClosePrice'] = previousClosePrice?.toJson();
    }
    map['ChangeInPercentage'] = changeInPercentage;
    if (changeInAmount != null) {
      map['ChangeInAmount'] = changeInAmount?.toJson();
    }
    return map;
  }

}

class ChangeInAmount {
  ChangeInAmount({
      this.amount, 
      this.currency,});

  ChangeInAmount.fromJson(dynamic json) {
    amount = json['Amount'];
    currency = json['Currency'];
  }
  num? amount;
  String? currency;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Amount'] = amount;
    map['Currency'] = currency;
    return map;
  }

}

class PreviousClosePrice {
  PreviousClosePrice({
      this.amount, 
      this.currency,});

  PreviousClosePrice.fromJson(dynamic json) {
    amount = json['Amount'];
    currency = json['Currency'];
  }
  num? amount;
  String? currency;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Amount'] = amount;
    map['Currency'] = currency;
    return map;
  }

}

class Price {
  Price({
      this.amount, 
      this.currency,});

  Price.fromJson(dynamic json) {
    amount = json['Amount'];
    currency = json['Currency'];
  }
  num? amount;
  String? currency;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Amount'] = amount;
    map['Currency'] = currency;
    return map;
  }

}