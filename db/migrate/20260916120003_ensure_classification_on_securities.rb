require_relative "20260916120000_add_classification_to_securities"

# This fork once used version 20260916120000 for a different migration, so
# databases that ran that one skip upstream's. Its steps are safe to run again.
class EnsureClassificationOnSecurities < ActiveRecord::Migration[8.1]
  disable_ddl_transaction!

  def up
    AddClassificationToSecurities.new.up
  end

  def down
  end
end
