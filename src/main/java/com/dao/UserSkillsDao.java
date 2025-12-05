package com.dao;

import com.entity.UserSkillsEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
 * 用户技能 Dao 接口
 */
@Mapper
public interface UserSkillsDao extends BaseMapper<UserSkillsEntity> {

}
