enum ProfileMode {
  private,
  professional,
}

extension ProfileModeX on ProfileMode {
  String get label {
    switch (this) {
      case ProfileMode.private:
        return 'Private';
      case ProfileMode.professional:
        return 'Professional';
    }
  }

  bool get isPrivate => this == ProfileMode.private;
}


