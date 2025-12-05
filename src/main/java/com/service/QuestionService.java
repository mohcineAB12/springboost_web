package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.entity.QuestionEntity;
import com.utils.PageUtils;
import java.util.Map;

/**
 * 问答 服务接口
 */
public interface QuestionService extends IService<QuestionEntity> {
    PageUtils queryPage(Map<String, Object> params);

    PageUtils queryPage(Map<String, Object> params, Wrapper<QuestionEntity> wrapper);
}
