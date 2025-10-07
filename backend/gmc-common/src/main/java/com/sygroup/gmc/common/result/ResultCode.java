package com.sygroup.gmc.common.result;

import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public enum ResultCode {
    
    SUCCESS(200, "操作成功"),
    
    PARAM_ERROR(400, "参数错误"),
    UNAUTHORIZED(401, "未授权"),
    FORBIDDEN(403, "禁止访问"),
    NOT_FOUND(404, "资源不存在"),
    METHOD_NOT_ALLOWED(405, "请求方法不允许"),
    
    SYSTEM_ERROR(500, "系统异常"),
    SERVICE_UNAVAILABLE(503, "服务不可用"),
    
    USER_NOT_EXIST(1001, "用户不存在"),
    USER_DISABLED(1002, "用户已禁用"),
    PASSWORD_ERROR(1003, "密码错误"),
    USER_ALREADY_EXIST(1004, "用户已存在"),
    
    ACHIEVEMENT_NOT_FOUND(2001, "科技成果不存在"),
    ACHIEVEMENT_AUDIT_FAILED(2002, "科技成果审核失败"),
    
    REQUIREMENT_NOT_FOUND(3001, "技术需求不存在"),
    REQUIREMENT_CLOSED(3002, "技术需求已关闭"),
    
    MATCH_NOT_FOUND(4001, "匹配记录不存在"),
    MATCH_FAILED(4002, "匹配失败"),
    
    FILE_UPLOAD_FAILED(5001, "文件上传失败"),
    FILE_NOT_FOUND(5002, "文件不存在"),
    
    AI_SERVICE_ERROR(6001, "AI服务异常"),
    AI_MODEL_NOT_AVAILABLE(6002, "AI模型不可用");
    
    private final Integer code;
    private final String message;
}