 enum FocusMode {
  auto = 'auto',
  locked = 'locked',
}

const values = [FocusMode.auto, FocusMode.locked];

const getFocusModeForString = (modeStr: string): FocusMode | null => {
  for (let value of values) {
    if (value === modeStr) {
      return value;
    }
  }
  return null;
}

export { FocusMode, getFocusModeForString };