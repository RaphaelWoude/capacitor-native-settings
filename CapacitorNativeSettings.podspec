require 'json'

package = JSON.parse(File.read(File.join(__dir__, 'package.json')))
repository_url = package['repository']['url'].sub(/\Agit\+/, '')

Pod::Spec.new do |s|
  s.name = 'CapacitorNativeSettings'
  s.version = package['version']
  s.summary = package['description']
  s.license = package['license']
  s.homepage = repository_url
  s.author = package['author']
  s.source = { :git => repository_url, :tag => s.version.to_s }
  s.source_files = 'ios/Sources/**/*.{swift,h,m,c,cc,mm,cpp}'
  s.ios.deployment_target = '16.0'
  s.dependency 'Capacitor'
  s.swift_version = '5.1'
end
