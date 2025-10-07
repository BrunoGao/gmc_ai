package com.sygroup.gmc.common.log.annotation;

import java.lang.annotation.*;

@Target({ElementType.METHOD, ElementType.TYPE})
@Retention(RetentionPolicy.RUNTIME)
@Documented
public @interface OperationAudit {
    
    String value() default "";
    
    String operation() default "";
    
    String operationType() default "";
    
    String module() default "";
    
    boolean recordRequest() default true;
    
    boolean recordResponse() default true;
    
    boolean recordError() default true;
    
    String businessType() default "";
    
    String businessIdExpression() default "";
}