require File.dirname(__FILE__) + '/spec_helper'

RSpec.describe 'db2s3' do
  def load_schema
    `cat '#{File.dirname(__FILE__) + '/mysql_schema.sql'}' | mysql -u #{DBConfig[:user]} #{DBConfig[:database]}`
  end

  def drop_schema
    `cat '#{File.dirname(__FILE__) + '/mysql_drop_schema.sql'}' | mysql -u #{DBConfig[:user]} #{DBConfig[:database]}`
  end

  class Person < ActiveRecord::Base
  end

  it 'loads' do
    expect(DB2S3.new).to be_a(DB2S3)
  end

  if DB2S3::Config.const_defined?('S3')
    it 'can save and restore a backup to S3' do
      db2s3 = DB2S3.new
      load_schema
      Person.create!(:name => "Baxter")
      db2s3.full_backup
      drop_schema
      db2s3.restore
      expect(Person.find_by(:name => "Baxter")).not_to be_nil
    end
  end
end
