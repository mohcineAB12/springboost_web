package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.entity.AcademicExperienceEntity;
import com.utils.PageUtils;
import java.util.Map;

/**
 * 学术经历 服务接口
 */
public interface AcademicExperienceService extends IService<AcademicExperienceEntity> {
    PageUtils queryPage(Map<String, Object> params);

    PageUtils queryPage(Map<String, Object> params, Wrapper<AcademicExperienceEntity> wrapper);
}
