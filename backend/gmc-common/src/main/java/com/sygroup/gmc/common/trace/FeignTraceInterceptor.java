package com.sygroup.gmc.common.trace;

import cn.hutool.core.util.StrUtil;
import feign.RequestInterceptor;
import feign.RequestTemplate;
import org.slf4j.MDC;
import org.springframework.stereotype.Component;

@Component
public class FeignTraceInterceptor implements RequestInterceptor {
    
    @Override
    public void apply(RequestTemplate template) {
        String traceId = MDC.get("traceId");
        String spanId = MDC.get("spanId");
        
        if (StrUtil.isNotBlank(traceId)) {
            template.header("X-Trace-Id", traceId);
        }
        
        if (StrUtil.isNotBlank(spanId)) {
            template.header("X-Span-Id", spanId);
        }
    }
}