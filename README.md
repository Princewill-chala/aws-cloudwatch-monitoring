#  AWS CloudWatch Monitoring

![CloudWatch Banner](screenshots/cloudwatch_banner.png)
> *Monitor. Alert. Recover. Building resilient AWS infrastructure with Amazon CloudWatch.*

##  Project Overview

This project demonstrates how to use **Amazon CloudWatch** to monitor AWS resources by creating performance alarms, configuring Amazon SNS notifications, and enabling automatic EC2 instance recovery.

Amazon CloudWatch is a monitoring and observability service that collects metrics, monitors resource performance, triggers alarms, and automates responses to infrastructure events.

In this hands-on project, I configured CloudWatch to monitor **EC2 CPU Utilization**, created an **Amazon SNS notification topic**, and implemented an **EC2 Recovery Alarm** that automatically recovers an instance when a system status check fails.

---

#  Project Objectives

- Monitor EC2 performance using Amazon CloudWatch
- Explore CloudWatch Metrics
- Create CloudWatch Alarms
- Configure Amazon SNS email notifications
- Automatically recover an EC2 instance after a system failure
- Improve AWS infrastructure observability

---

#  Architecture

```text
                  +----------------------+
                  |     Amazon EC2       |
                  +----------+-----------+
                             |
                    CPU / Status Checks
                             |
                             ▼
                  +----------------------+
                  |   Amazon CloudWatch  |
                  |----------------------|
                  | Metrics              |
                  | Alarms               |
                  | Dashboards           |
                  +----------+-----------+
                             |
                     Alarm Triggered
                             |
               +-------------+-------------+
               |                           |
               ▼                           ▼
      Amazon SNS Topic          EC2 Auto Recovery
               |
               ▼
      Email Notification
```

---

#  AWS Services Used

- Amazon CloudWatch
- Amazon EC2
- Amazon SNS

---

#  Step 1 – Open Amazon CloudWatch

Log in to the AWS Management Console and search for **CloudWatch** from the search bar.

CloudWatch serves as the central monitoring service for AWS resources.

It allows administrators to:

- Monitor resource performance
- View metrics
- Configure alarms
- Build dashboards
- Analyze logs

![CloudWatch Console](screenshots/cloudwatch.png)

---

#  Step 2 – Explore CloudWatch Metrics

From the CloudWatch navigation pane, select:

**Metrics → All Metrics**

CloudWatch provides metrics for numerous AWS services including:

- Amazon EC2
- Amazon S3
- AWS Lambda
- Amazon CloudFront
- Amazon RDS
- DynamoDB
- EBS
- ECS

For this project, I selected **Amazon EC2** because the objective was to monitor CPU utilization.

![CloudWatch Metrics](screenshots/metrics.png)

---

#  Step 3 – Create a CloudWatch Alarm

From the CloudWatch navigation pane, select:

**Alarms → All Alarms → Create Alarm**

CloudWatch alarms continuously monitor AWS metrics and automatically perform actions when predefined thresholds are reached.

Creating alarms enables proactive monitoring and helps identify potential infrastructure issues before they affect application availability.

![CloudWatch Alarms](screenshots/alarms.png)

---

#  Step 4 – Select the EC2 Metric

Click **Select Metric** and navigate through the following options:

```
EC2
   └── Per-Instance Metrics
```

Select the **CPUUtilization** metric for the EC2 instance you want to monitor.

CPU Utilization measures the percentage of CPU resources being consumed by the instance over time. Monitoring this metric helps identify performance bottlenecks and unusually high workloads.

After selecting the metric, click **Select Metric**.

---

#  Step 5 – Configure the Alarm Conditions

Configure the alarm with the following settings:

| Setting | Value |
|----------|-------|
| Metric | CPUUtilization |
| Statistic | Average |
| Threshold Type | Static |
| Condition | Greater than |
| Threshold Value | **80%** |
| Period | Default |
| Evaluation Period | Default |

This configuration instructs CloudWatch to trigger an alarm whenever the average CPU utilization exceeds **80%** during the evaluation period.

High CPU utilization may indicate:

- Heavy application workload
- Insufficient compute resources
- Infinite processes
- Performance bottlenecks

---

#  Step 6 – Configure Amazon SNS Notifications

When the alarm enters the **ALARM** state, CloudWatch can automatically notify administrators using **Amazon Simple Notification Service (SNS).**

Under **Notifications**:

- Select **Create new topic**
- Topic Name:

```
Default CloudWatch Alarms Topic
```

- Enter your email address
- Click **Create Topic**

CloudWatch automatically creates an SNS Topic that will receive alarm events.

