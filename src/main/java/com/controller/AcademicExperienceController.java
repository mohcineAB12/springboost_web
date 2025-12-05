package com.controller;

import java.util.Arrays;
import java.util.Date;
import java.util.List;
import java.util.Map;
import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.annotation.IgnoreAuth;
import com.entity.AcademicExperienceEntity;
import com.service.AcademicExperienceService;
import com.utils.MPUtil;
import com.utils.PageUtils;
import com.utils.R;

/**
 * 学术经历控制器
 * 支持教育经历、工作经历、科研经历的CRUD
 */
@RestController
@RequestMapping("/academicexperience")
public class AcademicExperienceController {

    @Autowired
    private AcademicExperienceService academicExperienceService;

    /**
     * 分页列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params, AcademicExperienceEntity entity) {
        EntityWrapper<AcademicExperienceEntity> ew = new EntityWrapper<AcademicExperienceEntity>();
        PageUtils page = academicExperienceService.queryPage(params,
                MPUtil.sort(MPUtil.between(MPUtil.allLike(ew, entity), params), params));
        return R.ok().put("data", page);
    }

    /**
     * 获取用户的所有学术经历
     */
    @RequestMapping("/list")
    public R list(@RequestParam Long userId, @RequestParam String userType) {
        EntityWrapper<AcademicExperienceEntity> ew = new EntityWrapper<AcademicExperienceEntity>();
        ew.eq("user_id", userId).eq("user_type", userType).orderBy("start_date", false);
        List<AcademicExperienceEntity> list = academicExperienceService.selectList(ew);
        return R.ok().put("data", list);
    }

    /**
     * 按类型获取经历
     */
    @RequestMapping("/listByType")
    public R listByType(@RequestParam Long userId, @RequestParam String userType, @RequestParam String experienceType) {
        EntityWrapper<AcademicExperienceEntity> ew = new EntityWrapper<AcademicExperienceEntity>();
        ew.eq("user_id", userId).eq("user_type", userType).eq("experience_type", experienceType).orderBy("start_date",
                false);
        List<AcademicExperienceEntity> list = academicExperienceService.selectList(ew);
        return R.ok().put("data", list);
    }

    /**
     * 详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id) {
        AcademicExperienceEntity entity = academicExperienceService.selectById(id);
        return R.ok().put("data", entity);
    }

    /**
     * 新增
     */
    @RequestMapping("/save")
    public R save(@RequestBody AcademicExperienceEntity entity, HttpServletRequest request) {
        entity.setAddtime(new Date());
        academicExperienceService.insert(entity);
        return R.ok();
    }

    /**
     * 修改
     */
    @RequestMapping("/update")
    public R update(@RequestBody AcademicExperienceEntity entity) {
        academicExperienceService.updateById(entity);
        return R.ok();
    }

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids) {
        academicExperienceService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }

    /**
     * 批量保存用户的学术经历
     */
    @RequestMapping("/saveBatch")
    public R saveBatch(@RequestBody List<AcademicExperienceEntity> list) {
        for (AcademicExperienceEntity entity : list) {
            entity.setAddtime(new Date());
        }
        academicExperienceService.insertBatch(list);
        return R.ok();
    }
}
