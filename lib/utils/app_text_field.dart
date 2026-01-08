import 'all_imports.dart';

class AppTextField extends StatefulWidget {
  final String? title;
  final double? titleSpacing;
  final Color? titleColor;
  final Color? borderColor;
  final Color? focusBorderColor;
  final double? titleSize;
  final String? hintText;
  final String? counterText;
  final String? labelText;
  final bool? obscureText;
  final Widget? prefixIcon;
  final Widget? prefix;
  final Widget? suffixIcon;
  final Color? hintTextColor;
  final Color? textColor;
  final Color? cursorColor;
  final int? maxLines;
  final double? blurRadius;
  final FocusNode? focusNode;
  final int? minLines;
  final int? maxLength;
  final bool? readOnly;
  final TextInputAction? textInputAction;
  final TextInputType? keyboardType;
  final bool? enabled;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final Function()? onTap;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization? textCapitalization;
  final InputBorder? inputBorder;
  final EdgeInsetsGeometry? contentPadding;
  final Color? fillColor;
  final BoxConstraints? prefixIconConstraints;
  final double? borderRadius;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final TextAlignVertical? textAlignVertical;
  final double? elevation;
  final double? hintSize;
  final double? fontSize;
  final FontWeight? hintWeight;
  final FontWeight? fontWeight;
  final String? hintFamily;
  final InputBorder? border;

  AppTextField({
    super.key,
    this.inputFormatters,
    this.hintText,
    this.obscureText,
    this.borderColor,
    this.prefixIcon,
    this.suffixIcon,
    this.hintTextColor,
    this.textColor,
    this.maxLines,
    this.minLines,
    this.readOnly,
    this.prefix,
    this.textInputAction,
    this.keyboardType,
    this.enabled,
    this.controller,
    this.onChanged,
    this.onTap,
    this.textCapitalization,
    this.maxLength,
    this.counterText,
    this.title,
    this.titleSpacing,
    this.titleColor,
    this.titleSize,
    this.focusBorderColor,
    this.cursorColor,
    this.validator,
    this.inputBorder,
    this.focusNode,
    this.contentPadding,
    this.fillColor,
    this.prefixIconConstraints,
    this.borderRadius,
    this.margin,
    this.padding,
    this.textAlignVertical,
    this.elevation,
    this.blurRadius,
    this.hintSize,
    this.fontSize,
    this.hintWeight,
    this.fontWeight,
    this.labelText,
    this.hintFamily,
    this.border,
  });

  final regexToRemoveEmoji =
      r'(\u00a9|\u00ae|[\u2000-\u3300]|\ud83c[\ud000-\udfff]|\ud83d[\ud000-\udfff]|\ud83e[\ud000-\udfff])';

  final vehicleRegistrationRegex = RegExp(r'^[A-Z]{2}\d{2}[A-Z]{2}\d{4}$');
  final vehicleNumberRegex = RegExp(r'^[A-Za-z]{2}\d{2}[A-Za-z]{3}$');
  final drivingLicenseRegex = RegExp(r'^[A-Za-z]{2}\d{6}$');

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    _focusNode.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isFocused = _focusNode.hasFocus;
    return TextFormField(
      textAlignVertical: widget.textAlignVertical ?? TextAlignVertical.top,
      focusNode: widget.focusNode??_focusNode,
      inputFormatters: widget.inputFormatters,
      onTap: widget.onTap,
      textCapitalization: widget.textCapitalization ?? TextCapitalization.none,
      cursorColor: isFocused ? widget.cursorColor : Colors.black,
      onChanged: widget.onChanged,
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      enabled: widget.enabled,
      obscureText: widget.obscureText ?? false,
      obscuringCharacter: "*",
      readOnly: widget.readOnly ?? false,
      maxLines: widget.maxLines ?? 1,
      minLines: widget.minLines,
      maxLength: widget.maxLength,
      style: TextStyle(
        color: widget.textColor ?? Colors.black,
        fontWeight: widget.fontWeight ?? FontWeight.w500,
        fontSize: widget.fontSize ?? 14,
      ),

      autofocus: false,
      decoration: InputDecoration(
        alignLabelWithHint: true,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        labelText: widget.title?.tr,
        labelStyle: TextStyle(
          fontSize: AppTextSize.textSize12,
          color: AppColor.blackColor.withValues(alpha: 0.5),
          fontWeight: FontWeight.w500,
        ),
        counterText: widget.counterText,
        fillColor: widget.fillColor ?? Colors.transparent,
        filled: true,
        hintText: widget.hintText?.tr ?? "",

        hintStyle: TextStyle(
          color: widget.hintTextColor ?? Colors.black.withValues(alpha: 0.5),
          fontWeight: widget.hintWeight ?? FontWeight.w400,
          fontFamily: widget.hintFamily ?? "",
          fontSize: widget.hintSize ?? 14,
        ),
        border: widget.inputBorder ?? InputBorder.none,
        focusedBorder:
            widget.inputBorder ??
            OutlineInputBorder(
              borderSide: BorderSide(
                width: 0.2,
                color: widget.borderColor ?? Colors.black,
              ),
              borderRadius: BorderRadius.circular(widget.borderRadius ?? 14),
            ),
        enabledBorder:
            widget.inputBorder ??
            OutlineInputBorder(
              borderSide: BorderSide(
                width: 0.2,
                color: widget.borderColor ?? Colors.black,
              ),
              borderRadius: BorderRadius.circular(widget.borderRadius ?? 14),
            ),
        prefixIcon: widget.prefixIcon,
        prefix: widget.prefix,
        suffixIcon: widget.suffixIcon,
        contentPadding:
            widget.contentPadding ??
            const EdgeInsets.only(left: 13, right: 0, top: 17, bottom: 17),
      ),
    );
  }
}
