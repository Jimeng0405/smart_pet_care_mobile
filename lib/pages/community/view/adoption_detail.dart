import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/community_format.dart';
import 'package:smart_pet_care/pages/community/provider/adoption_notifier.dart';
import 'package:smart_pet_care/pages/community/repo/community_repo.dart';
import 'package:smart_pet_care/pages/community/view/widgets/community_actions.dart';
import 'package:smart_pet_care/pages/community/view/widgets/community_widgets.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/listing_actions.dart';

// one animal up for adoption : photos , name , age , health , temperament , care needs , area , and
//   others -> Apply to adopt (records the application + opens the chat)
//   poster -> applicants , Edit , Mark as adopted , Delete (once adopted : Delete only)
class AdoptionDetailPage extends ConsumerStatefulWidget {
  const AdoptionDetailPage({super.key});

  @override
  ConsumerState<AdoptionDetailPage> createState() => _AdoptionDetailPageState();
}

class _AdoptionDetailPageState extends ConsumerState<AdoptionDetailPage> {
  int? _id;
  AdoptionAnimal? _animal;
  // the poster's applicants , null while loading
  List<AdoptionApplication>? _applications;
  String? _error;
  bool _notFound = false;
  bool _busy = false;
  String? _fromChatId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_id != null) return;
    var args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map) {
      _fromChatId = args["from_chat"]?.toString();
      args = args["id"];
    }
    _id = args is int ? args : int.tryParse("$args");
    _load();
  }

  Future<void> _load() async {
    if (_id == null) {
      setState(() {
        _notFound = true;
        _error = "Animal not found";
      });
      return;
    }
    setState(() => _error = null);
    try {
      var animal = await CommunityRepo.adoption(_id!);
      if (!mounted) return;
      setState(() => _animal = animal);
      if (animal.isMine) _loadApplications();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _notFound = isCommunityNotFound(e);
        _error = communityErrorMessage(e);
      });
    }
  }

  Future<void> _loadApplications() async {
    try {
      var list = await CommunityRepo.applications(_id!);
      if (mounted) setState(() => _applications = list);
    } catch (_) {
      if (mounted) setState(() => _applications = const []);
    }
  }

  void _refreshList() => ref.read(adoptionProvider.notifier).refresh();

  Future<void> _apply() async {
    setState(() => _busy = true);
    var updated = await applyToAdopt(
      context,
      _animal!,
      fromChatId: _fromChatId,
    );
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (updated != null) _animal = updated;
    });
    // back from the chat : the poster may have approved me there
    if (updated != null) _load();
  }

  Future<void> _edit() async {
    var saved = await Navigator.of(context)
        .pushNamed(AppRoutesNames.ADOPTION_FORM, arguments: _animal);
    if (saved is AdoptionAnimal && mounted) {
      setState(() => _animal = saved);
      _refreshList();
    }
  }

  Future<void> _adopted() async {
    setState(() => _busy = true);
    var updated = await markAnimalAdopted(context, _animal!);
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (updated != null) _animal = updated;
    });
    if (updated != null) {
      _refreshList();
      _loadApplications();
    }
  }

  Future<void> _delete() async {
    if (await deleteAdoptionConfirmed(context, _animal!.id)) {
      _refreshList();
      if (mounted) Navigator.of(context).pop();
    }
  }

  // the poster opens the chat an applicant started
  Future<void> _chatWith(AdoptionApplication a) async {
    String chatId = DirectChat.postChatId(
      "adoption",
      _animal!.id,
      a.applicant.uid,
    );
    if (chatId == _fromChatId) {
      Navigator.of(context).pop();
      return;
    }
    await Navigator.of(context)
        .pushNamed(AppRoutesNames.CHAT_ROOM, arguments: chatId);
    // "Approve" in the chat marks it adopted , show that here too
    if (mounted) _load();
  }

  @override
  Widget build(BuildContext context) {
    var a = _animal;
    if (a == null) {
      return detailPlaceholder(
        error: _error,
        notFound: _notFound,
        notFoundTitle: "Animal not found",
        onRetry: _load,
      );
    }
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: RefreshIndicator(
        color: AppColors.primaryElement,
        onRefresh: _load,
        child: CustomScrollView(
          slivers: [
            PhotoHeader(
              photos: a.photos,
              actions: [
                // adopted : no menu , delete is the button at the bottom
                if (a.isMine && !a.isAdopted)
                  photoMenuButton(
                    items: {
                      "edit": "Edit listing",
                      "adopted": "Mark as adopted",
                      "delete": "Delete",
                    },
                    onSelected: (v) {
                      if (v == "edit") _edit();
                      if (v == "adopted") _adopted();
                      if (v == "delete") _delete();
                    },
                  ),
              ],
            ),
            SliverToBoxAdapter(child: _info(a)),
          ],
        ),
      ),
      bottomNavigationBar: _bottomBar(a),
    );
  }

  Widget? _banner(AdoptionAnimal a) {
    if (a.isMine && a.isAdopted) {
      return statusBanner(
        icon: Icons.favorite,
        color: adoptedColor,
        title: "ADOPTED",
        text: "${a.name} has found a home. Thank you for helping!",
      );
    }
    switch (a.myApplication) {
      case "approved":
        return statusBanner(
          icon: Icons.celebration_outlined,
          color: adoptedColor,
          title: "YOU'RE ADOPTING ${a.name.toUpperCase()}",
          text:
              "${a.poster?.name ?? "The poster"} approved you. Enjoy your new friend!",
        );
      case "declined":
        return statusBanner(
          icon: Icons.info_outline,
          color: AppColors.primarySecondaryElementText,
          title: "ADOPTED BY SOMEONE ELSE",
          text: "Thank you for applying. Other animals still need a home!",
        );
      case "pending":
        return statusBanner(
          icon: Icons.hourglass_top_rounded,
          color: AppColors.primaryElement,
          title: "APPLICATION SENT",
          text:
              "Chat with ${a.poster?.name ?? "the poster"} to introduce yourself and arrange a visit.",
        );
    }
    if (a.isAdopted) {
      return statusBanner(
        icon: Icons.favorite,
        color: adoptedColor,
        title: "ADOPTED",
        text: "${a.name} has already found a home.",
      );
    }
    return null;
  }

  Widget _info(AdoptionAnimal a) {
    var banner = _banner(a);
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ?banner,
          Row(
            children: [
              adoptionStatusBadge(a),
              SizedBox(width: 8.w),
              if (a.createdAt != null)
                Text(
                  postedText(a.createdAt!),
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.primarySecondaryElementText,
                  ),
                ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            a.name,
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.w800,
              color: AppColors.primaryText,
            ),
          ),
          SizedBox(height: 12.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 6.h,
            children: [
              infoTag(
                communitySpeciesIcon(a.species),
                communitySpeciesLabel(a.species),
              ),
              if (a.breed != null && a.breed!.isNotEmpty)
                infoTag(Icons.badge_outlined, a.breed!),
              infoTag(
                communityGenderIcon(a.gender),
                communityGenderLabel(a.gender),
              ),
              infoTag(Icons.cake_outlined, estimatedAge(a.ageMonths)),
            ],
          ),
          SizedBox(height: 4.h),
          Text(
            "Age is an estimate.",
            style: TextStyle(
              fontSize: 11.sp,
              color: AppColors.primarySecondaryElementText,
            ),
          ),
          sectionDivider(),
          sectionTitle("Health"),
          Wrap(
            spacing: 8.w,
            runSpacing: 6.h,
            children: [
              _yesNo("Vaccinated", a.vaccinated),
              _yesNo("Neutered / spayed", a.neutered),
            ],
          ),
          if (a.healthNotes != null && a.healthNotes!.isNotEmpty) ...[
            SizedBox(height: 10.h),
            bodyText(a.healthNotes),
          ],
          sectionDivider(),
          sectionTitle("Temperament"),
          a.temperament.isEmpty
              ? bodyText(null)
              : Wrap(
                  spacing: 8.w,
                  runSpacing: 6.h,
                  children: [
                    for (var t in a.temperament)
                      infoTag(
                        Icons.emoji_emotions_outlined,
                        temperamentLabel(t),
                        color: AppColors.primaryElement,
                      ),
                  ],
                ),
          sectionDivider(),
          sectionTitle("Care needs"),
          bodyText(a.careNeeds),
          sectionDivider(),
          sectionTitle("Location"),
          iconLine(
            Icons.location_on_outlined,
            a.distanceKm == null
                ? a.areaLabel
                : "${a.areaLabel} · ${distanceText(a.distanceKm!)} away",
            size: 14,
            color: AppColors.primaryText,
            maxLines: 2,
          ),
          SizedBox(height: 10.h),
          staticMap(
            a.point,
            zoom: 13.5,
            color: AppColors.primaryElement,
            showArea: true,
          ),
          SizedBox(height: 4.h),
          Text(
            "The exact spot is shared in the chat.",
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.primarySecondaryElementText,
            ),
          ),
          sectionDivider(),
          sectionTitle("Posted by"),
          if (a.poster != null) posterRow(a.poster!, isMe: a.isMine),
          if (a.isMine) ..._applicants(a),
        ],
      ),
    );
  }

  Widget _yesNo(String label, bool yes) => infoTag(
    yes ? Icons.check_circle_outline : Icons.cancel_outlined,
    "$label: ${yes ? 'Yes' : 'No'}",
    color: yes ? reunitedColor : AppColors.primarySecondaryElementText,
  );

  List<Widget> _applicants(AdoptionAnimal a) {
    var list = _applications;
    return [
      sectionDivider(),
      sectionTitle(list == null ? "Applicants" : "Applicants (${list.length})"),
      if (list == null)
        Padding(
          padding: EdgeInsets.all(12.w),
          child: Center(
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: AppColors.primaryElement,
            ),
          ),
        )
      else if (list.isEmpty)
        bodyText(
          null,
          empty: "No one has applied yet. People who apply will chat with you.",
        )
      else
        for (var app in list)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: userAvatar(app.applicant.avatar, app.applicant.name),
            title: Text(
              app.applicant.name,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(switch (app.status) {
              "approved" => "Approved · adopting ${a.name}",
              "declined" => "Declined",
              _ => "Waiting for your reply",
            }),
            trailing: IconButton(
              tooltip: "Chat",
              onPressed: () => _chatWith(app),
              icon: Icon(
                Icons.chat_bubble_outline,
                color: AppColors.primaryElement,
              ),
            ),
            onTap: () => _chatWith(app),
          ),
    ];
  }

  Widget? _bottomBar(AdoptionAnimal a) {
    if (a.isMine) {
      return detailBottomBar(
        a.isAdopted
            ? [
                secondaryButton(
                  "Delete listing",
                  Icons.delete_outline,
                  _delete,
                  color: AppColors.primaryElementError,
                ),
              ]
            : [
                secondaryButton("Edit", Icons.edit_outlined, _edit),
                SizedBox(width: 10.w),
                primaryButton(
                  "Adopted",
                  Icons.favorite_border,
                  _adopted,
                  busy: _busy,
                  color: adoptedColor,
                ),
              ],
      );
    }
    if (a.poster == null) return null;
    // applied (any status) : the chat stays open to talk
    if (a.myApplication != null) {
      return detailBottomBar([
        primaryButton(
          "Chat with ${a.poster!.name}",
          Icons.chat_bubble_outline,
          _apply,
          busy: _busy,
        ),
      ]);
    }
    if (a.isAdopted) return null;
    return detailBottomBar([
      primaryButton(
        "Apply to adopt",
        Icons.volunteer_activism_outlined,
        _apply,
        busy: _busy,
      ),
    ]);
  }
}
