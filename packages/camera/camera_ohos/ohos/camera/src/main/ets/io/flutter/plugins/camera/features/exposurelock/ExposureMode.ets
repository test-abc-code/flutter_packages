enum ExposureMode {
  auto = 'auto',
  locked = 'locked',
}


const values = [ExposureMode.auto, ExposureMode.locked];

const getExposureModeForString = (modeStr: string): ExposureMode | null => {
  for (let value of values) {
    if (value === modeStr) {
      return value;
    }
  }
  return null;
}

export { ExposureMode, getExposureModeForString };