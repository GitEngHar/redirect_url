class SafetyRedirectUrl < ApplicationRecord
  # DB Record <=> ActiveRecordの結び付け
  # Classの記述が何にもなくても自動で紐づけている (ActiveRecordの機能)
  # h SQKの構築を抽象化する機能やコネクションプール, 接続情報を隠蔽している
  # ビジネスロジックの実装
  # バリデーションやレコード保存時などに実行するコールバックなども実行する役割
  # ActiveRecord_Relationクラスはlimitやorderを呼び出すことが可能
  # QueryInterfaceといってActiveRecordに対応したメソッドを呼び出すことが可能
  # ActiveRecordに対してQueryInterfaceが呼び出されると、ReturnされるクラスがRelationになる
  # 呼び出したQueryInterfaceはActiveRecord::Relationのインスタンスに蓄積され、どんなSQLを発行するのかが蓄積される
  # データが必要になった時点でSQLが発行され実行される
  # メソッドをチェインしてSQLクエリを構築するような設計思想
  # belongs_to :site_info
  validate do |safety_redirect_url|
    unless safety_redirect_url.domain.include?('https://') || safety_redirect_url.domain.include?('http://')
      safety_redirect_url.errors[:domain] << 'is not a valid URL'
    end
  end
  after_destroy do
    Rails.logger.info "SiteInfo is deleted: #{attributes}"
  end
end