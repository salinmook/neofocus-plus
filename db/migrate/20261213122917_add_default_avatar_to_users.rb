class AddDefaultAvatarToUsers < ActiveRecord::Migration[7.1]
  def up
    change_column_default :users, :avatar, "profile-avatar-1"
    execute "UPDATE users SET avatar = 'profile-avatar-1' WHERE avatar IS NULL or avatar = ''"
  end

  def down
    change_column_default :users, :avatar, nil
  end
end
