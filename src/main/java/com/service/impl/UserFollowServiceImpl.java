package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.utils.PageUtils;
import com.utils.Query;
import com.dao.UserFollowDao;
import com.entity.UserFollowEntity;
import com.service.UserFollowService;

/**
 * 用户关注 服务实现类
 */
@Service("userFollowService")
public class UserFollowServiceImpl extends ServiceImpl<UserFollowDao, UserFollowEntity> implements UserFollowService {

    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<UserFollowEntity> page = this.selectPage(
                new Query<UserFollowEntity>(params).getPage(),
                new EntityWrapper<UserFollowEntity>());
        return new PageUtils(page);
    }
}
