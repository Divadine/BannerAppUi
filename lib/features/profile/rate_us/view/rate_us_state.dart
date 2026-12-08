class RateUsState {

  final int rating;
  final String? reason;

  const RateUsState({ this.rating = 3,  this.reason});

  RateUsState copyWith({String? reason, int? rating , bool clearReason = false,}) {
    return RateUsState(
        rating: rating ?? this.rating,
        reason: clearReason  ? null : (reason ?? this.reason),

    );
  }

}