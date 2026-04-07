/*
 * Copyright (C) 2026 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
import { AbilityLifecycleCallback } from '@kit.AbilityKit';
import UIAbility from '@ohos.app.ability.UIAbility';
import common from '@ohos.app.ability.common';

export enum LifecycleState {
  INITIAL = 'INITIAL',
  ABILITY_CREATE = 'ABILITY_CREATE',
  ABILITY_FOREGROUND = 'ABILITY_FOREGROUND',
  ABILITY_BACKGROUND = 'ABILITY_BACKGROUND',
  ABILITY_DESTROY = 'ABILITY_DESTROY',
  WINDOW_STAGE_CREATE = 'WINDOW_STAGE_CREATE',
  WINDOW_STAGE_ACTIVE = 'WINDOW_STAGE_ACTIVE',
  WINDOW_STAGE_INACTIVE = 'WINDOW_STAGE_INACTIVE',
  WINDOW_STAGE_DESTROY = 'WINDOW_STAGE_DESTROY'
}

export type LifecycleObserver = (state: LifecycleState) => void;

class OhosAbilityLifecycleCallback extends AbilityLifecycleCallback {
  private readonly onStateChange: LifecycleObserver;

  constructor(onStateChange: LifecycleObserver) {
    super();
    this.onStateChange = onStateChange;
  }

  onAbilityCreate(): void {
    this.onStateChange(LifecycleState.ABILITY_CREATE);
  }

  onWindowStageCreate(): void {
    this.onStateChange(LifecycleState.WINDOW_STAGE_CREATE);
  }

  onAbilityForeground(): void {
    this.onStateChange(LifecycleState.ABILITY_FOREGROUND);
  }

  onWindowStageActive(): void {
    this.onStateChange(LifecycleState.WINDOW_STAGE_ACTIVE);
  }

  onWindowStageInactive(): void {
    this.onStateChange(LifecycleState.WINDOW_STAGE_INACTIVE);
  }

  onAbilityBackground(): void {
    this.onStateChange(LifecycleState.ABILITY_BACKGROUND);
  }

  onWindowStageDestroy(): void {
    this.onStateChange(LifecycleState.WINDOW_STAGE_DESTROY);
  }

  onAbilityDestroy(): void {
    this.onStateChange(LifecycleState.ABILITY_DESTROY);
  }
}

export default class OhosLifecycle {
  private static applicationContext: common.ApplicationContext | null = null;
  private static trackerCallbackId: number | null = null;
  private static latestState: LifecycleState = LifecycleState.INITIAL;
  private static readonly instances: Set<WeakRef<OhosLifecycle>> = new Set();

  private currentState: LifecycleState = LifecycleState.INITIAL;
  private readonly observers: Set<LifecycleObserver> = new Set();
  private readonly ability: UIAbility;
  private weakRef: WeakRef<OhosLifecycle>;

  constructor(ability: UIAbility) {
    this.ability = ability;
    this.currentState = OhosLifecycle.latestState === LifecycleState.INITIAL
      ? LifecycleState.ABILITY_CREATE
      : OhosLifecycle.latestState;
    this.weakRef = new WeakRef(this);
    OhosLifecycle.instances.add(this.weakRef);
  }

  static initializeTracking(applicationContext: common.ApplicationContext): void {
    if (OhosLifecycle.trackerCallbackId != null) {
      return;
    }
    OhosLifecycle.applicationContext = applicationContext;
    OhosLifecycle.trackerCallbackId = applicationContext.on(
      'abilityLifecycle',
      new OhosAbilityLifecycleCallback((state: LifecycleState): void => {
        OhosLifecycle.latestState = state;
        OhosLifecycle.instances.forEach((weakRef: WeakRef<OhosLifecycle>) => {
          const instance = weakRef.deref();
          if (instance) {
            instance.handleStateChange(state);
          } else {
            OhosLifecycle.instances.delete(weakRef);
          }
        });
      })
    );
  }

  static disposeTracking(): void {
    if (OhosLifecycle.applicationContext != null && OhosLifecycle.trackerCallbackId != null) {
      OhosLifecycle.applicationContext.off('abilityLifecycle', OhosLifecycle.trackerCallbackId);
    }
    OhosLifecycle.applicationContext = null;
    OhosLifecycle.trackerCallbackId = null;
    OhosLifecycle.latestState = LifecycleState.INITIAL;
  }

  getAbility(): UIAbility {
    return this.ability;
  }

  getCurrentState(): LifecycleState {
    return this.currentState;
  }

  addObserver(observer: LifecycleObserver): void {
    this.observers.add(observer);
    observer(this.currentState);
  }

  removeObserver(observer: LifecycleObserver): void {
    this.observers.delete(observer);
  }

  dispose(): void {
    OhosLifecycle.instances.delete(this.weakRef);
    this.observers.clear();
  }

  toString(): string {
    return `OhosLifecycle(state=${this.currentState})`;
  }

  handleStateChange(nextState: LifecycleState): void {
    if (this.currentState === nextState) {
      return;
    }
    this.currentState = nextState;
    this.observers.forEach((observer: LifecycleObserver) => {
      observer(nextState);
    });
  }
}
