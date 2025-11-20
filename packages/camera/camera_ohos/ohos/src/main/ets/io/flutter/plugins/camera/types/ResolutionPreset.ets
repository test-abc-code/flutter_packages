// Copyright (c) 2024 Huawei Device Co., Ltd.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE_HW file.
// Based on ResolutionPreset.java originally written by
// Copyright 2013 The Flutter Authors.

export enum ResolutionPreset {
  low,
  medium,
  high,
  veryHigh,
  ultraHigh,
  max,
}

export const ResolutionPreset_valueOf = (v: number): ResolutionPreset => {
  switch (v) {
    case ResolutionPreset.low:
      return ResolutionPreset.low;
    case ResolutionPreset.medium:
      return ResolutionPreset.medium;
    case ResolutionPreset.high:
      return ResolutionPreset.high;
    case ResolutionPreset.veryHigh:
      return ResolutionPreset.veryHigh;
    case ResolutionPreset.ultraHigh:
      return ResolutionPreset.ultraHigh;
    case ResolutionPreset.max:
      return ResolutionPreset.max;
    default:
      return ResolutionPreset.low;
  }
}
