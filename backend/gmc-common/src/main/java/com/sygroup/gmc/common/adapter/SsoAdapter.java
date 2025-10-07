package com.sygroup.gmc.common.adapter;

import com.sygroup.gmc.common.result.Result;

public interface SsoAdapter {
    
    Result<UserInfo> exchangeTicket(String ticket);
    
    Result<Boolean> validateToken(String token);
    
    Result<Void> logout(String token);
    
    Result<UserInfo> getUserInfo(String token);
    
    public static class UserInfo {
        private String userId;
        private String username;
        private String realName;
        private String email;
        private String orgId;
        private String orgName;
        private java.util.List<String> roles;
        
        // getters and setters
        public String getUserId() { return userId; }
        public void setUserId(String userId) { this.userId = userId; }
        
        public String getUsername() { return username; }
        public void setUsername(String username) { this.username = username; }
        
        public String getRealName() { return realName; }
        public void setRealName(String realName) { this.realName = realName; }
        
        public String getEmail() { return email; }
        public void setEmail(String email) { this.email = email; }
        
        public String getOrgId() { return orgId; }
        public void setOrgId(String orgId) { this.orgId = orgId; }
        
        public String getOrgName() { return orgName; }
        public void setOrgName(String orgName) { this.orgName = orgName; }
        
        public java.util.List<String> getRoles() { return roles; }
        public void setRoles(java.util.List<String> roles) { this.roles = roles; }
    }
}