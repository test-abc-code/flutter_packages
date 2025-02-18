// Copyright (c) 2024 Huawei Device Co., Ltd.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE_HW file.
// Based on CameraState.java originally written by
// Copyright 2013 The Flutter Authors.

export enum CameraState {
  STATE_PREVIEW,

  STATE_WAITING_FOCUS,

  STATE_WAITING_PRECAPTURE_START,

  STATE_WAITING_PRECAPTURE_DONE,

  STATE_CAPTURING,
}