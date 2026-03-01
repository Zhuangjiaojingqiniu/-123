package com.venue.core.common.exception;

import com.venue.core.common.result.ResultCodeEnum;
import lombok.Getter;

/**
 * 自定义异常处理类
 * @author lucky
 */


@Getter
public class ServiceException extends RuntimeException {
    // 状态码
    private final Integer code;

    /**
     * 通过状态码和错误消息创建异常对象
     *
     * @param message 消息
     * @param code    状态码
     */
    public ServiceException(String message, Integer code) {
        super(message);
        this.code = code;
    }

    /**
     * 接收枚举类型对象
     *
     * @param resultCodeEnum 枚举类型对象
     */
    public ServiceException(ResultCodeEnum resultCodeEnum) {
        super(resultCodeEnum.getMessage());
        this.code = resultCodeEnum.getCode();
    }

    @Override
    public String toString() {
        return "ServiceException{" +
                "code=" + code +
                ", message=" + this.getMessage() +
                '}';
    }

}
