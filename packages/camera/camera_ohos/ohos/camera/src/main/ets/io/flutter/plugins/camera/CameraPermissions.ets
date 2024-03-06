interface PermissionsRegistry {
  addListener(): void
}

interface ResultCallback {
  onResult(errorCode: String, errorDescription: String): void
}

export class CameraPermissions implements PermissionsRegistry {
  addListener(): void {
    throw new Error('Method not implemented.')
  }
}