![Notification Topic](screenshots/notification_topic.png)

> **Note**
>
> Whenever the alarm threshold is exceeded, Amazon CloudWatch publishes a message to the configured SNS Topic.
>
> Amazon SNS then sends an email notification to the subscribed email address, allowing administrators to respond quickly to infrastructure issues.

---

#  Step 7 – Configure Alarm Details

Provide the alarm information.

| Setting | Value |
|----------|-------|
| Alarm Name | Demo Alarm |
| Description | Monitor EC2 CPU Utilization |

Review the configuration and click **Next**, then choose **Create Alarm**.

After creation, CloudWatch begins monitoring the selected EC2 instance immediately.

![Created CloudWatch Alarms](screenshots/cloudwatch_alarms.png)

---

#  Result

The CloudWatch alarm is now actively monitoring the EC2 instance.

Whenever CPU utilization exceeds **80%**, the following sequence occurs:

```text
EC2 CPU > 80%
        │
        ▼
CloudWatch Alarm Triggered
        │
        ▼
Amazon SNS Topic
        │
        ▼
Email Notification Sent
```

This enables proactive infrastructure monitoring and rapid response to performance issues.

---

#  Step 8 – Launch an Amazon EC2 Instance

To demonstrate CloudWatch monitoring on a live resource, launch an Amazon EC2 instance from the AWS Management Console.

After the instance reaches the **Running** state:

1. Open the **EC2 Dashboard**
2. Select your EC2 instance
3. Review the **Monitoring** tab to view the instance's performance metrics collected by Amazon CloudWatch.

CloudWatch automatically collects basic monitoring metrics such as:

- CPU Utilization
- Network In
- Network Out
- Disk Read Operations
- Disk Write Operations
- Status Checks



![EC2 Instance](screenshots/ec2_instance.png)

---

#  Step 9 – Configure an EC2 Recovery Alarm

CloudWatch can automatically recover an EC2 instance if the underlying AWS hardware experiences a system failure.

To configure the recovery alarm:

1. Select the EC2 instance.
2. Choose **Status and alarms**.
3. Click **Manage CloudWatch alarms**.
4. Select **Create status check alarm** (or edit an existing status alarm).
5. Configure the following settings:

| Setting | Value |
|----------|-------|
| Alarm Type | Status Check |
| Status Check | **StatusCheckFailed_System** |
| Alarm Action | Recover this instance |

The **StatusCheckFailed_System** metric monitors the health of the underlying AWS infrastructure rather than the operating system running inside the instance.

When this status check fails, CloudWatch automatically initiates an EC2 recovery action, moving the instance to healthy hardware while preserving its instance ID, private IP address, Elastic IP (if attached), and EBS volumes.

![Manage CloudWatch Alarms](screenshots/manage_cloudwatch_alarms.png)

> **Note**
>
> Automatic recovery is supported only for eligible EC2 instance families and applies to **system status check failures**, not application or operating system issues.

---

#  Project Outcome

At the end of this project, I successfully:

- Explored Amazon CloudWatch metrics.
- Monitored Amazon EC2 performance.
- Created a CloudWatch alarm for CPU utilization.
- Configured an Amazon SNS topic for email notifications.
- Verified the alarm configuration.
- Implemented an EC2 automatic recovery alarm using system status checks.
- Improved the observability and resilience of AWS infrastructure.

---

#  Key Concepts Learned

- Amazon CloudWatch
- Cloud Monitoring
- Infrastructure Observability
- CloudWatch Metrics
- CloudWatch Alarms
- CPU Utilization Monitoring
- Amazon SNS
- Email Notifications
- EC2 Status Checks
- Automatic EC2 Recovery
- AWS Monitoring Best Practices

---

#  Cleanup

To avoid unnecessary AWS charges:

- Delete the CloudWatch alarms.
- Delete the Amazon SNS topic and email subscription.
- Terminate the EC2 instance.
- Verify that no unused resources remain in your AWS account.

---

#  Skills Demonstrated

- AWS Cloud Monitoring
- Amazon CloudWatch
- Amazon EC2
- Amazon SNS
- Alarm Configuration
- Infrastructure Monitoring
- Incident Notification
- EC2 Auto Recovery
- AWS Operations
- Cloud Infrastructure Management

---

#  References

- AWS CloudWatch Documentation
- Amazon EC2 User Guide
- Amazon SNS Documentation

---

## Author

Elochukwu Princewill

Cloud Computing • Cybersecurity 

---

## ⭐ If you found this project helpful

Feel free to ⭐ star this repository and explore my other AWS hands-on projects as I continue building practical cloud engineering solutions.

---