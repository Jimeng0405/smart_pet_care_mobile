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
}
