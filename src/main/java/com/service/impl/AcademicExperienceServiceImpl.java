package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.utils.PageUtils;
import com.utils.Query;
import com.dao.AcademicExperienceDao;
import com.entity.AcademicExperienceEntity;
import com.service.AcademicExperienceService;

/**
 * 学术经历 服务实现类
 */
@Service("academicExperienceService")
public class AcademicExperienceServiceImpl extends ServiceImpl<AcademicExperienceDao, AcademicExperienceEntity>
        implements AcademicExperienceService {

    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<AcademicExperienceEntity> page = this.selectPage(
                new Query<AcademicExperienceEntity>(params).getPage(),
                new EntityWrapper<AcademicExperienceEntity>());
        return new PageUtils(page);
    }

    @Override
    public PageUtils queryPage(Map<String, Object> params, Wrapper<AcademicExperienceEntity> wrapper) {
        Page<AcademicExperienceEntity> page = this.selectPage(
                new Query<AcademicExperienceEntity>(params).getPage(),
                wrapper);
        return new PageUtils(page);
    }
}
