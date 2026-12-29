require 'rspec'
require 'active_record'
require File.dirname(__FILE__) + '/../lib/db2s3'
if File.exist?(File.dirname(__FILE__) + '/s3_config.rb')
  require File.dirname(__FILE__) + '/s3_config.rb'
else
  puts "s3_config.rb does not exist - not running live tests"
end

DBConfig = {
  :adapter  => "mysql2",
  :encoding => "utf8",
  :database => 'db2s3_unittest',
  :user     => "root"
}

ActiveRecord::Base.configurations = { 'production' => DBConfig }
# Only the live spec needs MySQL (and the mysql2 gem).
ActiveRecord::Base.establish_connection(:production) if DB2S3::Config.const_defined?('S3')
