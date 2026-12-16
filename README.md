## Important Note – Flutter Version Compatibility

This project was developed using an older version of Flutter. Therefore, the following import is used throughout the project:

```
import 'package:flutter/material.dart';
```

If you are using a newer version of Flutter, this import may appear with a strike-through line, indicating that it is deprecated.

If you see this warning, replace the old import with the new import shown below:

```
import 'package:material_ui/material_ui.dart';
```

Make sure to update the import in all applicable Dart files throughout the project. Mixing old and new Material imports may cause errors while running the application.

New Flutter projects already include the `material_ui` package by default. If the package is missing from your `pubspec.yaml` file, run:

```
flutter pub add material_ui
```

**Note:** If you are using an older version of Flutter and the original import works without any warnings, you do not need to make these changes.

All other application code remains the same for this project's Material imports.
