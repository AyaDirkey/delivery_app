import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/shared/box_shadow.dart';
import 'package:frontend/data/model/page_model.dart';

class CustomPageNavigator extends StatelessWidget {
  final PageModel pageModel;
  final void Function(String) goToPage;
  const CustomPageNavigator(
      {super.key, required this.pageModel, required this.goToPage});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      alignment: Alignment.center,
      margin: const EdgeInsets.symmetric(vertical: 20),
      height: 40,
      decoration: BoxDecoration(
          color: AppColor.tileColor,
          boxShadow: [
            appBoxShadow(),
          ],
          borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if(pageModel.currPage! > 2)
          Text(
            "1",
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          CustomPageNavigatorIconButton(
            condition: pageModel.currPage! > 2,
            icon: Icons.keyboard_double_arrow_left_rounded,
            onPressed: () {
              goToPage(pageModel.firstPageUrl!);
            },
          ),
          CustomPageNavigatorIconButton(
            condition: pageModel.prevPageUrl != null,
            icon: Icons.keyboard_arrow_left_rounded,
            onPressed: () {
              goToPage(pageModel.prevPageUrl!);
            },
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              "${pageModel.currPage}",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),

          CustomPageNavigatorIconButton(
            condition: pageModel.nextPageUrl != null,
            icon: Icons.keyboard_arrow_right_rounded,
            onPressed: () {
              goToPage(pageModel.nextPageUrl!);
            },
          ),
          CustomPageNavigatorIconButton(
            condition: pageModel.currPage! < pageModel.lastPage! - 1,
            icon: Icons.keyboard_double_arrow_right_rounded,
            onPressed: () {
              goToPage(pageModel.lastPageUrl!);
            },
          ),
          if(pageModel.currPage! < pageModel.lastPage! - 1)
          Text(
            "${pageModel.lastPage}",
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class CustomPageNavigatorIconButton extends StatelessWidget {
  final bool condition;
  final void Function()? onPressed;
  final IconData icon;
  const CustomPageNavigatorIconButton(
      {super.key, required this.condition, this.onPressed, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: 30,
      child: condition
          ? InkWell(
              onTap: onPressed,
              child: Icon(
                icon,
              ),
            )
          : null,
    );
  }
}
