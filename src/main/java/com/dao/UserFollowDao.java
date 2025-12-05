package com.dao;

import com.entity.UserFollowEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
 * 用户关注 Dao 接口
 */
@Mapper
public interface UserFollowDao extends BaseMapper<UserFollowEntity> {

}
