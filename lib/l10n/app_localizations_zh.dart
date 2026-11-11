// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => '智能宠物护理';

  @override
  String get tryAgain => '重试';

  @override
  String get maintenanceTitle => '系统维护中';

  @override
  String get maintenanceMessage => 'Smart Pet Care 正在维护中，请稍后再试。';

  @override
  String get pullDownToRefresh => '下拉刷新';

  @override
  String get sectionOffTitle => '暂时无法使用';

  @override
  String get sectionOffMessage => '此功能暂时关闭，请稍后再试。';

  @override
  String get ok => '好的';

  @override
  String get cancel => '取消';

  @override
  String get done => '完成';

  @override
  String get save => '保存';

  @override
  String get edit => '编辑';

  @override
  String get details => '详情';

  @override
  String get delete => '删除';

  @override
  String get continueLabel => '继续';

  @override
  String get comingSoon => '即将推出';

  @override
  String notAvailableYet(String feature) {
    return '$feature暂未开放。';
  }

  @override
  String get somethingWentWrong => '出了点问题';

  @override
  String get cannotConnect => '无法连接服务器，请重试';

  @override
  String get noInternet => '没有网络连接，请重试';

  @override
  String get tooManyRequests => '请求过多，请稍后再试';

  @override
  String get email => '电子邮件';

  @override
  String get emailHint => '请输入电子邮件地址';

  @override
  String get emailEmpty => '请输入电子邮件';

  @override
  String get emailInvalid => '请输入有效的电子邮件地址';

  @override
  String get password => '密码';

  @override
  String get passwordHint => '请输入密码';

  @override
  String get passwordEmpty => '请输入密码';

  @override
  String get welcomeTitle1 => '欢迎来到智能宠物护理';

  @override
  String get welcomeSubtitle1 => '宠物所需的一切，尽在一处。让我们一起给它们最好的照顾';

  @override
  String get welcomeTitle2 => '值得信赖的兽医服务';

  @override
  String get welcomeSubtitle2 => '查找附近的兽医、预约就诊，并记录宠物的健康档案';

  @override
  String get welcomeTitle3 => '宠物商城';

  @override
  String get welcomeSubtitle3 => '随时随地为宠物选购食物、玩具和用品';

  @override
  String get next => '下一步';

  @override
  String get getStarted => '开始使用';

  @override
  String get login => '登录';

  @override
  String get register => '注册';

  @override
  String get otherSignInOptions => '或选择其他登录方式';

  @override
  String get forgotPasswordLink => '忘记密码？';

  @override
  String get incorrectEmailOrPassword => '电子邮件或密码错误';

  @override
  String verificationEmailResent(String email) {
    return '新的验证邮件已发送至 $email';
  }

  @override
  String get mustVerifyEmail => '请先验证您的电子邮件地址';

  @override
  String get couldNotSendEmail => '无法发送邮件，请重试';

  @override
  String resetLinkSent(String email) {
    return '如果 $email 已注册，重置链接已发送';
  }

  @override
  String get googleLoginFailed => 'Google 登录失败，请重试';

  @override
  String get emailUsedByOtherMethod => '此电子邮件已通过其他方式注册';

  @override
  String get forgotPasswordTitle => '忘记密码？';

  @override
  String get forgotPasswordBody => '输入您的电子邮件，我们会发送重置密码的链接。';

  @override
  String get sendResetLink => '发送重置链接';

  @override
  String get backToLogin => '返回登录';

  @override
  String get verifyEmailTitle => '验证您的电子邮件';

  @override
  String get verifyEmailBody => '请打开我们发送的验证邮件，确认账户后再登录。';

  @override
  String get resendEmail => '重新发送邮件';

  @override
  String get registerSubtitle => '填写以下资料，免费注册';

  @override
  String get username => '用户名';

  @override
  String get usernameHint => '请输入用户名';

  @override
  String get confirmPassword => '确认密码';

  @override
  String get nameEmpty => '请输入姓名';

  @override
  String get nameTooShort => '姓名太短';

  @override
  String get passwordRule => '密码至少 8 个字符，并包含字母和数字';

  @override
  String get passwordMismatch => '两次输入的密码不一致';

  @override
  String get registerEmailSent => '验证邮件已发送，请打开邮件确认您的身份';

  @override
  String get emailAlreadyUsed => '此电子邮件地址已被注册';

  @override
  String get emailBadlyFormatted => '电子邮件地址格式不正确';

  @override
  String get passwordTooWeak => '密码强度太弱';

  @override
  String get registerFailed => '注册失败，请重试';

  @override
  String get phoneLogin => '手机登录';

  @override
  String codeSentTo(String phone) {
    return '请输入发送至 $phone 的 6 位验证码';
  }

  @override
  String get weWillSendCode => '我们会向您的手机发送验证码';

  @override
  String get verificationCode => '验证码';

  @override
  String get codeHint => '请输入 6 位验证码';

  @override
  String get phoneNumber => '手机号码';

  @override
  String get phoneHint => '请输入手机号码';

  @override
  String get changeNumber => '更换号码';

  @override
  String get resendCode => '重新发送验证码';

  @override
  String get verify => '验证';

  @override
  String get sendCode => '发送验证码';

  @override
  String get mobileEmpty => '请输入手机号码';

  @override
  String get mobileInvalid => '请输入有效的手机号码';

  @override
  String get phoneInvalid => '此手机号码无效';

  @override
  String get tooManyAttempts => '尝试次数过多，请稍后再试';

  @override
  String get sendCodeFailed => '验证码发送失败，请重试';

  @override
  String codeSentToast(String phone) {
    return '验证码已发送至 $phone';
  }

  @override
  String get enterSixDigitCode => '请输入 6 位验证码';

  @override
  String get codeIncorrect => '验证码错误';

  @override
  String get codeExpired => '验证码已过期，请重新发送';

  @override
  String get phoneLoginFailed => '手机登录失败，请重试';

  @override
  String get permissionsTitle => '权限';

  @override
  String get permissionsIntro => '智能宠物护理需要以下权限才能正常使用：';

  @override
  String get notifications => '通知';

  @override
  String get notificationsPermissionDesc => '接收喂食、疫苗和兽医预约提醒';

  @override
  String get location => '位置';

  @override
  String get locationPermissionDesc => '查找附近的兽医、诊所和宠物店';

  @override
  String get changeAnytime => '您可以随时在设置中更改。';

  @override
  String get tabHome => '首页';

  @override
  String get tabSearch => '搜索';

  @override
  String get tabPlay => '娱乐';

  @override
  String get tabMessage => '消息';

  @override
  String get tabBookings => '预约';

  @override
  String get tabCommunity => '社区';

  @override
  String get tabPetBot => '宠物助手';

  @override
  String get tabMarket => '市场';

  @override
  String get tabProfile => '我的';

  @override
  String helloName(String name) {
    return '你好，$name';
  }

  @override
  String get hello => '你好';

  @override
  String get addShort => '添加';

  @override
  String get noPetsYet => '还没有宠物';

  @override
  String get addFirstPet => '添加您的第一只宠物，即可在这里查看每日任务。';

  @override
  String get addPet => '添加宠物';

  @override
  String get addReminder => '添加提醒';

  @override
  String get myReminders => '我的提醒';

  @override
  String get seeAll => '查看全部';

  @override
  String seeAllCount(int count) {
    return '查看全部（$count）';
  }

  @override
  String get noUpcomingRemindersHome => '暂无提醒。点击“添加提醒”创建一个。';

  @override
  String get nothingDueToday => '今天没有待办';

  @override
  String get todaysTasks => '今日任务';

  @override
  String get allDone => '全部完成';

  @override
  String leftCount(int count) {
    return '剩余 $count 项';
  }

  @override
  String get overdue => '已逾期';

  @override
  String get skipped => '已跳过';

  @override
  String get moved => '已改期';

  @override
  String get noUpcomingAppointments => '暂无预约';

  @override
  String get upcomingAppointments => '即将到来的预约';

  @override
  String get taskUpdateFailed => '无法更新任务，请重试';

  @override
  String get chat => '聊天';

  @override
  String get ageUnknown => '年龄未知';

  @override
  String ageDays(int count) {
    return '$count天';
  }

  @override
  String ageMonths(int count) {
    return '$count个月';
  }

  @override
  String ageYears(int count) {
    return '$count岁';
  }

  @override
  String get today => '今天';

  @override
  String get tomorrow => '明天';

  @override
  String get yesterday => '昨天';

  @override
  String get reminders => '提醒';

  @override
  String get history => '历史记录';

  @override
  String get addPetFirst => '请先添加宠物，再为它设置提醒。';

  @override
  String get noUpcomingReminders => '暂无提醒';

  @override
  String get tapAddReminder => '点击“添加提醒”创建一个。';

  @override
  String get nothingDueOnDay => '这一天没有待办';

  @override
  String get completed => '已完成';

  @override
  String get deleted => '已删除';

  @override
  String get noDeleted7Days => '最近 7 天没有删除的提醒';

  @override
  String get remove => '移除';

  @override
  String get removedFromHistory => '已从记录中移除';

  @override
  String get noCompleted7Days => '最近 7 天没有已完成的项目';

  @override
  String doneAt(String when) {
    return '完成于 $when';
  }

  @override
  String skippedAt(String when) {
    return '跳过于 $when';
  }

  @override
  String deletedAt(String when) {
    return '删除于 $when';
  }

  @override
  String get addReminderTitle => '添加提醒';

  @override
  String get type => '类型';

  @override
  String get title => '标题';

  @override
  String get portion => '分量';

  @override
  String get portionHint => '例如：1 杯干粮';

  @override
  String get dose => '剂量';

  @override
  String get doseHint => '例如：按兽医嘱咐随餐服用 1 片';

  @override
  String get locationOptional => '地点（选填）';

  @override
  String get locationHint => '诊所或地址';

  @override
  String get notesOptional => '备注（选填）';

  @override
  String get notesHint => '需要记住的事项';

  @override
  String get saveChanges => '保存更改';

  @override
  String get deleteReminder => '删除提醒';

  @override
  String get allPets => '全部宠物';

  @override
  String get pet => '宠物';

  @override
  String get forWhichPets => '为哪些宠物设置？';

  @override
  String get when => '时间';

  @override
  String get startsOn => '开始于';

  @override
  String get repeat => '重复';

  @override
  String get onTheseDays => '在这些日子';

  @override
  String get everyHowManyDays => '每隔几天？';

  @override
  String get days => '天';

  @override
  String get ends => '结束';

  @override
  String get never => '永不';

  @override
  String endsOn(String date) {
    return '$date';
  }

  @override
  String get hintBreakfast => '例如：早餐';

  @override
  String get hintHeartworm => '例如：心丝虫药';

  @override
  String get hintRabies => '例如：狂犬病加强针';

  @override
  String get hintDeworming => '例如：驱虫药';

  @override
  String get hintEveningWalk => '例如：傍晚散步';

  @override
  String get hintCheckup => '例如：年度体检';

  @override
  String hintGeneric(String example) {
    return '例如：$example';
  }

  @override
  String get list => '列表';

  @override
  String get calendar => '日历';

  @override
  String get time => '时间';

  @override
  String get nothingComingUp => '暂无安排';

  @override
  String nextAt(String when) {
    return '下次 · $when';
  }

  @override
  String overdueAt(String when) {
    return '已逾期 · $when';
  }

  @override
  String get typeFeeding => '喂食';

  @override
  String get typeMedication => '用药';

  @override
  String get typeGrooming => '美容';

  @override
  String get typeBath => '洗澡';

  @override
  String get typeNail => '剪指甲';

  @override
  String get typeVaccination => '疫苗';

  @override
  String get typeDeworming => '驱虫';

  @override
  String get typeWalk => '散步';

  @override
  String get typeAppointment => '看兽医';

  @override
  String get typeOther => '自定义';

  @override
  String get repeatOnce => '一次';

  @override
  String get repeatDaily => '每天';

  @override
  String get repeatWeekly => '每周';

  @override
  String get repeatMonthly => '每月';

  @override
  String get repeatInterval => '每隔 N 天';

  @override
  String repeatTextDaily(String time) {
    return '每天 · $time';
  }

  @override
  String repeatTextEveryDay(String time) {
    return '每天 · $time';
  }

  @override
  String repeatTextMonthly(String day, String time) {
    return '每月$day日 · $time';
  }

  @override
  String repeatTextInterval(int count, String time) {
    return '每隔 $count 天 · $time';
  }

  @override
  String repeatTextOnce(String date, String time) {
    return '一次 · $date · $time';
  }

  @override
  String repeatUntil(String date) {
    return '至 $date';
  }

  @override
  String get reminderDeleted => '提醒已删除';

  @override
  String get reminderUpdated => '提醒已更新';

  @override
  String reminderAddedForPets(int count) {
    return '已为 $count 只宠物添加提醒';
  }

  @override
  String get reminderAdded => '提醒已添加';

  @override
  String get couldNotSaveReminder => '无法保存提醒，请重试';

  @override
  String get chooseOnePet => '请至少选择一只宠物';

  @override
  String get enterTitle => '请输入标题';

  @override
  String get repeatRange => '重复间隔需为 1 - 365 天';

  @override
  String get pickFutureTime => '请选择将来的时间';

  @override
  String get endBeforeStart => '结束日期早于开始日期';

  @override
  String reminderMarkedDone(String title) {
    return '“$title”已完成';
  }

  @override
  String get reminderFallback => '提醒';

  @override
  String get couldNotUpdateReminder => '无法更新提醒，请重试';

  @override
  String get profile => '个人资料';

  @override
  String get editProfile => '编辑资料';

  @override
  String get myPets => '我的宠物';

  @override
  String get myPetsDesc => '资料、疫苗和健康记录';

  @override
  String get petQrTag => '宠物二维码牌';

  @override
  String get petQrTagDesc => '挂在宠物项圈上的二维码';

  @override
  String get becomeSitter => '成为宠物保姆';

  @override
  String get becomeSitterDesc => '申请提供宠物看护服务';

  @override
  String get expenses => '开支';

  @override
  String get expensesDesc => '记录宠物的花费';

  @override
  String get settings => '设置';

  @override
  String get logout => '退出登录';

  @override
  String get logoutConfirm => '确定要退出登录吗？';

  @override
  String get sectionPetCare => '宠物护理';

  @override
  String get sectionRole => '角色';

  @override
  String get sectionAccount => '账户';

  @override
  String get name => '姓名';

  @override
  String get nameHint => '请输入姓名';

  @override
  String get phone => '电话';

  @override
  String get phoneOptionalHint => '例如：+60123456789';

  @override
  String get phoneManagedByLogin => '此号码用于登录，无法在此更改';

  @override
  String get emailCannotChange => '此电子邮件用于登录，无法在此更改';

  @override
  String get notSet => '未设置';

  @override
  String get contactPreferences => '联系方式偏好';

  @override
  String get contactPreferencesDesc => '请至少选择两种方式，让宠物保姆或找到您宠物的人联系您';

  @override
  String get channelCall => '电话';

  @override
  String get channelWhatsapp => 'WhatsApp';

  @override
  String get channelEmail => '电子邮件';

  @override
  String get changePhoto => '更换头像';

  @override
  String get takePhoto => '拍照';

  @override
  String get chooseFromGallery => '从相册选择';

  @override
  String get removePhoto => '移除头像';

  @override
  String get profileUpdated => '资料已更新';

  @override
  String get couldNotUpdateProfile => '无法更新资料，请重试';

  @override
  String get photoUploadFailed => '无法上传照片，请重试';

  @override
  String get photoPermissionDenied => '请在手机设置中允许访问相册或相机';

  @override
  String get nameRule => '姓名须为 2 - 100 个字符';

  @override
  String get phoneEmpty => '请输入您的手机号码';

  @override
  String get contactAtLeastTwo => '请至少选择两种联系方式';

  @override
  String get contactNeedsPhone => '使用电话或 WhatsApp 前请先添加手机号码';

  @override
  String get phoneInvalidGeneric => '请输入有效的电话号码';

  @override
  String get loadProfileFailed => '无法加载个人资料';

  @override
  String get allowNotifications => '允许通知';

  @override
  String get allowNotificationsDesc => '关闭后将不再收到任何通知';

  @override
  String get notifReminders => '提醒';

  @override
  String get notifRemindersDesc => '喂食、用药及其他护理';

  @override
  String get notifChat => '聊天消息';

  @override
  String get notifChatDesc => '宠物保姆和主人发来的新消息';

  @override
  String get appearance => '外观';

  @override
  String get darkMode => '深色模式';

  @override
  String get language => '语言';

  @override
  String get changePassword => '修改密码';

  @override
  String get deleteAccount => '删除账户';

  @override
  String get deleteAccountDesc => '永久删除您的账户和数据';

  @override
  String get settingSaveFailed => '无法保存设置，请重试';

  @override
  String get currentPassword => '当前密码';

  @override
  String get currentPasswordHint => '请输入当前密码';

  @override
  String get newPassword => '新密码';

  @override
  String get newPasswordHint => '请输入新密码';

  @override
  String get confirmNewPassword => '确认新密码';

  @override
  String get confirmNewPasswordHint => '请再次输入新密码';

  @override
  String get updatePassword => '更新密码';

  @override
  String get passwordChanged => '密码已修改';

  @override
  String get currentPasswordWrong => '当前密码错误';

  @override
  String get newPasswordSame => '新密码不能与当前密码相同';

  @override
  String get changePasswordFailed => '无法修改密码，请重试';

  @override
  String get deleteAccountTitle => '删除您的账户？';

  @override
  String get deleteAccountBody => '这将永久删除您的资料、宠物、提醒及所有记录，且无法恢复。';

  @override
  String get deleteAccountConfirm => '删除我的账户';

  @override
  String get confirmIdentityTitle => '确认是您本人';

  @override
  String get confirmPasswordBody => '请输入密码以继续。';

  @override
  String confirmPhoneBody(String phone) {
    return '请输入我们发送至 $phone 的 6 位验证码。';
  }

  @override
  String get accountDeleted => '您的账户已删除';

  @override
  String get deleteAccountFailed => '无法删除账户，请重试';

  @override
  String get wrongGoogleAccount => '请选择您登录时使用的 Google 账户';

  @override
  String get add => '添加';

  @override
  String get addFirstPetHint => '添加宠物，集中管理它的资料、疫苗记录和二维码牌。';

  @override
  String get editPet => '编辑宠物';

  @override
  String get deletePet => '删除宠物';

  @override
  String deletePetTitle(String name) {
    return '删除$name？';
  }

  @override
  String get deletePetBody => '这将删除该宠物及其提醒和疫苗记录，它的二维码牌也会失效，且无法恢复。';

  @override
  String get petAdded => '宠物已添加';

  @override
  String get petUpdated => '宠物资料已更新';

  @override
  String petDeleted(String name) {
    return '已删除$name';
  }

  @override
  String get petNameEmpty => '请输入宠物的名字';

  @override
  String get petNameHint => '例如：Milo';

  @override
  String get petWeightInvalid => '体重须在 0 到 500 公斤之间';

  @override
  String get petProfile => '宠物档案';

  @override
  String get species => '种类';

  @override
  String get speciesDog => '狗';

  @override
  String get speciesCat => '猫';

  @override
  String get speciesRabbit => '兔子';

  @override
  String get speciesHamster => '仓鼠';

  @override
  String get speciesOther => '其他';

  @override
  String get breed => '品种';

  @override
  String get breedOptional => '品种（选填）';

  @override
  String get breedHint => '例如：混种';

  @override
  String get gender => '性别';

  @override
  String get genderMale => '公';

  @override
  String get genderFemale => '母';

  @override
  String get genderUnknown => '未知';

  @override
  String get birthday => '生日';

  @override
  String get age => '年龄';

  @override
  String get weight => '体重';

  @override
  String get weightHint => '例如：4.5';

  @override
  String get lostBadge => '走失中';

  @override
  String get exportPdf => '导出 PDF';

  @override
  String get exportPdfDesc => '资料和疫苗记录，可分享或打印';

  @override
  String get pdfPreparing => '正在生成 PDF…';

  @override
  String get pdfFailed => '无法生成 PDF，请重试';

  @override
  String pdfGenerated(String date) {
    return '由智能宠物护理生成于 $date';
  }

  @override
  String get vaccinationRecords => '疫苗记录';

  @override
  String get noVaccinations => '暂无疫苗记录';

  @override
  String get addVaccination => '添加疫苗记录';

  @override
  String get editVaccination => '编辑疫苗记录';

  @override
  String get deleteVaccination => '删除记录';

  @override
  String get deleteVaccinationTitle => '删除这条疫苗记录？';

  @override
  String get vaccinationAdded => '疫苗记录已添加';

  @override
  String get vaccinationUpdated => '疫苗记录已更新';

  @override
  String get vaccinationDeleted => '疫苗记录已删除';

  @override
  String get vaccine => '疫苗';

  @override
  String get vaccineHint => '例如：狂犬病疫苗';

  @override
  String get vaccineEmpty => '请输入疫苗名称';

  @override
  String get dateGiven => '接种日期';

  @override
  String get nextDue => '下次接种';

  @override
  String get nextDueOptional => '下次接种（选填）';

  @override
  String get nextDueBeforeGiven => '下次接种日期须晚于接种日期';

  @override
  String get nextDuePassed => '下次接种日期已过，因此不会设置提醒。';

  @override
  String get notes => '备注';

  @override
  String get vaccinationNotesHint => '例如：诊所、批号、反应';

  @override
  String givenOn(String date) {
    return '接种于 $date';
  }

  @override
  String nextDueOn(String date) {
    return '下次 $date';
  }

  @override
  String get remindOnDueDate => '为下次接种日期添加提醒';

  @override
  String get remindOnDueDateDesc => '保存后将打开已填好的添加提醒页面（上午 7:00）';

  @override
  String get qrNoPets => '请先添加宠物，才能生成二维码牌。';

  @override
  String get saveImage => '保存图片';

  @override
  String get share => '分享';

  @override
  String get copyLink => '复制链接';

  @override
  String get linkCopied => '链接已复制';

  @override
  String get qrSaved => '二维码牌已保存到相册';

  @override
  String get qrSaveFailed => '无法保存二维码牌，请重试';

  @override
  String qrShareText(String name) {
    return '$name的宠物牌。如果$name走丢了，请扫描。';
  }

  @override
  String get lostMode => '走失模式';

  @override
  String get markAsLost => '我的宠物走失了';

  @override
  String get markAsLostDesc => '二维码页面会显示红色的“我走丢了”提示';

  @override
  String get lostModeIsOn => '走失模式已开启';

  @override
  String get lostModeOn => '已开启走失模式，扫描者会看到提示';

  @override
  String get lostModeOff => '已关闭走失模式';

  @override
  String get lostMessageHint => '给发现者的留言，例如：酬谢 RM100，在 Taman Desa 附近走失';

  @override
  String get petBirthdayEmpty => '请选择宠物的生日';

  @override
  String get petWeightEmpty => '请输入宠物的体重';

  @override
  String get editMessage => '编辑留言';

  @override
  String get lostMessageLabel => '给发现者的留言';

  @override
  String get saveMessage => '保存留言';

  @override
  String get lostMessageSaved => '留言已保存';

  @override
  String get fillMissingDetails => '请填写缺少的信息';

  @override
  String get loggingOut => '正在退出登录...';

  @override
  String get expIncome => '收入';

  @override
  String get expSpending => '支出';

  @override
  String get expNet => '净额';

  @override
  String get expThisMonth => '本月';

  @override
  String get expByCategory => '支出分类';

  @override
  String get expNoSpending => '本月还没有支出';

  @override
  String get expNoEntries => '这一天没有记录';

  @override
  String get expAddEntry => '添加记录';

  @override
  String get expEditEntry => '编辑记录';

  @override
  String get expNewEntry => '新记录';

  @override
  String get expTypeExpense => '支出';

  @override
  String get expAmount => '金额';

  @override
  String get expCategory => '分类';

  @override
  String get expDate => '日期';

  @override
  String get expNote => '备注（可选）';

  @override
  String get expNoteHint => '例如：皇家猫粮 2kg';

  @override
  String get expAmountError => '请输入大于 0 的金额';

  @override
  String get expDeleteTitle => '删除这条记录？';

  @override
  String get expDeleteMsg => '此操作无法撤销。';

  @override
  String get expSaved => '已保存';

  @override
  String get expDeleted => '已删除';

  @override
  String get expLoadError => '无法加载你的支出';

  @override
  String get expCatFood => '食物';

  @override
  String get expCatVet => '兽医';

  @override
  String get expCatGrooming => '美容';

  @override
  String get expCatToys => '玩具';

  @override
  String get expCatSupplies => '用品';

  @override
  String get expCatInsurance => '保险';

  @override
  String get expCatSitter => '宠物保姆';

  @override
  String get expCatOther => '其他';

  @override
  String get expCatSale => '出售';

  @override
  String get expCatSitterPay => '保姆收入';

  @override
  String get expCatGift => '礼物';

  @override
  String get ageGroupBaby => '1岁以下';

  @override
  String get ageGroupYoung => '1-3岁';

  @override
  String get ageGroupAdult => '3-8岁';

  @override
  String get ageGroupSenior => '8岁以上';

  @override
  String get ageUnderOneMonth => '不到1个月';

  @override
  String ageAboutMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '约$count个月',
    );
    return '$_temp0';
  }

  @override
  String ageAboutYearsHalf(int count) {
    return '约$count.5岁';
  }

  @override
  String ageAboutYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '约$count岁',
    );
    return '$_temp0';
  }

  @override
  String get tagFriendly => '友善';

  @override
  String get tagPlayful => '爱玩';

  @override
  String get tagAffectionate => '黏人';

  @override
  String get tagCalm => '安静';

  @override
  String get tagShy => '害羞';

  @override
  String get tagEnergetic => '活泼';

  @override
  String get tagIndependent => '独立';

  @override
  String get tagGoodWithKids => '与小孩相处融洽';

  @override
  String get tagGoodWithDogs => '与狗相处融洽';

  @override
  String get tagGoodWithCats => '与猫相处融洽';

  @override
  String get tagHouseTrained => '已训练如厕';

  @override
  String get hours24 => '24小时';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count天',
    );
    return '$_temp0';
  }

  @override
  String minutesAgo(int count) {
    return '$count分钟前';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count小时前',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count天前',
    );
    return '$_temp0';
  }

  @override
  String get yesterdayLower => '昨天';

  @override
  String lastSeenAgo(String ago) {
    return '最后出现：$ago';
  }

  @override
  String lastSeenOn(String date) {
    return '最后出现：$date';
  }

  @override
  String postedAgo(String ago) {
    return '发布于$ago';
  }

  @override
  String postedOn(String date) {
    return '发布于$date';
  }

  @override
  String get autoDeletesWithinDay => '将在一天内自动删除';

  @override
  String autoDeletesInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count天后自动删除',
    );
    return '$_temp0';
  }

  @override
  String get bkTabUpcoming => '即将到来';

  @override
  String get bkStatusPending => '待确认';

  @override
  String get bkStatusCancelled => '已取消';

  @override
  String get bkStatusAccepted => '已接受';

  @override
  String get bkStatusBooked => '已预约';

  @override
  String get bkStatusRejected => '已拒绝';

  @override
  String get bkStatusInProgress => '进行中';

  @override
  String get bkTypeVet => '兽医';

  @override
  String get bkTypeSitter => '保姆';

  @override
  String get bkTypeHotel => '宠物酒店';

  @override
  String get bkTypeBooking => '预约';

  @override
  String get svcHomeVisit => '上门照顾';

  @override
  String get svcWalking => '遛狗';

  @override
  String get svcOvernight => '过夜看护';

  @override
  String get svcSitterPlace => '寄养在保姆家';

  @override
  String get unitHour => '小时';

  @override
  String get unitNight => '晚';

  @override
  String get unitVisit => '次';

  @override
  String get unitDay => '天';

  @override
  String get animalDogs => '狗';

  @override
  String get animalCats => '猫';

  @override
  String get animalRabbits => '兔子';

  @override
  String get animalBirds => '鸟';

  @override
  String get animalHamsters => '仓鼠';

  @override
  String get petOwner => '宠物主人';

  @override
  String get hotelStay => '酒店寄宿';

  @override
  String get ratingNew => '新';

  @override
  String get justNow => '刚刚';

  @override
  String get justListed => '刚刚上架';

  @override
  String listedAgo(String ago) {
    return '$ago上架';
  }

  @override
  String listedOn(String date) {
    return '$date上架';
  }

  @override
  String get catFoodTreats => '食物与零食';

  @override
  String get catToys => '玩具';

  @override
  String get catCollarsLeashes => '项圈与牵绳';

  @override
  String get catBeds => '宠物床';

  @override
  String get catFeedingEquipment => '喂食用品';

  @override
  String get catOthers => '其他';

  @override
  String get defaultUserName => '宠物护理用户';

  @override
  String get lostDog => '走失的狗';

  @override
  String get lostCat => '走失的猫';

  @override
  String get lostRabbit => '走失的兔子';

  @override
  String get lostHamster => '走失的仓鼠';

  @override
  String get lostPet => '走失的宠物';

  @override
  String get areaNotSpecified => '未注明地区';

  @override
  String get chatSoldToYouMsg => '已将此物品标记为卖给你。谢谢购买！如果愿意，可以给我评分。';

  @override
  String chatRatedSellerMsg(String stars) {
    return '给卖家评分 $stars';
  }

  @override
  String get chatSightingDefault => '我在这里看到一只很像你宠物的动物';

  @override
  String chatReunitedMsg(String name) {
    return '$name回家了！非常感谢你的帮助。';
  }

  @override
  String chatAdoptedMsg(String name) {
    return '你已获批领养$name！';
  }

  @override
  String get myPet => '我的宠物';

  @override
  String get thisAnimal => '这只动物';

  @override
  String get bookingChannelDesc => '保姆请求、预约更新和聊天消息';

  @override
  String get bookingUpdate => '预约更新';

  @override
  String get all => '全部';

  @override
  String get badgeReunited => '已团聚';

  @override
  String get badgeLost => '走失';

  @override
  String get badgeAdopted => '已被领养';

  @override
  String get pinnedOnMap => '已在地图上标记';

  @override
  String get any => '不限';

  @override
  String get reset => '重置';

  @override
  String get showResults => '查看结果';

  @override
  String get filters => '筛选';

  @override
  String get distanceFromMe => '与我的距离';

  @override
  String get turnOnLocationToFilter => '开启定位以按距离筛选';

  @override
  String get lastSeenWithin => '最后出现时间';

  @override
  String get ageEstimated => '年龄（估计）';

  @override
  String onlyFirstPhotosAdded(int count) {
    return '只添加了前$count张照片';
  }

  @override
  String get cannotOpenPhotos => '无法打开相册。请在设置中允许访问。';

  @override
  String get cover => '封面';

  @override
  String get back => '返回';

  @override
  String get mayHaveBeenRemoved => '它可能已被删除。';

  @override
  String get cannotLoadPage => '无法加载此页面';

  @override
  String get notProvided => '未提供。';

  @override
  String get chatNotSetUp => '聊天功能尚未设置（Firestore 规则未发布）。';

  @override
  String get cannotStartChat => '无法开始聊天，请重试。';

  @override
  String get cannotOpenMaps => '无法打开地图';

  @override
  String youveSeenPet(String name) {
    return '你看到$name了吗？';
  }

  @override
  String sightingThanks(String owner) {
    return '谢谢你的帮助！告诉$owner你在哪里看到它，然后在聊天中分享更多细节。';
  }

  @override
  String get pinWhereISawIt => '标记我看到的位置';

  @override
  String chatWithName(String name) {
    return '与$name聊天';
  }

  @override
  String get whereDidYouSeeIt => '你在哪里看到它的？';

  @override
  String get moveMapWhereSawPet => '移动地图，把标记放在你看到宠物的地方';

  @override
  String get shareThisSpot => '分享此位置';

  @override
  String isPetHome(String name) {
    return '$name回家了吗？';
  }

  @override
  String get reunitedConfirmMsg => '该帖子将被标记为已团聚，并从列表和地图中移除。';

  @override
  String reunitedConfirmMsgChat(String name) {
    return '该帖子将被标记为已团聚，$name会收到一条感谢消息。';
  }

  @override
  String get reunited => '已团聚';

  @override
  String gladPetHome(String name) {
    return '太好了，$name回家了！🎉';
  }

  @override
  String get deletePostTitle => '删除帖子？';

  @override
  String get deletePostMsg => '这将删除帖子及其照片，且无法撤销。';

  @override
  String get postDeleted => '帖子已删除';

  @override
  String applyToAdoptName(String name) {
    return '申请领养$name？';
  }

  @override
  String applyToAdoptMsg(String poster) {
    return '$poster会看到你的申请，并会打开聊天，让你自我介绍并安排探访。';
  }

  @override
  String get apply => '申请';

  @override
  String get applicationSent => '申请已发送';

  @override
  String approveName(String name) {
    return '批准$name？';
  }

  @override
  String approveAdopterMsg(String animal, String name) {
    return '$animal将被标记为由$name领养，其他申请者将被拒绝。';
  }

  @override
  String get approve => '批准';

  @override
  String animalNewHome(String name) {
    return '$name有新家了！🎉';
  }

  @override
  String whoIsAdopting(String name) {
    return '谁领养了$name？';
  }

  @override
  String get noApplicantsInApp => '还没有人在应用内申请。';

  @override
  String get adopterPickHint => '你选择的人将获批准，其他人将被拒绝。';

  @override
  String appliedAgo(String ago) {
    return '$ago申请';
  }

  @override
  String get justNowLower => '刚刚';

  @override
  String get someoneElse => '其他人';

  @override
  String get adoptedOutsideApp => '在应用外被领养';

  @override
  String get deleteListingTitle => '删除刊登？';

  @override
  String get deleteAdoptionMsg => '这将删除刊登、照片和所有申请，且无法撤销。';

  @override
  String get listingDeleted => '刊登已删除';

  @override
  String get badgeAvailable => '可领养';

  @override
  String get community => '社区';

  @override
  String get myPosts => '我的帖子';

  @override
  String get lostAndFound => '失物招领';

  @override
  String get adoption => '领养';

  @override
  String get cannotGetLocation => '无法获取你的位置。定位是否已开启？';

  @override
  String get reportLost => '报告走失';

  @override
  String get filter => '筛选';

  @override
  String lostPetsCount(int count, String plus) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count$plus只走失宠物',
    );
    return '$_temp0';
  }

  @override
  String withinDistance(String distance) {
    return '$distance以内';
  }

  @override
  String seenInPeriod(String period) {
    return '$period内出现';
  }

  @override
  String get map => '地图';

  @override
  String get locationOffNoDistance => '定位已关闭，因此不显示距离。';

  @override
  String get turnOn => '开启';

  @override
  String get cannotLoadLostPets => '无法加载走失宠物';

  @override
  String get noLostPetsMatch => '没有符合筛选条件的走失宠物';

  @override
  String get noLostPetsNow => '目前没有走失宠物';

  @override
  String get tryAnotherSpeciesDistance => '试试其他物种或扩大距离。';

  @override
  String get noLostPetsGoodNews => '好消息！如果你的宠物走失了，请报告，让邻居们帮忙寻找。';

  @override
  String get clearFilters => '清除筛选';

  @override
  String get reportLostPet => '报告走失宠物';

  @override
  String get myLocation => '我的位置';

  @override
  String get postAnimal => '发布动物';

  @override
  String get cannotLoadAnimals => '无法加载动物';

  @override
  String get noAnimalsMatch => '没有符合筛选条件的动物';

  @override
  String get noAnimalsWaiting => '目前没有等待领养的动物';

  @override
  String get tryAnotherAgeGender => '试试其他年龄、性别或扩大距离。';

  @override
  String get foundStrayPostHere => '发现需要家的流浪动物？在这里发布吧。';

  @override
  String get postAnAnimal => '发布一只动物';

  @override
  String animalsLookingForHome(int count, String plus) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count$plus只动物等待领养',
    );
    return '$_temp0';
  }

  @override
  String get chooseLocation => '选择位置';

  @override
  String get moveMapPinSpot => '移动地图，把标记放在该位置';

  @override
  String get useThisLocation => '使用此位置';

  @override
  String get lostPets => '走失宠物';

  @override
  String lostPetsTab(int count) {
    return '走失宠物（$count）';
  }

  @override
  String adoptionTab(int count) {
    return '领养（$count）';
  }

  @override
  String get cannotLoadYourPosts => '无法加载你的帖子';

  @override
  String get noLostPetReported => '你还没有报告走失宠物';

  @override
  String get noAnimalPosted => '你还没有发布动物';

  @override
  String get noApplicantsYet => '还没有申请者';

  @override
  String applicantsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count位申请者',
    );
    return '$_temp0';
  }

  @override
  String get cannotConnectCheck => '无法连接服务器，请检查你的网络连接。';

  @override
  String get somethingWentWrongRetry => '出了点问题，请重试。';

  @override
  String get whereIsAnimal => '动物在哪里？';

  @override
  String get whereIsAnimalHint => '把标记放在动物附近。其他人只会看到大概地区。';

  @override
  String get setLocation => '设定位置';

  @override
  String listedForAdoption(String name) {
    return '$name已发布领养';
  }

  @override
  String get listingUpdated => '刊登已更新';

  @override
  String get discardChangesTitle => '放弃更改？';

  @override
  String get discardChangesMsg => '你输入的内容将会丢失。';

  @override
  String get discard => '放弃';

  @override
  String get editListing => '编辑刊登';

  @override
  String get postForAdoption => '发布领养';

  @override
  String get photos => '照片';

  @override
  String get addAtLeastOnePhoto => '请至少添加1张照片';

  @override
  String get adoptNameHint => '给它起个名字，例如：饼干';

  @override
  String get enterName => '请输入名字';

  @override
  String get chooseSpecies => '请选择物种';

  @override
  String get optional => '选填';

  @override
  String get estimatedAge => '估计年龄';

  @override
  String get ageNumberHint => '例如：2';

  @override
  String get enterAge => '请输入年龄';

  @override
  String get ageTooOld => '超过30岁了';

  @override
  String get months => '月';

  @override
  String get years => '岁';

  @override
  String get ageGuessHint => '估计就好，流浪动物很少有确切的生日。';

  @override
  String get health => '健康';

  @override
  String get vaccinated => '已接种疫苗';

  @override
  String get neutered => '已绝育';

  @override
  String get healthNotesHint => '健康备注（选填），例如：已驱虫、轻微皮肤过敏';

  @override
  String get temperament => '性格';

  @override
  String get pickAny => '可多选';

  @override
  String get careNeeds => '照顾需求';

  @override
  String get careNeedsHint => '例如：每天喂4次幼猫粮，需要待在室内';

  @override
  String get pinLocationOnMap => '请在地图上标记位置';

  @override
  String get areaShownHint => '向他人显示的地区（选填），例如：Bangsar, Kuala Lumpur';

  @override
  String get post => '发布';

  @override
  String get pinLocationOnMapAction => '在地图上标记位置';

  @override
  String get change => '更改';

  @override
  String get whereLastSeen => '最后在哪里看到它？';

  @override
  String get whereLastSeenHint => '移动地图，把标记放在最后看到宠物的地方';

  @override
  String get setLastSeenSpot => '设定最后出现位置';

  @override
  String get lastSeenTime => '最后出现时间';

  @override
  String get lastSeenFuture => '最后出现时间不能是将来的时间';

  @override
  String lostPostedHope(String name) {
    return '已发布。希望$name早日回家！';
  }

  @override
  String get postUpdated => '帖子已更新';

  @override
  String get editPost => '编辑帖子';

  @override
  String get lostPhotosHint => '清晰的照片能帮助大家认出你的宠物。点击照片可设为封面。';

  @override
  String get petsName => '宠物名字';

  @override
  String get lostNameHint => '例如：麻糬';

  @override
  String get lostBreedHint => '例如：金毛寻回犬、混种';

  @override
  String get colour => '毛色';

  @override
  String get colourHint => '例如：灰色虎斑，白色爪子';

  @override
  String get describeColour => '请描述毛色';

  @override
  String get specialFeatures => '特征';

  @override
  String get specialFeaturesHint => '例如：红色项圈、左耳有疤、很害羞';

  @override
  String get lastSeen => '最后出现';

  @override
  String get pinWhereLastSeen => '请标记最后看到宠物的位置';

  @override
  String get landmarkHint => '地标（选填），例如：Taman Tasik 游乐场附近';

  @override
  String get lostAutoDeleteNote => '未标记为已团聚的帖子会在60天后自动删除。';

  @override
  String get pinSpotOnMap => '在地图上标记位置';

  @override
  String get postNotFound => '找不到帖子';

  @override
  String get markAsAdopted => '标记为已领养';

  @override
  String adoptedFoundHomeThanks(String name) {
    return '$name找到家了。谢谢你的帮助！';
  }

  @override
  String youreAdopting(String name) {
    return '你正在领养$name';
  }

  @override
  String posterApprovedYou(String poster) {
    return '$poster批准了你的申请。好好享受和新朋友的时光吧！';
  }

  @override
  String get thePoster => '发布者';

  @override
  String get thePosterLower => '发布者';

  @override
  String get adoptedBySomeoneElse => '已被他人领养';

  @override
  String get declinedThanks => '谢谢你的申请。还有其他动物需要一个家！';

  @override
  String get applicationSentBanner => '申请已发送';

  @override
  String chatPosterToArrange(String poster) {
    return '与$poster聊天，自我介绍并安排探访。';
  }

  @override
  String alreadyFoundHome(String name) {
    return '$name已经找到家了。';
  }

  @override
  String get ageIsEstimate => '年龄为估计值。';

  @override
  String distanceAway(String area, String distance) {
    return '$area · 距离$distance';
  }

  @override
  String get exactSpotInChat => '确切位置会在聊天中分享。';

  @override
  String get postedBy => '发布者';

  @override
  String yesNoLabel(String label, String answer) {
    return '$label：$answer';
  }

  @override
  String get yes => '是';

  @override
  String get no => '否';

  @override
  String get applicants => '申请者';

  @override
  String applicantsWithCount(int count) {
    return '申请者（$count）';
  }

  @override
  String get noOneAppliedYet => '还没有人申请。申请者会与你聊天。';

  @override
  String approvedAdopting(String name) {
    return '已批准 · 领养$name';
  }

  @override
  String get declined => '已拒绝';

  @override
  String get waitingForReply => '等待你的回复';

  @override
  String get deleteListing => '删除刊登';

  @override
  String get adopted => '已领养';

  @override
  String get applyToAdopt => '申请领养';

  @override
  String get markAsReunited => '标记为已团聚';

  @override
  String youMarkedHome(String name) {
    return '你已将$name标记为已回家。谢谢大家！';
  }

  @override
  String backHomeThanks(String name) {
    return '$name已经回家了。谢谢你的帮助！';
  }

  @override
  String get noneGiven => '未提供。';

  @override
  String get tapMapDirections => '点击地图获取路线。';

  @override
  String seenPetLetOwnerKnow(String name) {
    return '看到这只宠物了吗？在聊天中告诉$name。';
  }

  @override
  String autoDeleteIfNotReunited(String when) {
    return '如未标记为已团聚，$when。';
  }

  @override
  String get deletePost => '删除帖子';

  @override
  String get iveSeenThisPet => '我看到过这只宠物';

  @override
  String get savedToWishlist => '已加入心愿单';

  @override
  String get removedFromWishlist => '已从心愿单移除';

  @override
  String get thanksForRating => '谢谢你的评分！';

  @override
  String get listingNotFound => '找不到该刊登';

  @override
  String get sellerMayHaveRemoved => '卖家可能已将其删除。';

  @override
  String get cannotLoadListing => '无法加载此刊登';

  @override
  String get markAsSold => '标记为已售出';

  @override
  String get conditionNew => '全新';

  @override
  String get conditionUsed => '二手';

  @override
  String get description => '描述';

  @override
  String get noDescription => '没有描述。';

  @override
  String get meetUpArea => '交易地点';

  @override
  String get meetUpInChat => '买家和卖家在聊天中安排见面或送货。';

  @override
  String get seller => '卖家';

  @override
  String nameYou(String name) {
    return '$name（你）';
  }

  @override
  String get youMarkedSold => '你已将此物品标记为已售出。';

  @override
  String get youBoughtItemDot => '你买下了这件物品。';

  @override
  String get itemSold => '此物品已售出。';

  @override
  String get badgeSold => '已售出';

  @override
  String get buyersRating => '买家评分  ';

  @override
  String get removeFromWishlist => '从心愿单移除';

  @override
  String get saveToWishlist => '加入心愿单';

  @override
  String get rateSeller => '评价卖家';

  @override
  String get sold => '已售出';

  @override
  String get chatWithSeller => '联系卖家';

  @override
  String onlyFirstPhotosAddedMax(int count, int max) {
    return '只添加了前$count张照片（最多$max张）';
  }

  @override
  String get listingLive => '你的刊登已上架！';

  @override
  String get discardListingMsg => '你对此刊登的更改将会丢失。';

  @override
  String get sellAnItem => '出售物品';

  @override
  String get listingPhotosHint => '第一张照片为封面。点击照片可设为封面。';

  @override
  String get whatAreYouSelling => '你要卖什么？';

  @override
  String get atLeast3Chars => '至少3个字符';

  @override
  String get price => '价格';

  @override
  String get priceFreeHint => '0 = 免费';

  @override
  String get enterPrice => '请输入价格';

  @override
  String get priceTooHigh => '价格太高';

  @override
  String get lowerPriceHint => '降价后，买家会看到被划掉的原价。';

  @override
  String get category => '类别';

  @override
  String get chooseCategory => '请选择类别';

  @override
  String get condition => '成色';

  @override
  String get listingDescHint => '尺寸、品牌、使用时长、有无瑕疵…';

  @override
  String get meetUpHint => '例如：Sunway Pyramid, Subang Jaya';

  @override
  String get enterMeetUpArea => '请输入交易地点';

  @override
  String get publishListing => '发布刊登';

  @override
  String get marketplace => '市集';

  @override
  String get search => '搜索';

  @override
  String get more => '更多';

  @override
  String get myListings => '我的刊登';

  @override
  String get wishlist => '心愿单';

  @override
  String get sell => '出售';

  @override
  String get cannotLoadMarketplace => '无法加载市集';

  @override
  String get noListingsMatch => '没有符合筛选条件的刊登';

  @override
  String get noListingsYet => '还没有刊登';

  @override
  String get tryAnotherCategory => '试试其他类别或清除筛选。';

  @override
  String get beFirstToSell => '成为第一个出售物品的人吧！';

  @override
  String get searchMarketplace => '搜索市集';

  @override
  String get searchFailed => '搜索失败';

  @override
  String get findPetItems => '寻找宠物用品';

  @override
  String get searchExamples => '试试“猫床”、“牵绳”或“狗粮”。';

  @override
  String noResultsFor(String query) {
    return '没有“$query”的结果';
  }

  @override
  String get tryRemovingFilters => '试试移除一些筛选条件。';

  @override
  String get tryDifferentWord => '试试其他关键词。';

  @override
  String get active => '在售';

  @override
  String activeCount(int count) {
    return '在售（$count）';
  }

  @override
  String soldCount(int count) {
    return '已售出（$count）';
  }

  @override
  String get cannotLoadListings => '无法加载你的刊登';

  @override
  String get notSellingAnything => '你还没有出售任何物品';

  @override
  String get notSellingHint => '你不再需要的宠物用品可以帮助其他宠物主人。';

  @override
  String get nothingSoldYet => '还没有售出';

  @override
  String get soldShowHere => '你标记为已售出的物品会显示在这里。';

  @override
  String get cannotLoadWishlist => '无法加载你的心愿单';

  @override
  String get wishlistEmpty => '你的心愿单是空的';

  @override
  String get wishlistEmptyHint => '点击刊登上的爱心即可保存到这里。';

  @override
  String get markedAsSold => '已标记为已售出';

  @override
  String markedAsSoldTo(String name) {
    return '已标记为卖给$name';
  }

  @override
  String get theBuyer => '买家';

  @override
  String get whoBoughtIt => '谁买了它？';

  @override
  String get noOneChattedItem => '还没有人就此物品与你聊天。';

  @override
  String get buyerPickHint => '你选择的买家可以给你评分，评分是可选的。';

  @override
  String get buyer => '买家';

  @override
  String get soldOutsideApp => '在应用外售出';

  @override
  String get free => '免费';

  @override
  String shareListingText(String price, String title, String url) {
    return '$price · $title\n来自智能宠物护理市集\n$url';
  }

  @override
  String get deleteListingMsg => '这将删除刊登及其照片，且无法撤销。';

  @override
  String get noRatingsYet => '暂无评分';

  @override
  String ratingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '（$count个评分）',
    );
    return '$_temp0';
  }

  @override
  String get minMoreThanMax => '最低价不能高于最高价';

  @override
  String get priceRange => '价格范围';

  @override
  String get min => '最低';

  @override
  String get max => '最高';

  @override
  String get sortBy => '排序';

  @override
  String get newest => '最新';

  @override
  String get priceLowHigh => '价格：从低到高';

  @override
  String get priceHighLow => '价格：从高到低';

  @override
  String get ratePoor => '差';

  @override
  String get rateFair => '一般';

  @override
  String get rateGood => '好';

  @override
  String get rateVeryGood => '很好';

  @override
  String get rateExcellent => '非常好';

  @override
  String rateName(String name) {
    return '评价$name';
  }

  @override
  String get howWasBuying => '与这位卖家的交易体验如何？';

  @override
  String get addCommentOptional => '添加评论（选填）';

  @override
  String get submitRating => '提交评分';

  @override
  String get qrListing1 => '你好，这个还有吗？';

  @override
  String get qrListing2 => '价格可以商量吗？';

  @override
  String get qrListing3 => '我们可以在哪里见面？';

  @override
  String get qrLost1 => '我好像看到你的宠物了！';

  @override
  String get qrLost2 => '你的宠物还没找到吗？';

  @override
  String get qrLost3 => '叫它的名字它会过来吗？';

  @override
  String get qrAdopt1 => '你好！我很想领养它。';

  @override
  String get qrAdopt2 => '我可以去看看它吗？';

  @override
  String get qrAdopt3 => '它和小孩相处得好吗？';

  @override
  String get shareLocation => '分享位置';

  @override
  String get sendThisSpot => '发送此位置';

  @override
  String get chatServerNotSetUp => '服务器尚未设置聊天功能（Firestore 规则未发布），因此无法发送消息。';

  @override
  String get chatServerUnreachable => '无法连接聊天服务器。请检查你的网络连接。';

  @override
  String get messagesNotSent => '消息发送失败，请重试。';

  @override
  String markSoldToTitle(String name) {
    return '标记为卖给$name？';
  }

  @override
  String markSoldToMsg(String name) {
    return '该刊登将被标记为已售出，$name可以给你评分。';
  }

  @override
  String get chatNotFound => '找不到聊天';

  @override
  String get cannotOpenChat => '无法打开此聊天';

  @override
  String get checkConnectionRetry => '请检查你的网络连接后重试。';

  @override
  String get listingRemoved => '此刊登已被删除';

  @override
  String get markSold => '标记售出';

  @override
  String get postRemoved => '此帖子已被删除';

  @override
  String byName(String name) {
    return '由$name领养';
  }

  @override
  String get byYou => '由你领养';

  @override
  String get youBoughtItem => '你买下了这件物品';

  @override
  String rateNameOptional(String name) {
    return '给$name评分？这是可选的。';
  }

  @override
  String get notNow => '以后再说';

  @override
  String get rate => '评分';

  @override
  String get cannotLoadMessages => '无法加载消息';

  @override
  String get emptyChatListingHint => '在此聊天中一起安排见面或送货。';

  @override
  String get emptyChatLostHint => '分享你在何时何地看到宠物。点击 📍 发送地图上的位置。';

  @override
  String emptyChatAdoptHint(String name) {
    return '自我介绍并安排探访$name。';
  }

  @override
  String get them => '它';

  @override
  String sayHiTo(String name) {
    return '和$name打个招呼';
  }

  @override
  String get notSentTapRetry => '未发送 · 点击重试';

  @override
  String get tapMapDirectionsShort => '点击地图获取路线';

  @override
  String sysYouSoldTo(String name) {
    return '你已将此物品标记为卖给$name。';
  }

  @override
  String sysSoldToYou(String name) {
    return '$name已将此物品标记为卖给你。';
  }

  @override
  String sysYouRated(String stars) {
    return '你给卖家评分 $stars';
  }

  @override
  String sysOtherRated(String name, String stars) {
    return '$name给卖家评分 $stars';
  }

  @override
  String sysYouReunited(String name) {
    return '你已将$name标记为已团聚。🎉';
  }

  @override
  String get yourPet => '你的宠物';

  @override
  String get thePet => '宠物';

  @override
  String sysPetHomeThanks(String pet, String name) {
    return '$pet回家了！$name感谢你的帮助。🎉';
  }

  @override
  String sysYouApproved(String name, String pet) {
    return '你已批准$name领养$pet。🎉';
  }

  @override
  String sysApprovedYou(String name, String pet) {
    return '$name批准你领养$pet！🎉';
  }

  @override
  String get messageHint => '消息';

  @override
  String get messages => '消息';

  @override
  String get cannotLoadYourMessages => '无法加载你的消息';

  @override
  String get chatNotSetUpConsole => '聊天功能尚未设置。请在 Firebase 控制台发布 Firestore 规则。';

  @override
  String get noMessagesYet => '还没有消息';

  @override
  String get noMessagesHint => '与卖家、买家和宠物保姆的聊天会显示在这里。';

  @override
  String get deleteConversationTitle => '删除对话？';

  @override
  String deleteConversationMsg(String name) {
    return '它只会从你的消息中删除。$name仍会保留整段对话。';
  }

  @override
  String youPrefix(String text) {
    return '你：$text';
  }

  @override
  String get pleaseSignIn => '请先登录';

  @override
  String get cannotLoadNotifications => '无法加载通知';

  @override
  String get noNotificationsYet => '还没有通知';

  @override
  String get noNotificationsHint => '有人申请领养你的动物时，你会在这里看到。';

  @override
  String get readAll => '全部已读';

  @override
  String get newChat => '新聊天';

  @override
  String get chatHistory => '聊天记录';

  @override
  String get conversationRenamed => '对话已重命名';

  @override
  String get thisConversation => '此对话';

  @override
  String deleteBotConversationMsg(String title) {
    return '“$title”及其所有消息将被删除，且无法撤销。';
  }

  @override
  String get conversationDeleted => '对话已删除';

  @override
  String get couldNotDelete => '删除失败，请重试';

  @override
  String get noConversationsYet => '还没有对话。\n向 PetBot 提问即可开始。';

  @override
  String get renameChat => '重命名聊天';

  @override
  String get chatName => '聊天名称';

  @override
  String get importantNotice => '重要提示：';

  @override
  String get aiDisclaimer => '此 AI 助手提供一般的宠物护理信息和建议，不能代替兽医。';

  @override
  String get savedAnswer => '预设回答';

  @override
  String get notSent => '未发送';

  @override
  String get botGreeting => '今天我能为你的宠物做些什么？';

  @override
  String get botGreetingSub => '获取喂食、美容、训练和日常护理的小贴士。';

  @override
  String get suggestedQuestions => '推荐问题';

  @override
  String get askAboutPetCare => '询问宠物护理问题…';

  @override
  String aiQuestionsLeft(int remaining, int limit) {
    return '今天还剩 $remaining/$limit 个 AI 问题 · 推荐问题免费';
  }

  @override
  String get conversation => '对话';

  @override
  String get rename => '重命名';

  @override
  String get aiUnavailable => '抱歉，AI 助手暂时无法使用，请稍后再试。';

  @override
  String get cannotConnectCheckRetry => '无法连接服务器，请检查网络连接后重试。';

  @override
  String get couldNotRename => '重命名失败，请重试';

  @override
  String get cancelBookingTitle => '取消此预约？';

  @override
  String get cancelSitterMsg => '保姆会收到通知。此操作无法撤销。';

  @override
  String cancelPlaceMsg(String place) {
    return '相关提醒也会被删除。记得也打电话给$place取消。';
  }

  @override
  String get reasonOptional => '原因（选填）';

  @override
  String get cancelBooking => '取消预约';

  @override
  String get rejectRequestTitle => '拒绝此请求？';

  @override
  String get ownerWillBeTold => '主人会收到通知。';

  @override
  String get reject => '拒绝';

  @override
  String get markCompletedTitle => '标记为已完成？';

  @override
  String get ownerCanReview => '之后主人可以给你评分和评价。';

  @override
  String get complete => '完成';

  @override
  String rateSitterTitle(String name) {
    return '评价$name';
  }

  @override
  String get yourSitter => '你的保姆';

  @override
  String get howDidItGo => '感觉如何？（选填）';

  @override
  String get submitReview => '提交评价';

  @override
  String get chatUnavailableBooking => '此预约无法使用聊天';

  @override
  String get cannotOpenChatRetry => '无法打开聊天，请重试';

  @override
  String get noPhoneNumber => '没有电话号码';

  @override
  String get cannotOpenPhone => '无法打开电话应用';

  @override
  String get cannotOpenMapsApp => '无法打开地图';

  @override
  String get cannotOpenBrowser => '无法打开浏览器';

  @override
  String get bookingCancelled => '预约已取消';

  @override
  String get bookingAccepted => '已接受预约';

  @override
  String get bookingRejected => '已拒绝请求';

  @override
  String get bookingCompleted => '已标记为完成';

  @override
  String get reviewSubmitted => '谢谢你的评价！';

  @override
  String get vets => '兽医';

  @override
  String get findAClinic => '寻找诊所';

  @override
  String get sitters => '保姆';

  @override
  String get bookASitter => '预约保姆';

  @override
  String get hotels => '酒店';

  @override
  String get petBoarding => '宠物寄宿';

  @override
  String get sitterMode => '保姆模式';

  @override
  String get yourBookingRequests => '你的预约请求';

  @override
  String newRequestsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count个新请求待处理',
    );
    return '$_temp0';
  }

  @override
  String get allTypes => '所有类型';

  @override
  String fromPrice(String price) {
    return '$price起';
  }

  @override
  String get verified => '✓ 已认证';

  @override
  String get noAddress => '没有地址';

  @override
  String get myBookings => '我的预约';

  @override
  String get bookings => '预约';

  @override
  String noBookingsInTab(String tab) {
    return '没有$tab的预约';
  }

  @override
  String get noUpcomingBookingsHint => '在上方寻找兽医、预约保姆或宠物酒店。';

  @override
  String get theyWillShowHere => '它们会显示在这里。';

  @override
  String get didYouBookAppointment => '你预约了吗？';

  @override
  String get didYouBookStay => '你预订了住宿吗？';

  @override
  String saveBookingPrompt(String place) {
    return '在$place？在这里保存日期和时间，我们会提醒你并保存在“我的预约”中。';
  }

  @override
  String get yesSaveIt => '是的，保存';

  @override
  String get vetClinics => '兽医诊所';

  @override
  String get petHotels => '宠物酒店';

  @override
  String get locationOffKL => '定位已关闭，所以显示的是吉隆坡附近。拖动地图并点击“搜索此区域”。';

  @override
  String withinKm(int km) {
    return '$km公里内';
  }

  @override
  String get searchingMap => '正在搜索地图…';

  @override
  String get searchThisArea => '搜索此区域';

  @override
  String get nothingFoundHere => '这里没有找到结果。试试扩大距离或查看列表。';

  @override
  String get searchingMapSlow => '正在搜索地图…首次搜索某个区域可能需要一分钟。';

  @override
  String get nothingFoundNearby => '附近没有找到结果';

  @override
  String get notEveryPlaceListed => '并非所有地点都会列出。试试扩大距离或使用下方的 Google 地图。';

  @override
  String get notOnTheList => '列表中没有？';

  @override
  String get chooseService => '请选择服务';

  @override
  String get pickStartFuture => '请选择将来的开始时间';

  @override
  String get endAfterStart => '结束时间必须晚于开始时间';

  @override
  String get bookingMax60Days => '预约最长为60天';

  @override
  String get bookingRequestSent => '预约请求已发送';

  @override
  String bookName(String name) {
    return '预约$name';
  }

  @override
  String get sitterLower => '保姆';

  @override
  String get service => '服务';

  @override
  String get specialInstructionsOptional => '特别说明（选填）';

  @override
  String get specialInstructionsHint => '喂食份量、习惯、牵绳放在哪里…';

  @override
  String get emergencyContactOptional => '紧急联系人（选填）';

  @override
  String get emergencyContactHint => '姓名和电话，例如：Ali 012-345 6789';

  @override
  String get paySitterDirectly => '直接付款给保姆。保姆会先确认请求。';

  @override
  String get sendBookingRequest => '发送预约请求';

  @override
  String get addPetFirstShort => '请先添加宠物。';

  @override
  String get thisSitter => '这位保姆';

  @override
  String sitterDoesntTakeCare(String sitter, String pets, String species) {
    return '$sitter不照顾$pets（$species）。';
  }

  @override
  String get starts => '开始';

  @override
  String get oneVisitADay => '每天在开始时间上门一次，直到结束日期。';

  @override
  String get purposeCheckup => '体检';

  @override
  String get purposeSurgery => '手术';

  @override
  String get purposeDental => '牙科';

  @override
  String get enterClinicName => '请输入诊所名称';

  @override
  String get enterHotelName => '请输入酒店名称';

  @override
  String get checkoutAfterCheckin => '退房时间必须晚于入住时间';

  @override
  String get enterValidPrice => '请输入有效价格';

  @override
  String get bookingSaved => '预约已保存';

  @override
  String get saveAppointment => '保存预约';

  @override
  String get saveHotelStay => '保存酒店寄宿';

  @override
  String get clinic => '诊所';

  @override
  String get clinicName => '诊所名称';

  @override
  String get hotelName => '酒店名称';

  @override
  String get addressOptional => '地址（选填）';

  @override
  String get whatIsItFor => '是为了什么？';

  @override
  String get purposeOtherHint => '例如：皮肤过敏复诊';

  @override
  String get priceOptional => '价格（选填）';

  @override
  String get priceQuotedOptional => '报价（选填）';

  @override
  String get priceHint => '例如：80';

  @override
  String get diet => '饮食';

  @override
  String get dietHint => '例如：每天两次，每次1杯干粮';

  @override
  String get medicationHint => '例如：周日服用心丝虫药';

  @override
  String get careInstructionsOptional => '照顾说明（选填）';

  @override
  String get hotelNotesHint => '疫苗证明、习惯、玩具…';

  @override
  String get remindAppointment => '提醒我预约时间';

  @override
  String get remindCheckin => '提醒我入住时间';

  @override
  String get saveBooking => '保存预约';

  @override
  String get appointment => '预约时间';

  @override
  String get checkIn => '入住';

  @override
  String get checkOut => '退房';

  @override
  String nightsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count晚',
    );
    return '$_temp0';
  }

  @override
  String get review => '评价';

  @override
  String get status => '状态';

  @override
  String typeBooking(String type) {
    return '$type预约';
  }

  @override
  String bookedBy(String name) {
    return '由$name预约';
  }

  @override
  String reasonText(String reason) {
    return '原因：$reason';
  }

  @override
  String get checkInOut => '入住 → 退房';

  @override
  String get pets => '宠物';

  @override
  String get priceYouEntered => '价格（你填写的）';

  @override
  String get specialInstructions => '特别说明';

  @override
  String get emergencyContact => '紧急联系人';

  @override
  String get owner => '主人';

  @override
  String get place => '地点';

  @override
  String get address => '地址';

  @override
  String get contact => '联系';

  @override
  String get directions => '路线';

  @override
  String get accept => '接受';

  @override
  String get markAsCompleted => '标记为已完成';

  @override
  String get rateAndReview => '评分与评价';

  @override
  String get cannotCancelUnder24h => '距离开始不到24小时，已无法在应用内取消。请联系或致电保姆。';

  @override
  String get waitingSitterAccept => '等待保姆接受。你会收到通知。';

  @override
  String get canCompleteOnceStarts => '预约开始后，你就可以将其标记为已完成。';

  @override
  String get sitterNotFound => '找不到保姆';

  @override
  String get about => '关于';

  @override
  String get services => '服务';

  @override
  String reviewsCount(int count) {
    return '评价（$count）';
  }

  @override
  String get noReviewsYet => '暂无评价';

  @override
  String get serviceArea => '服务地区';

  @override
  String distanceAwayShort(String distance) {
    return '距离$distance';
  }

  @override
  String get experience => '经验';

  @override
  String yearsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count年',
    );
    return '$_temp0';
  }

  @override
  String get takesCareOf => '照顾的动物';

  @override
  String get thisIsYourProfile => '这是你的个人资料';

  @override
  String get noSittersFound => '找不到保姆';

  @override
  String get tryAnotherArea => '试试其他地区或减少筛选条件。';

  @override
  String get petSitters => '宠物保姆';

  @override
  String get sitterSearchHint => '地区或名字，例如：Bangsar';

  @override
  String get clear => '清除';

  @override
  String get animal => '动物';

  @override
  String get priceAnyService => '价格（任何服务）';

  @override
  String priceForService(String service) {
    return '价格（$service）';
  }

  @override
  String upToPrice(String price) {
    return '最高$price';
  }

  @override
  String get rating => '评分';

  @override
  String get showSitters => '查看保姆';

  @override
  String get requests => '请求';

  @override
  String get past => '过去';

  @override
  String tabWithCount(String label, int count) {
    return '$label（$count）';
  }

  @override
  String get noNewRequests => '没有新请求';

  @override
  String get noPastBookings => '没有过去的预约';

  @override
  String get ownerRequestsShowHere => '主人的预约请求会显示在这里。';

  @override
  String get acceptedShowHere => '已接受的预约会显示在这里。';

  @override
  String get sitterModeTitle => '保姆模式';

  @override
  String get planPrice => 'RM19.90 / 月';

  @override
  String get bioRequired => '向主人简单介绍一下你自己';

  @override
  String get enterYearsExperience => '请输入你的经验年数';

  @override
  String get max60Years => '不能超过60年';

  @override
  String get enterAreaCover => '请输入你的服务地区';

  @override
  String get chooseOneAnimal => '请至少选择一种动物';

  @override
  String get pinYourLocationMap => '请在地图上标记你的位置';

  @override
  String get chooseOneService => '请至少选择一项服务';

  @override
  String get enterAPrice => '请输入价格';

  @override
  String get whereBased => '你在哪里？';

  @override
  String get ownersNearbyFirst => '附近的主人会优先看到你';

  @override
  String get profileSaved => '资料已保存';

  @override
  String get cannotOpenPayment => '无法打开付款页面';

  @override
  String get nowPetSitter => '你现在是宠物保姆了！';

  @override
  String get cancelSubscriptionTitle => '取消订阅？';

  @override
  String get stayListedPeriod => '在你已付费的期限结束前，你仍会被列出。';

  @override
  String stayListedUntil(String date) {
    return '你会一直被列出到$date。之后主人将无法找到或预约你，但你仍可完成已接受的预约。';
  }

  @override
  String get cancelSubscription => '取消订阅';

  @override
  String get subscriptionCancelled => '订阅已取消';

  @override
  String continueToPayment(String price) {
    return '继续付款 · $price';
  }

  @override
  String get sitterSubscription => '保姆订阅';

  @override
  String subCancelledMsg(String date) {
    return '你会一直被列出到$date。之后主人将无法找到或预约你。';
  }

  @override
  String subActive(String price) {
    return '有效 · $price';
  }

  @override
  String subActiveMsg(String date) {
    return '主人可以找到并预约你。将于$date续订。';
  }

  @override
  String get paymentFailed => '付款失败';

  @override
  String get paymentFailedMsg => '主人目前看不到你。请重新付款以获得新预约。你仍可完成已接受的预约。';

  @override
  String get subscriptionEnded => '订阅已结束';

  @override
  String get subscriptionEndedMsg => '主人目前看不到你。请重新订阅以获得新预约。你仍可完成已接受的预约。';

  @override
  String get subscribeIntro => '填写个人资料后付款，即可立即开始接收预约。可随时取消。';

  @override
  String get aboutYou => '关于你';

  @override
  String get aboutYouHint => '你照顾宠物的经验、你的居住环境、你如何照顾它们';

  @override
  String get yearsOfExperience => '经验年数';

  @override
  String get yearsHint => '例如：3';

  @override
  String get animalsYouLookAfter => '你照顾的动物';

  @override
  String get areaYouCover => '服务地区';

  @override
  String get areaCoverHint => '例如：Petaling Jaya, Subang';

  @override
  String get pinYourLocation => '标记你的位置';

  @override
  String get locationPinned => '已标记位置';

  @override
  String get servicesYouOffer => '你提供的服务';

  @override
  String servicePriceLabel(String service, String unit) {
    return '$service价格（每$unit RM）';
  }

  @override
  String get servicePriceHint => '例如：30';

  @override
  String get subscriptionWillRenew => '你的订阅将继续自动续订';

  @override
  String get keepSubscription => '保留我的订阅';
}
