package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.entity.UserSkillsEntity;
import com.utils.PageUtils;
import java.util.Map;

/**
 * 用户技能 服务接口
 */
public interface UserSkillsService extends IService<UserSkillsEntity> {
    PageUtils queryPage(Map<String, Object> params);

    PageUtils queryPage(Map<String, Object> params, Wrapper<UserSkillsEntity> wrapper);
}
