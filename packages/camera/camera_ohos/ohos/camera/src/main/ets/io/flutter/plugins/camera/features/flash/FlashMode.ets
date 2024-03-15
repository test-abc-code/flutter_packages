enum FlashMode {
  off = 'off',
  auto = 'auto',
  always = 'always',
  torch = 'torch',
}

const values = [FlashMode.off, FlashMode.auto, FlashMode.always, FlashMode.torch];

const getFlashModeForString = (modeStr: string): FlashMode | null => {
  for (let value of values) {
    if (value === modeStr) {
      return value;
    }
  }
  return null;
}

export { FlashMode, getFlashModeForString };