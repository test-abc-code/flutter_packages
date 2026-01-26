// Copyright 2013 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:pigeon/src/arkts/arkts_generator.dart';
import 'package:pigeon/src/ast.dart';
import 'package:test/test.dart';

import 'dart_generator_test.dart';

final Class emptyClass = Class(
  name: 'className',
  fields: <NamedType>[
    NamedType(
      name: 'namedTypeName',
      type: const TypeDeclaration(baseName: 'baseName', isNullable: false),
    ),
  ],
);

final Enum emptyEnum = Enum(
  name: 'enumName',
  members: <EnumMember>[EnumMember(name: 'enumMemberName')],
);

void main() {
  test('gen one class', () {
    final classDefinition = Class(
      name: 'Foobar',
      fields: <NamedType>[
        NamedType(
          type: const TypeDeclaration(baseName: 'int', isNullable: true),
          name: 'field1',
        ),
        NamedType(
          type: const TypeDeclaration(baseName: 'String', isNullable: false),
          name: 'field2',
        ),
      ],
    );
    final root = Root(
      apis: <Api>[],
      classes: <Class>[classDefinition],
      enums: <Enum>[],
    );
    final sink = StringBuffer();
    const arktsOptions = InternalArkTSOptions(arkTSOut: '');
    const generator = ArkTSGenerator();
    generator.generate(
      arktsOptions,
      root,
      sink,
      dartPackageName: DEFAULT_PACKAGE_NAME,
    );
    final code = sink.toString();
    expect(code, contains('export class Foobar'));
    expect(code, contains('private field1?: number'));
    expect(code, contains('private field2?: string'));
    expect(code, contains('getField1(): number | undefined'));
    expect(code, contains('getField2(): string | undefined'));
    expect(code, contains('toList(): Object[]'));
    expect(code, contains('static fromList(arr: Object[]): Foobar'));
  });

  test('gen one enum', () {
    final anEnum = Enum(
      name: 'Foobar',
      members: <EnumMember>[
        EnumMember(name: 'one'),
        EnumMember(name: 'two'),
      ],
    );
    final root = Root(apis: <Api>[], classes: <Class>[], enums: <Enum>[anEnum]);
    final sink = StringBuffer();
    const arktsOptions = InternalArkTSOptions(arkTSOut: '');
    const generator = ArkTSGenerator();
    generator.generate(
      arktsOptions,
      root,
      sink,
      dartPackageName: DEFAULT_PACKAGE_NAME,
    );
    final code = sink.toString();
    expect(code, contains('export enum Foobar'));
    expect(code, contains('ONE'));
    expect(code, contains('TWO'));
  });

  test('gen class with enum', () {
    final root = Root(
      apis: <Api>[],
      classes: <Class>[
        Class(
          name: 'Bar',
          fields: <NamedType>[
            NamedType(
              name: 'field1',
              type: TypeDeclaration(
                baseName: 'enumName',
                isNullable: false,
              ),
            ),
          ],
        ),
      ],
      enums: <Enum>[emptyEnum],
    );
    final sink = StringBuffer();
    const arktsOptions = InternalArkTSOptions(arkTSOut: '');
    const generator = ArkTSGenerator();
    generator.generate(
      arktsOptions,
      root,
      sink,
      dartPackageName: DEFAULT_PACKAGE_NAME,
    );
    final code = sink.toString();
    expect(code, contains('export class Bar'));
    expect(code, contains('private field1?: enumName'));
    expect(code, contains('getField1(): enumName | undefined'));
  });

  test('gen HostApi', () {
    final root = Root(
      apis: <Api>[
        Api(
          name: 'Bar',
          location: ApiLocation.host,
          methods: <Method>[
            Method(
              name: 'bar',
              returnType: const TypeDeclaration(baseName: 'int', isNullable: false),
              arguments: <NamedType>[
                NamedType(
                  name: 'foo',
                  type: const TypeDeclaration(baseName: 'String', isNullable: false),
                ),
              ],
            ),
          ],
        ),
      ],
      classes: <Class>[],
      enums: <Enum>[],
    );
    final sink = StringBuffer();
    const arktsOptions = InternalArkTSOptions(arkTSOut: '');
    const generator = ArkTSGenerator();
    generator.generate(
      arktsOptions,
      root,
      sink,
      dartPackageName: DEFAULT_PACKAGE_NAME,
    );
    final code = sink.toString();
    expect(code, contains('export abstract class Bar'));
    expect(code, contains('abstract bar(foo: string ): number;'));
    expect(code, contains('static setup(binaryMessenger: BinaryMessenger'));
    expect(code, contains('static getCodec(): MessageCodec<Object>'));
  });

  test('gen FlutterApi', () {
    final root = Root(
      apis: <Api>[
        Api(
          name: 'Bar',
          location: ApiLocation.flutter,
          methods: <Method>[
            Method(
              name: 'bar',
              returnType: const TypeDeclaration(baseName: 'int', isNullable: false),
              arguments: <NamedType>[
                NamedType(
                  name: 'foo',
                  type: const TypeDeclaration(baseName: 'String', isNullable: false),
                ),
              ],
            ),
          ],
        ),
      ],
      classes: <Class>[],
      enums: <Enum>[],
    );
    final sink = StringBuffer();
    const arktsOptions = InternalArkTSOptions(arkTSOut: '');
    const generator = ArkTSGenerator();
    generator.generate(
      arktsOptions,
      root,
      sink,
      dartPackageName: DEFAULT_PACKAGE_NAME,
    );
    final code = sink.toString();
    expect(code, contains('export class Bar'));
    expect(code, contains('binaryMessenger: BinaryMessenger'));
    expect(code, contains('bar('));
    expect(code, contains('string'));
    expect(code, contains('callback: Reply<number>'));
    expect(code, contains('static getCodec(): MessageCodec<Object>'));
  });

  test('gen imports', () {
    final root = Root(
      apis: <Api>[],
      classes: <Class>[],
      enums: <Enum>[],
    );
    final sink = StringBuffer();
    const arktsOptions = InternalArkTSOptions(arkTSOut: '');
    const generator = ArkTSGenerator();
    generator.generate(
      arktsOptions,
      root,
      sink,
      dartPackageName: DEFAULT_PACKAGE_NAME,
    );
    final code = sink.toString();
    expect(code, contains("import StandardMessageCodec from '@ohos/flutter_ohos"));
    expect(code, contains("import BasicMessageChannel"));
    expect(code, contains("import { BinaryMessenger"));
    expect(code, contains("import MessageCodec"));
    expect(code, contains("import { ByteBuffer }"));
  });

  test('gen with copyright header', () {
    final root = Root(
      apis: <Api>[],
      classes: <Class>[],
      enums: <Enum>[],
    );
    final sink = StringBuffer();
    const arktsOptions = InternalArkTSOptions(
      arkTSOut: '',
      copyrightHeader: <String>['Copyright 2024', 'Test Header'],
    );
    const generator = ArkTSGenerator();
    generator.generate(
      arktsOptions,
      root,
      sink,
      dartPackageName: DEFAULT_PACKAGE_NAME,
    );
    final code = sink.toString();
    expect(code, contains('/*'));
    expect(code, contains('* Copyright 2024'));
    expect(code, contains('* Test Header'));
    expect(code, contains('*/'));
  });
}
