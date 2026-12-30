# Renumbered from 20260916120000, which upstream also uses. Databases that ran
# it under the old number already have the column.
class AddBudgetRolloverEnabledToFamilies < ActiveRecord::Migration[7.2]
  def change
    add_column :families, :budget_rollover_enabled, :boolean, default: false, null: false, if_not_exists: true
  end
end
