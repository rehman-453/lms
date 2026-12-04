import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:lms/app/theme/app_colors.dart';
import 'package:lms/app/theme/app_text_styles.dart';

class CustomTextField extends StatelessWidget {
  final String? hintText;
  final String? labelText;

  final Widget? prefixIcon;
  final Widget? suffixIcon;

  final TextEditingController? textFieldController;
  final FocusNode? focusNode;

  final bool isObscure;
  final bool showBorder;
  final bool isNumberInput;
  final bool enabled;
  final bool readOnly;

  final Color? borderColor;
  final Color? fillColor;
  final Color? textColor;

  final TextInputType? keyboardType;
  final TextInputAction textInputAction;

  final String? Function(String?)? validator;
  final Function(String)? onChanged;
  final Function(String)? onFieldSubmitted;
  final VoidCallback? onTap;

  final int? maxLines;
  final int? maxLength;

  final TextStyle? counterStyle;

  final Iterable<String>? autofillHints;
  final TextCapitalization textCapitalization;

  final double? fontSize;
  final EdgeInsetsGeometry? contentPadding;

  const CustomTextField({
    super.key,
    this.hintText,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.textFieldController,
    this.focusNode,
    this.isObscure = false,
    this.showBorder = true,
    this.isNumberInput = false,
    this.enabled = true,
    this.readOnly = false,
    this.borderColor,
    this.fillColor,
    this.textColor,
    this.keyboardType,
    this.textInputAction = TextInputAction.next,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.onTap,
    this.maxLines = 1,
    this.maxLength,
    this.autofillHints,
    this.textCapitalization = TextCapitalization.none,
    this.fontSize = 14,
    this.contentPadding,
    this.counterStyle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final effectiveTextColor =
        textColor ??
        (enabled ? colors.onSurface : colors.onSurface.withValues(alpha: 0.55));

    return TextFormField(
      controller: textFieldController,
      focusNode: focusNode,
      obscureText: isObscure,
      enabled: enabled,
      readOnly: readOnly,
      autofillHints: autofillHints,
      textCapitalization: textCapitalization,

      keyboardType: isNumberInput
          ? TextInputType.number
          : keyboardType ?? TextInputType.text,

      textInputAction: textInputAction,
      validator: validator,
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      onTap: onTap,

      maxLines: isObscure ? 1 : maxLines,
      maxLength: maxLength,

      inputFormatters: isNumberInput
          ? [FilteringTextInputFormatter.digitsOnly]
          : null,

      // Typed text color
      style: AppTextStyles.body(
        size: fontSize ?? 14,
        color: effectiveTextColor,
      ),

      // Cursor and selection colors
      cursorColor: colors.primary,
      cursorWidth: 2,

      decoration: CustomInputDecoration(
        context: context,
        hintText: hintText,
        labelText: labelText,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        borderColor: borderColor,
        fillColor: fillColor,
        showBorder: showBorder,
        contentPadding: contentPadding,
        counterStyle: counterStyle,
        textColor: effectiveTextColor,
      ),
    );
  }
}

// Custom Input Decoration

class CustomInputDecoration extends InputDecoration {
  CustomInputDecoration({
    BuildContext? context,
    super.hintText,
    super.labelText,
    super.prefixIcon,
    super.suffixIcon,
    Color? borderColor,
    Color? fillColor,
    Color? textColor,
    bool showBorder = true,
    EdgeInsetsGeometry? contentPadding,
    TextStyle? counterStyle,
  }) : super(
         hintStyle: _hintStyle(context),
         labelStyle: _labelStyle(context),
         floatingLabelStyle: _floatingLabelStyle(context),
         errorStyle: _errorStyle(context),
         counterStyle: counterStyle ?? _counterStyle(context),
         filled: true,
         fillColor:
             fillColor ??
             (context != null
                 ? Theme.of(context).colorScheme.surface
                 : AppColors.white),

         contentPadding:
             contentPadding ??
             const EdgeInsets.symmetric(horizontal: 16, vertical: 18),

         border: showBorder
             ? _outlineBorder(context, borderColor: borderColor)
             : InputBorder.none,

         enabledBorder: showBorder
             ? _outlineBorder(context, borderColor: borderColor)
             : InputBorder.none,

         focusedBorder: showBorder
             ? _outlineBorder(
                 context,
                 borderColor: context != null
                     ? Theme.of(context).colorScheme.primary
                     : AppColors.primary,
                 width: 1.5,
               )
             : InputBorder.none,

         disabledBorder: showBorder
             ? _outlineBorder(context, borderColor: borderColor)
             : InputBorder.none,

         errorBorder: showBorder
             ? _outlineBorder(
                 context,
                 borderColor: context != null
                     ? Theme.of(context).colorScheme.error
                     : AppColors.error,
               )
             : InputBorder.none,

         focusedErrorBorder: showBorder
             ? _outlineBorder(
                 context,
                 borderColor: context != null
                     ? Theme.of(context).colorScheme.error
                     : AppColors.error,
                 width: 1.5,
               )
             : InputBorder.none,
       );

  static TextStyle _hintStyle(BuildContext? context) {
    if (context == null) {
      return AppTextStyles.body(size: 14, color: AppColors.textSecondary);
    }

    final theme = Theme.of(context);

    return (theme.textTheme.bodyMedium ?? const TextStyle()).copyWith(
      fontSize: 14,
      color: theme.colorScheme.onSurfaceVariant,
    );
  }

  static TextStyle _labelStyle(BuildContext? context) {
    if (context == null) {
      return AppTextStyles.body(size: 14, color: AppColors.textSecondary);
    }

    final theme = Theme.of(context);

    return (theme.textTheme.bodyMedium ?? const TextStyle()).copyWith(
      fontSize: 14,
      color: theme.colorScheme.onSurfaceVariant,
    );
  }

  static TextStyle _floatingLabelStyle(BuildContext? context) {
    if (context == null) {
      return AppTextStyles.body(size: 13, color: AppColors.primary);
    }

    final theme = Theme.of(context);

    return (theme.textTheme.bodyMedium ?? const TextStyle()).copyWith(
      fontSize: 13,
      color: theme.colorScheme.primary,
    );
  }

  static TextStyle _errorStyle(BuildContext? context) {
    if (context == null) {
      return AppTextStyles.body(size: 11, color: AppColors.error);
    }

    final theme = Theme.of(context);

    return (theme.textTheme.bodySmall ?? const TextStyle()).copyWith(
      fontSize: 11,
      color: theme.colorScheme.error,
    );
  }

  static TextStyle _counterStyle(BuildContext? context) {
    if (context == null) {
      return AppTextStyles.body(size: 11, color: AppColors.textSecondary);
    }

    final theme = Theme.of(context);

    return (theme.textTheme.bodySmall ?? const TextStyle()).copyWith(
      fontSize: 11,
      color: theme.colorScheme.onSurfaceVariant,
    );
  }

  static OutlineInputBorder _outlineBorder(
    BuildContext? context, {
    Color? borderColor,
    double width = 1,
  }) {
    final effectiveBorderColor =
        borderColor ??
        (context != null
            ? Theme.of(context).colorScheme.outline
            : AppColors.border);

    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: effectiveBorderColor, width: width),
    );
  }
}
