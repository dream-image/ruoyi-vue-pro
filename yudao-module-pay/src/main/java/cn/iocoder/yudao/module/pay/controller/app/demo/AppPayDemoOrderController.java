package cn.iocoder.yudao.module.pay.controller.app.demo;

import cn.iocoder.yudao.framework.common.pojo.CommonResult;
import cn.iocoder.yudao.framework.common.pojo.PageParam;
import cn.iocoder.yudao.framework.common.pojo.PageResult;
import cn.iocoder.yudao.framework.common.util.object.BeanUtils;
import cn.iocoder.yudao.module.pay.controller.admin.demo.vo.order.PayDemoOrderCreateReqVO;
import cn.iocoder.yudao.module.pay.controller.admin.demo.vo.order.PayDemoOrderRespVO;
import cn.iocoder.yudao.module.pay.service.demo.PayDemoOrderService;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.annotation.Resource;
import jakarta.validation.Valid;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import static cn.iocoder.yudao.framework.common.pojo.CommonResult.success;
import static cn.iocoder.yudao.framework.web.core.util.WebFrameworkUtils.getLoginUserId;
import static cn.iocoder.yudao.framework.web.core.util.WebFrameworkUtils.getLoginUserType;

@Tag(name = "用户 APP - 示例订单")
@RestController
@RequestMapping("/pay/demo-order")
@Validated
public class AppPayDemoOrderController {

    @Resource
    private PayDemoOrderService payDemoOrderService;

    @PostMapping("/create")
    public CommonResult<Long> createOrder(@Valid @RequestBody PayDemoOrderCreateReqVO request) {
        return success(payDemoOrderService.createDemoOrder(getLoginUserId(), getLoginUserType(), request));
    }

    @GetMapping("/page")
    public CommonResult<PageResult<PayDemoOrderRespVO>> getOrderPage(@Valid PageParam request) {
        return success(BeanUtils.toBean(
                payDemoOrderService.getDemoOrderPage(request, getLoginUserId(), getLoginUserType()),
                PayDemoOrderRespVO.class));
    }

}
