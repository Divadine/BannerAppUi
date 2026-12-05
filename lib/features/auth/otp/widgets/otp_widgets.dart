import 'package:banner_app/core/constants/enum/verification_type.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';



class OtpWidget extends StatefulWidget {
  final OTPType type;
  final String maskedValue;
  final bool hasError;
  final int resendSeconds;
  final ValueChanged<String> onChanged;
  final VoidCallback onResend;

  const OtpWidget({
    super.key,
    required this.type,
    required this.maskedValue,
    required this.onChanged,
    required this.onResend,
    this.hasError = false,
    this.resendSeconds = 0,
  });

  @override
  State<OtpWidget> createState() => _OtpWidgetState();
}

class _OtpWidgetState extends State<OtpWidget> {
  static const _length = 4;
  static const _sentinel = '0';

  final _controller = TextEditingController(text: _sentinel);
  final _focusNode = FocusNode();
  final List<String> _digits = List.filled(_length, '');
  int _active = 0;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      if (_focusNode.hasFocus) _resetField();
      setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _resetField() {
    _controller.value = const TextEditingValue(
      text: _sentinel,
      selection: TextSelection.collapsed(offset: 1),
    );
  }

  void _onInput(String value) {
    if (value.length > _sentinel.length) {
      final typed = value.substring(_sentinel.length);
      for (final ch in typed.split('')) {
        _digits[_active] = ch;
        if (_active < _length - 1) _active++;
      }
    } else if (value.isEmpty) {
      if (_digits[_active].isNotEmpty) {
        _digits[_active] = '';
      } else if (_active > 0) {
        _active--;
        _digits[_active] = '';
      }
    }
    _resetField();
    setState(() {});
    widget.onChanged(_digits.join());
  }

  void _onBoxTap(int i) {
    setState(() => _active = i);
    _focusNode.requestFocus();
    SystemChannels.textInput.invokeMethod('TextInput.show');
  }

  String get _time {
    final m = (widget.resendSeconds ~/ 60).toString().padLeft(2, '0');
    final s = (widget.resendSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  Color _borderColor({required bool filled, required bool isActive}) {
    if (widget.hasError && filled) return AppColors.redBorder;
    if (filled || isActive) return AppColors.primaryButton;
    return AppColors.textFieldBorder;
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = widget.type == OTPType.mobile;

    return Column(
      children: [
        const AppText(
          text: 'Verify OTP',
          fontSize: 20,
          fontWeight: FontWeight.w500,
        ),
        const SizedBox(height: 12),
        AppText(
          text: isMobile
              ? 'Enter the OTP sent to your mobile number.'
              : "We've sent a 6-digit verification code to your email address.",
          fontSize: 15,
          fontWeight: FontWeight.w400,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        AppText(
          text: widget.maskedValue,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
        const SizedBox(height: 24),

        Stack(
          alignment: Alignment.center,
          children: [
            TextFieldTapRegion(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 14,
                children: List.generate(_length, (i) {
                  final filled = _digits[i].isNotEmpty;
                  final isActive = _focusNode.hasFocus && _active == i;

                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _onBoxTap(i),
                    child: Container(
                      width: 55,
                      height: 55,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: _borderColor(filled: filled, isActive: isActive),
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (filled)
                            AppText(
                              text: _digits[i],
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          if (isActive) ...[
                            if (filled) const SizedBox(width: 2),
                            Container(
                              width: 1.5,
                              height: 24,
                              color: AppColors.primaryButton,
                            ),
                          ],
                        ],
                      ),

                    ),
                  );
                }),
              ),
            ),

            Opacity(
              opacity: 0,
              child: SizedBox(
                width: 1,
                height: 1,
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  keyboardType: TextInputType.number,
                  showCursor: false,
                  enableInteractiveSelection: false,
                  autofillHints: const [AutofillHints.oneTimeCode],
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: _onInput,
                  onTapOutside: (_) => _focusNode.unfocus(),
                  decoration: const InputDecoration(
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                    counterText: '',
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
          ],
        ),

        if (widget.hasError) ...[
          const SizedBox(height: 16),
          const AppText(
            text: 'Invalid OTP. Please try again.',
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.redBorder,
          ),
        ],

        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const AppText(
              text: "Didn't receive the code?",
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
            widget.resendSeconds > 0
                ? AppText(
              text: 'Resend in $_time',
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.primaryButton,
            )
                : GestureDetector(
              onTap: widget.onResend,
              child: AppText(
                text: 'Resend',
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.primaryButton,
              ),
            ),
          ],
        ).padRight(25).padLeft(25),
      ],
    );
  }
}