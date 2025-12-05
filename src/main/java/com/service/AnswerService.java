package com.service;

import com.baomidou.mybatisplus.service.IService;
import com.entity.AnswerEntity;
import com.utils.PageUtils;
import java.util.Map;

/**
 * 回答 服务接口
 */
public interface AnswerService extends IService<AnswerEntity> {
    PageUtils queryPage(Map<String, Object> params);
}
