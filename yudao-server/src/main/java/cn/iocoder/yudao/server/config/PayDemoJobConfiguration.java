package cn.iocoder.yudao.server.config;

import cn.iocoder.yudao.module.infra.service.job.JobService;
import org.quartz.JobKey;
import org.quartz.Scheduler;
import org.springframework.boot.ApplicationRunner;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration(proxyBeanMethods = false)
@ConditionalOnProperty(name = "yudao.pay.demo.enabled", havingValue = "true")
public class PayDemoJobConfiguration {

    @Bean
    ApplicationRunner initializePayDemoJobs(Scheduler scheduler, JobService jobService) {
        return args -> {
            if (!scheduler.checkExists(JobKey.jobKey("payNotifyJob"))) {
                jobService.syncJob();
            }
        };
    }

}
