package com.controller;

import java.util.*;
import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.entity.UserSkillsEntity;
import com.service.UserSkillsService;
import com.utils.MPUtil;
import com.utils.PageUtils;
import com.utils.R;

/**
 * 用户技能控制器
 * 支持技能标签管理和雷达图数据
 */
@RestController
@RequestMapping("/userskills")
public class UserSkillsController {

    @Autowired
    private UserSkillsService userSkillsService;

    /**
     * 分页列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params, UserSkillsEntity entity) {
        EntityWrapper<UserSkillsEntity> ew = new EntityWrapper<UserSkillsEntity>();
        PageUtils page = userSkillsService.queryPage(params,
                MPUtil.sort(MPUtil.between(MPUtil.allLike(ew, entity), params), params));
        return R.ok().put("data", page);
    }

    /**
     * 获取用户的所有技能
     */
    @RequestMapping("/list")
    public R list(@RequestParam Long userId, @RequestParam String userType) {
        EntityWrapper<UserSkillsEntity> ew = new EntityWrapper<UserSkillsEntity>();
        ew.eq("user_id", userId).eq("user_type", userType).orderBy("proficiency", false);
        List<UserSkillsEntity> list = userSkillsService.selectList(ew);
        return R.ok().put("data", list);
    }

    /**
     * 获取用户技能的雷达图数据
     * 按分类分组返回
     */
    @RequestMapping("/radar")
    public R getRadarData(@RequestParam Long userId, @RequestParam String userType) {
        EntityWrapper<UserSkillsEntity> ew = new EntityWrapper<UserSkillsEntity>();
        ew.eq("user_id", userId).eq("user_type", userType);
        List<UserSkillsEntity> list = userSkillsService.selectList(ew);

        // 按分类分组
        Map<String, List<Map<String, Object>>> radarData = new HashMap<>();
        for (UserSkillsEntity skill : list) {
            String category = skill.getSkillCategory();
            if (!radarData.containsKey(category)) {
                radarData.put(category, new ArrayList<>());
            }
            Map<String, Object> skillData = new HashMap<>();
            skillData.put("name", skill.getSkillName());
            skillData.put("value", skill.getProficiency());
            radarData.get(category).add(skillData);
        }

        return R.ok().put("data", radarData);
    }

    /**
     * 详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id) {
        UserSkillsEntity entity = userSkillsService.selectById(id);
        return R.ok().put("data", entity);
    }

    /**
     * 新增
     */
    @RequestMapping("/save")
    public R save(@RequestBody UserSkillsEntity entity) {
        entity.setAddtime(new Date());
        userSkillsService.insert(entity);
        return R.ok();
    }

    /**
     * 修改
     */
    @RequestMapping("/update")
    public R update(@RequestBody UserSkillsEntity entity) {
        userSkillsService.updateById(entity);
        return R.ok();
    }

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids) {
        userSkillsService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }

    /**
     * 批量保存/更新用户技能
     */
    @RequestMapping("/saveBatch")
    public R saveBatch(@RequestParam Long userId, @RequestParam String userType,
            @RequestBody List<UserSkillsEntity> list) {
        // 先删除用户原有的技能
        EntityWrapper<UserSkillsEntity> ew = new EntityWrapper<UserSkillsEntity>();
        ew.eq("user_id", userId).eq("user_type", userType);
        userSkillsService.delete(ew);

        // 再批量插入新的技能
        for (UserSkillsEntity entity : list) {
            entity.setUserId(userId);
            entity.setUserType(userType);
            entity.setAddtime(new Date());
        }
        if (!list.isEmpty()) {
            userSkillsService.insertBatch(list);
        }
        return R.ok();
    }
}
