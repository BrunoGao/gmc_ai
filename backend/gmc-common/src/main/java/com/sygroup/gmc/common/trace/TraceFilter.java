package com.sygroup.gmc.common.trace;

import cn.hutool.core.util.IdUtil;
import cn.hutool.core.util.StrUtil;
import lombok.extern.slf4j.Slf4j;
import org.slf4j.MDC;
import org.springframework.core.annotation.Order;
import org.springframework.stereotype.Component;

import jakarta.servlet.*;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@Slf4j
@Component
@Order(1)
public class TraceFilter implements Filter {
    
    private static final String TRACE_ID = "traceId";
    private static final String SPAN_ID = "spanId";
    private static final String X_TRACE_ID = "X-Trace-Id";
    private static final String X_SPAN_ID = "X-Span-Id";
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) 
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        
        try {
            // 获取或生成TraceId
            String traceId = httpRequest.getHeader(X_TRACE_ID);
            if (StrUtil.isBlank(traceId)) {
                traceId = generateTraceId();
            }
            
            // 获取或生成SpanId
            String spanId = httpRequest.getHeader(X_SPAN_ID);
            if (StrUtil.isBlank(spanId)) {
                spanId = generateSpanId();
            }
            
            // 设置MDC
            MDC.put(TRACE_ID, traceId);
            MDC.put(SPAN_ID, spanId);
            
            // 设置响应头
            httpResponse.setHeader(X_TRACE_ID, traceId);
            httpResponse.setHeader(X_SPAN_ID, spanId);
            
            // 执行请求
            chain.doFilter(request, response);
            
        } finally {
            // 清理MDC
            MDC.remove(TRACE_ID);
            MDC.remove(SPAN_ID);
        }
    }
    
    private String generateTraceId() {
        return IdUtil.fastSimpleUUID();
    }
    
    private String generateSpanId() {
        return IdUtil.fastSimpleUUID();
    }
}