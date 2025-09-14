import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppDropdown<T> extends StatelessWidget {
  final List<T> items;
  final bool? isSearchable;
  final String hintTextOnButton;
  final Widget? prefixIcon;

  const AppDropdown({
    super.key,
    this.items=const[],
    this.isSearchable,
    required this.hintTextOnButton, this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.5,
      child: DropdownSearch<T>(
        popupProps: PopupProps.menu(
          searchFieldProps: const TextFieldProps(
              decoration: InputDecoration(hintText: 'search country')),
          showSearchBox: isSearchable ?? false,
          showSelectedItems: true,
        ),
        items: items,
        dropdownDecoratorProps: DropDownDecoratorProps(
            dropdownSearchDecoration: InputDecoration(
                prefixIconColor: Colors.black,
                isDense: true,
                prefixIcon:prefixIcon,
                border: InputBorder.none,
                disabledBorder: InputBorder.none,
                hintStyle: theme.textTheme.titleLarge,
                hintText: hintTextOnButton)),
      ),
    );
  }
}
