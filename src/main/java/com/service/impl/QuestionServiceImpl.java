package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.utils.PageUtils;
import com.utils.Query;
import com.dao.QuestionDao;
import com.entity.QuestionEntity;
import com.service.QuestionService;

/**
 * 问答 服务实现类
 */
@Service("questionService")
public class QuestionServiceImpl extends ServiceImpl<QuestionDao, QuestionEntity> implements QuestionService {

    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<QuestionEntity> page = this.selectPage(
                new Query<QuestionEntity>(params).getPage(),
                new EntityWrapper<QuestionEntity>());
        return new PageUtils(page);
    }

    @Override
    public PageUtils queryPage(Map<String, Object> params, Wrapper<QuestionEntity> wrapper) {
        Page<QuestionEntity> page = this.selectPage(
                new Query<QuestionEntity>(params).getPage(),
                wrapper);
        return new PageUtils(page);
    }
}
