package com.dao;

import com.entity.QuestionEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;

/**
 * 问答 Dao 接口
 */
@Mapper
public interface QuestionDao extends BaseMapper<QuestionEntity> {

}
