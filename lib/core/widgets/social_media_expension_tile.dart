import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:srp/config/colors/app_colors.dart';
import 'package:srp/config/images/app_images.dart';
import 'package:srp/generated/l10n.dart';

class SocialMediaExpansionTile extends StatefulWidget {
  final List<SocialMediaLink> socialMediaLinks;
  final Function(List<SocialMediaLink>)? onLinksChanged;
  final bool isExpanded;

  const SocialMediaExpansionTile({
    super.key,
    required this.socialMediaLinks,
    this.onLinksChanged,
    this.isExpanded = false,
  });

  @override
  State<SocialMediaExpansionTile> createState() =>
      _SocialMediaExpansionTileState();
}

class _SocialMediaExpansionTileState extends State<SocialMediaExpansionTile> {
  late List<SocialMediaLink> _socialMediaLinks;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _socialMediaLinks = List.from(widget.socialMediaLinks);
    _isExpanded = widget.isExpanded;
  }

  void _copyToClipboard(String text) {
    if (text.isNotEmpty) {
      Clipboard.setData(ClipboardData(text: text));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Copied to clipboard'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _updateLink(int index, String value) {
    setState(() {
      _socialMediaLinks[index] = _socialMediaLinks[index].copyWith(link: value);
    });
    widget.onLinksChanged?.call(_socialMediaLinks);
  }

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: Text(
        Localized.of(context).social_media,
        style: Theme.of(context).textTheme.displayLarge?.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 20,
            ),
      ),
      trailing: Icon(
        _isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
        color: AppColors.blue64748B,
      ),
      onExpansionChanged: (expanded) {
        setState(() {
          _isExpanded = expanded;
        });
      },
      children: [
        Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            children: [
              ..._socialMediaLinks.asMap().entries.map((entry) {
                final index = entry.key;
                final socialLink = entry.value;

                return Padding(
                  padding: EdgeInsets.only(bottom: 16.h),
                  child: Container(
                    height: 56.h,
                    decoration: BoxDecoration(
                      color: AppColors.greyF0F0F0,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: SvgPicture.asset(
                            socialLink.icon,
                            height: 24.h,
                            width: 24.w,
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () async {
                              final clipboardData =
                                  await Clipboard.getData('text/plain');
                              final pastedText = clipboardData?.text ?? '';

                              if (pastedText.isNotEmpty) {
                                _updateLink(index, pastedText);
                              }
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 8.w),
                              alignment: Alignment.centerLeft,
                              child: Text(
                                socialLink.link.isEmpty
                                    ? socialLink.placeholder
                                    : socialLink.link,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: socialLink.link.isEmpty
                                          ? AppColors.greyD0D0D0
                                          : AppColors.black080D1C,
                                      fontSize: 14,
                                    ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => _copyToClipboard(socialLink.link),
                          child: SvgPicture.asset(
                            AppImages.pasteIcon,
                            height: 24,
                            width: 24,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ],
    );
  }
}

class SocialMediaLink {
  final String platform;
  final String icon;
  final String placeholder;
  final String link;

  SocialMediaLink({
    required this.platform,
    required this.icon,
    required this.placeholder,
    this.link = '',
  });

  SocialMediaLink copyWith({
    String? platform,
    String? icon,
    String? placeholder,
    String? link,
  }) {
    return SocialMediaLink(
      platform: platform ?? this.platform,
      icon: icon ?? this.icon,
      placeholder: placeholder ?? this.placeholder,
      link: link ?? this.link,
    );
  }
}
