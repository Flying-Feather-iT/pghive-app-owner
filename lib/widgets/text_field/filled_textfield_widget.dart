import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pghive/themes/colors.dart';
import 'package:pghive/utils/extension/reg_ex.dart';

class FilledTextFieldWidget extends StatefulWidget {
  final TextEditingController controller;
  final TextCapitalization? textCapitalization;
  final TextInputAction? textInputAction;
  final bool? obscureText, showLabel, filled;
  final void Function(String)? onChanged;
  final String? label, hintText;
  final TextInputType? inputType;
  final String? regExp;
  final int? maxLength;

  const FilledTextFieldWidget({
    super.key,
    required this.controller,
    this.textCapitalization = TextCapitalization.sentences,
    this.textInputAction = TextInputAction.next,
    this.obscureText = false,
    this.showLabel = false,
    this.label = "",
    this.onChanged,
    this.filled = true,
    this.hintText = "",
    this.inputType = TextInputType.text,
    this.regExp = InputValidatorRegEx.name,
    this.maxLength = 30,
  });

  @override
  State<FilledTextFieldWidget> createState() => _FilledTextFieldWidgetState();
}

class _FilledTextFieldWidgetState extends State<FilledTextFieldWidget> {
  bool showPass = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.showLabel!) ...[
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(
              widget.label!,
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(),
            ),
          ),
        ],
        ClipRRect(
          borderRadius: BorderRadius.circular(widget.filled! ? 8 : 0),
          child: SizedBox(
            height: 50,
            child: TextFormField(
              controller: widget.controller,
              textCapitalization: widget.textCapitalization!,
              textInputAction: widget.textInputAction,
              cursorColor: AppColors.primary.withValues(alpha: 0.5),
              keyboardType: widget.inputType,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.allow(RegExp(widget.regExp!)),
                FilteringTextInputFormatter.deny('  '),
              ],
              decoration: InputDecoration(
                counter: null,
                counterText: "",
                hintText: widget.hintText!,
                hintStyle: Theme.of(
                  context,
                ).textTheme.bodyMedium!.copyWith(color: AppColors.hintColor),
                contentPadding:
                    widget.filled!
                        ? null
                        : const EdgeInsets.only(left: 11, top: 5, bottom: 5),
                border:
                    widget.filled!
                        ? InputBorder.none
                        : const OutlineInputBorder(
                          borderSide: BorderSide(width: 0.5),
                          gapPadding: 0,
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                        ),
                filled: widget.filled,
                fillColor: AppColors.darkBackground,
              ),
              maxLength: widget.maxLength,
              onChanged: (String value) {
                widget.onChanged!(value);
              },
            ),
          ),
        ),
      ],
    );
  }
}
