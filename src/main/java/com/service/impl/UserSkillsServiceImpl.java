package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.utils.PageUtils;
import com.utils.Query;
import com.dao.UserSkillsDao;
import com.entity.UserSkillsEntity;
import com.service.UserSkillsService;

/**
 * 用户技能 服务实现类
 */
@Service("userSkillsService")
public class UserSkillsServiceImpl extends ServiceImpl<UserSkillsDao, UserSkillsEntity> implements UserSkillsService {

    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<UserSkillsEntity> page = this.selectPage(
                new Query<UserSkillsEntity>(params).getPage(),
                new EntityWrapper<UserSkillsEntity>());
        return new PageUtils(page);
    }

    @Override
    public PageUtils queryPage(Map<String, Object> params, Wrapper<UserSkillsEntity> wrapper) {
        Page<UserSkillsEntity> page = this.selectPage(
                new Query<UserSkillsEntity>(params).getPage(),
                wrapper);
        return new PageUtils(page);
    }
}
