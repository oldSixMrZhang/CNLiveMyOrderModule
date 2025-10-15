#
# Be sure to run `pod lib lint CNLiveMyOrderModule.podspec' to ensure this is a
# valid spec before submitting.
#
# Any lines starting with a # are optional, but their use is encouraged
# To learn more about a Podspec see https://guides.cocoapods.org/syntax/podspec.html
#

Pod::Spec.new do |s|
  s.name             = 'CNLiveMyOrderModule'
  s.version          = '0.0.1'
  s.summary          = '我的订单组件化'

# This description is used to generate tags and improve search results.
#   * Think: What does it do? Why did you write it? What is the focus?
#   * Try to keep it short, snappy and to the point.
#   * Write the description between the DESC delimiters below.
#   * Finally, don't worry about the indent, CocoaPods strips it!

  s.description      = <<-DESC
TODO: Add long description of the pod here.
                       DESC

  s.homepage         = 'http://bj.gitlab.cnlive.com/ios-team/CNLiveMyOrderModule'
  # s.screenshots     = 'www.example.com/screenshots_1', 'www.example.com/screenshots_2'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { '殷巧娟' => '1427945373@qq.com' }
  s.source           = { :git => 'http://bj.gitlab.cnlive.com/ios-team/CNLiveMyOrderModule.git', :tag => s.version.to_s }
  # s.social_media_url = 'https://twitter.com/<TWITTER_USERNAME>'

  s.ios.deployment_target = '9.0'

 # s.source_files = 'CNLiveMyOrderModule/Classes/**/*'
  s.subspec 'Model' do |model|
      model.source_files = 'CNLiveMyOrderModule/Classes/Model/*.{h,m}'
  end
  s.subspec 'ViewModel' do |viewModel|
       viewModel.source_files = 'CNLiveMyOrderModule/Classes/ViewModel/*.{h,m}'
       viewModel.dependency 'CNLiveMyOrderModule/Model'
   end
  s.subspec 'View' do |view|
       view.source_files = 'CNLiveMyOrderModule/Classes/View/*.{h,m}'
#       view.dependency 'CNLiveMyOrderModule/Model'
       view.dependency 'CNLiveMyOrderModule/ViewModel'
   end
   s.subspec 'Controller' do |controller|
      controller.source_files = 'CNLiveMyOrderModule/Classes/Controller/*.{h,m}'
      controller.dependency 'CNLiveMyOrderModule/View'
#      controller.dependency 'CNLiveMyOrderModule/Model'
#      controller.dependency 'CNLiveMyOrderModule/ViewModel'
  end
  s.subspec 'Module' do |modules|
      modules.source_files = 'CNLiveMyOrderModule/Classes/Module/*.{h,m}'
  end
  s.subspec 'Service' do |service|
      service.source_files = 'CNLiveMyOrderModule/Classes/Service/*.{h,m}'
      service.dependency 'CNLiveMyOrderModule/Controller'
  end
  s.dependency 'CNLiveBeeHive'
  s.dependency 'CNLiveServices'
  #基础库
  #s.dependency 'CNLiveCommonClass'
  s.dependency 'CNLiveBaseKit'
  s.dependency 'CNLiveCommonCategory'
  s.dependency 'CNLiveCustomUI'
  #环境库
  s.dependency 'CNLiveEnvironment'
  #用户库
  s.dependency 'CNLiveUserManagement'
  #IM
  s.dependency 'CNLiveIMBaseSDK'
  #相册
  s.dependency 'CNLiveImagePickerController'
  #网络请求
  s.dependency 'CNLiveRequestBastKit'
  #三方库
  s.dependency 'CNLiveTripartiteManagement/Masonry'
  s.dependency 'CNLiveTripartiteManagement/QMUIKit'
  s.dependency 'CNLiveTripartiteManagement/YYKit'
  s.dependency 'CNLiveTripartiteManagement/MJExtension'
  s.dependency 'CNLiveTripartiteManagement/SDWebImage'
  s.dependency 'CNLiveTripartiteManagement/MJRefresh'
  s.dependency 'JXCategoryView'
  #电商库
  s.dependency 'DSCnliveShopSDK'
  s.dependency 'CNLiveManager'
  s.dependency 'CNLiveQrCodeModule'
  #业务基础库
  #s.dependency 'CNLiveBusinessBaseModule'
  #s.dependency 'CNLiveCategory'
  #如果依赖组件报找不到文件加上这个
  s.user_target_xcconfig = { 'CLANG_ALLOW_NON_MODULAR_INCLUDES_IN_FRAMEWORK_MODULES' => 'YES'
   }
   s.resource_bundles = {
     'CNLiveMyOrderModule' => ['CNLiveMyOrderModule/Assets/CNLiveMyOrderModule.bundle']
   }

  # s.public_header_files = 'Pod/Classes/**/*.h'
   s.frameworks = 'UIKit', 'Foundation'
  s.static_framework = true
end
