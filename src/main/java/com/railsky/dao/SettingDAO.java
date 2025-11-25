package com.railsky.dao;

import com.railsky.config.DBConnection;
import com.railsky.model.Setting;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SettingDAO {

    public List<Setting> getAllSettings() {
        List<Setting> settings = new ArrayList<>();
        String sql = "SELECT * FROM settings";
        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                settings.add(mapResultSetToSetting(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return settings;
    }

    public boolean updateSetting(String key, String value) {
        String sql = "UPDATE settings SET value = ? WHERE key_name = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, value);
            stmt.setString(2, key);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    private Setting mapResultSetToSetting(ResultSet rs) throws SQLException {
        Setting setting = new Setting();
        setting.setId(rs.getInt("id"));
        setting.setKeyName(rs.getString("key_name"));
        setting.setValue(rs.getString("value"));
        return setting;
    }
}
