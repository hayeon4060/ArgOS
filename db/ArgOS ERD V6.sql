CREATE TABLE "alarm_event" (
	"alarm_id"	BIGINT		NOT NULL,
	"event_id"	BIGINT		NOT NULL
);

CREATE TABLE "control_unit_sensor" (
	"hazard"	VARCHAR(4)		NOT NULL,
	"unit_id"	BIGINT		NOT NULL,
	"sensor_id"	BIGINT		NOT NULL
);

CREATE TABLE "app_user" (
	"user_id"	BIGINT		NOT NULL,
	"plant_id"	BIGINT		NULL,
	"role_id"	BIGINT		NULL,
	"login_id"	VARCHAR(30)		NULL,
	"password_hash"	VARCHAR(100)		NULL,
	"name"	VARCHAR(30)		NULL,
	"phone"	VARCHAR(20)		NULL,
	"fcm_token"	VARCHAR(255)		NULL,
	"is_active"	BOOLEAN		NULL,
	"pw_reset_required"	BOOLEAN		NULL,
	"created_at"	DATETIME(3)		NULL,
	"updated_at"	DATETIME(3)		NULL
);

CREATE TABLE "fire_incident" (
	"fire_id"	BIGINT		NOT NULL,
	"alarm_id"	BIGINT		NULL,
	"plant_id"	BIGINT		NULL,
	"process_id"	BIGINT		NULL,
	"equipment_id"	BIGINT		NULL,
	"pos_x"	DOUBLE		NULL,
	"pos_y"	DOUBLE		NULL,
	"max_temp"	DOUBLE		NULL,
	"detected_at"	DATETIME(3)		NULL,
	"broadcast_started_at"	DATETIME(3)		NULL,
	"broadcast_ended_at"	DATETIME(3)		NULL,
	"hq_notified_at"	DATETIME(3)		NULL,
	"unlock_fail_count"	SMALLINT		NULL,
	"status"	VARCHAR(10)		NULL,
	"cleared_by"	BIGINT		NULL,
	"cleared_at"	DATETIME(3)		NULL
);

CREATE TABLE "sensor_event" (
	"event_id"	BIGINT		NOT NULL,
	"edge_key"	VARCHAR(40)		NULL,
	"sensor_id"	BIGINT		NULL,
	"threshold_id"	BIGINT		NULL,
	"stage"	SMALLINT		NULL,
	"max_stage"	SMALLINT		NULL,
	"rule"	VARCHAR(10)		NULL,
	"started_at"	DATETIME(3)		NULL,
	"ended_at"	DATETIME(3)		NULL,
	"peak_value"	DOUBLE		NULL,
	"roi"	JSON		NULL,
	"image_file_id"	BIGINT		NULL,
	"plc_ok"	TINYINT(1)		NULL
);

CREATE TABLE "doc_form" (
	"form_type"	VARCHAR(4)		NOT NULL,
	"name"	VARCHAR(50)		NULL,
	"field_schema"	JSON		NULL,
	"version"	SMALLINT		NULL
);

CREATE TABLE "equipment_command" (
	"command_id"	BIGINT		NOT NULL,
	"equipment_id"	BIGINT		NULL,
	"alarm_id"	BIGINT		NULL,
	"command"	VARCHAR(10)		NULL,
	"value"	DOUBLE		NULL,
	"source"	VARCHAR(8)		NULL,
	"result"	VARCHAR(10)		NULL,
	"requested_by"	BIGINT		NULL,
	"requested_at"	DATETIME(3)		NULL,
	"approved_by"	BIGINT		NULL,
	"approved_at"	DATETIME(3)		NULL,
	"expires_at"	DATETIME(3)		NULL,
	"completed_at"	DATETIME(3)		NULL,
	"result_detail"	JSON		NULL
);

CREATE TABLE "chat_message" (
	"msg_id"	BIGINT		NOT NULL,
	"plant_id"	BIGINT		NULL,
	"sender_id"	BIGINT		NULL,
	"schedule_id"	BIGINT		NULL,
	"alarm_id"	BIGINT		NULL,
	"body"	TEXT		NULL,
	"sent_at"	DATETIME(3)		NULL
);

CREATE TABLE "sensor" (
	"sensor_id"	BIGINT		NOT NULL,
	"tag"	VARCHAR(20)		NULL,
	"equipment_id"	BIGINT		NULL,
	"sensor_type"	VARCHAR(2)		NULL,
	"unit"	VARCHAR(10)		NULL,
	"connection"	VARCHAR(4)		NULL,
	"stream_url"	VARCHAR(300)		NULL,
	"sample_sec"	SMALLINT		NULL,
	"setpoint"	DOUBLE		NULL,
	"is_active"	BOOLEAN		NULL
);

CREATE TABLE "checklist_item" (
	"item_id"	BIGINT		NOT NULL,
	"checklist_id"	BIGINT		NULL,
	"seq"	SMALLINT		NULL,
	"content"	VARCHAR(200)		NULL,
	"done_at"	DATETIME(3)		NULL,
	"result"	VARCHAR(20)		NULL,
	"memo"	VARCHAR(200)		NULL
);

CREATE TABLE "safety_grade" (
	"month"	DATE		NOT NULL,
	"factory_id"	BIGINT		NOT NULL,
	"grade"	CHAR(1)		NULL,
	"score"	DOUBLE		NULL
);

CREATE TABLE "sensor_event_sample" (
	"ts"	DATETIME(3)		NOT NULL,
	"event_id"	BIGINT		NOT NULL,
	"value"	DOUBLE		NULL
);

CREATE TABLE "sensor_threshold" (
	"threshold_id"	BIGINT		NOT NULL,
	"sensor_id"	BIGINT		NULL,
	"warn_value"	DOUBLE		NULL,
	"alarm_value"	DOUBLE		NULL,
	"low_warn"	DOUBLE		NULL,
	"low_alarm"	DOUBLE		NULL,
	"rate_per_min"	DOUBLE		NULL,
	"warn_samples"	INT		NULL,
	"alarm_samples"	INT		NULL,
	"release_samples"	INT		NULL,
	"release_margin"	DOUBLE		NULL,
	"alarm_avg_sec"	INT		NULL,
	"immediate_value"	DOUBLE		NULL,
	"basis"	VARCHAR(10)		NULL,
	"note"	VARCHAR(200)		NULL,
	"valid_from"	DATETIME(3)		NULL,
	"valid_to"	DATETIME(3)		NULL,
	"changed_by"	BIGINT		NULL,
	"season"	VARCHAR(12)		NULL
);

CREATE TABLE "alarm_action" (
	"action_id"	BIGINT		NOT NULL,
	"alarm_id"	BIGINT		NULL,
	"action"	VARCHAR(20)		NULL,
	"target"	VARCHAR(50)		NULL,
	"result"	VARCHAR(10)		NULL,
	"detail"	TEXT		NULL,
	"user_id"	BIGINT		NULL,
	"done_at"	DATETIME(3)		NULL
);

CREATE TABLE "alarm" (
	"alarm_id"	BIGINT		NOT NULL,
	"unit_id"	BIGINT		NULL,
	"hazard"	VARCHAR(4)		NULL,
	"stage"	SMALLINT		NULL,
	"thermal_file"	BIGINT		NULL,
	"status"	VARCHAR(10)		NULL,
	"raised_at"	DATETIME(3)		NULL,
	"acked_by"	BIGINT		NULL,
	"acked_at"	DATETIME(3)		NULL,
	"closed_by"	BIGINT		NULL,
	"closed_at"	DATETIME(3)		NULL,
	"close_reason"	VARCHAR(20)		NULL
);

CREATE TABLE "work_shift" (
	"shift_id"	BIGINT		NOT NULL,
	"plant_id"	BIGINT		NULL,
	"name"	VARCHAR(20)		NULL,
	"start_time"	TIME		NULL,
	"end_time"	TIME		NULL
);

CREATE TABLE "inspection_schedule" (
	"schedule_id"	BIGINT		NOT NULL,
	"equipment_id"	BIGINT		NULL,
	"assignee_id"	BIGINT		NULL,
	"planned_at"	DATE		NULL,
	"status"	VARCHAR(10)		NULL,
	"title"	VARCHAR(100)		NULL,
	"done_at"	DATETIME(3)		NULL,
	"done_by"	BIGINT		NULL
);

CREATE TABLE "control_unit" (
	"unit_id"	BIGINT		NOT NULL,
	"process_id"	BIGINT		NULL,
	"equipment_id"	BIGINT		NULL,
	"name"	VARCHAR(50)		NULL,
	"is_active"	BOOLEAN		NULL
);

CREATE TABLE "chat_read" (
	"user_id"	BIGINT		NOT NULL,
	"plant_id"	BIGINT		NOT NULL,
	"last_read_msg_id"	BIGINT		NULL,
	"updated_at"	DATETIME(3)		NULL
);

CREATE TABLE "checklist_template" (
	"template_id"	BIGINT		NOT NULL,
	"equipment_type"	VARCHAR(30)		NULL,
	"sensor_type"	VARCHAR(2)		NULL,
	"stage"	SMALLINT		NULL,
	"cause"	VARCHAR(100)		NULL,
	"items"	JSON		NULL,
	"is_active"	BOOLEAN		NULL
);

CREATE TABLE "file_asset" (
	"file_id"	BIGINT		NOT NULL,
	"kind"	VARCHAR(12)		NULL,
	"path"	VARCHAR(300)		NULL,
	"mime"	VARCHAR(50)		NULL,
	"size_bytes"	BIGINT		NULL,
	"sensor_id"	BIGINT		NULL,
	"captured_at"	DATETIME(3)		NULL,
	"meta"	JSON		NULL,
	"created_at"	DATETIME(3)		NULL
);

CREATE TABLE "alarm_sensor_sample" (
	"ts"	DATETIME(3)		NOT NULL,
	"alarm_id"	BIGINT		NOT NULL,
	"sensor_id"	BIGINT		NOT NULL,
	"value"	DOUBLE		NULL
);

CREATE TABLE "activity_log" (
	"log_id"	BIGINT		NOT NULL,
	"user_id"	BIGINT		NULL,
	"plant_id"	BIGINT		NULL,
	"process_id"	BIGINT		NULL,
	"type"	VARCHAR(20)		NULL,
	"target_table"	VARCHAR(40)		NULL,
	"target_id"	BIGINT		NULL,
	"summary"	VARCHAR(200)		NULL,
	"before"	JSON		NULL,
	"after"	JSON		NULL,
	"ip_addr"	VARCHAR(45)		NULL,
	"created_at"	DATETIME(3)		NULL
);

CREATE TABLE "login_history" (
	"login_id_seq"	BIGINT		NOT NULL,
	"user_id"	BIGINT		NULL,
	"logged_at"	DATETIME(3)		NULL,
	"ip_addr"	VARCHAR(45)		NULL,
	"success"	BOOLEAN		NULL
);

CREATE TABLE "factory" (
	"factory_id"	BIGINT		NOT NULL,
	"plant_id"	BIGINT		NULL,
	"code"	VARCHAR(10)		NULL,
	"name"	VARCHAR(50)		NULL,
	"map_shape"	JSON		NULL,
	"sort_order"	SMALLINT		NULL
);

CREATE TABLE "ocr_result" (
	"ocr_id"	BIGINT		NOT NULL,
	"schedule_id"	BIGINT		NULL,
	"file_id"	BIGINT		NULL,
	"form_type"	VARCHAR(4)		NULL,
	"fields"	JSON		NULL,
	"confidence"	DOUBLE		NULL,
	"status"	VARCHAR(12)		NULL,
	"reviewed_by"	BIGINT		NULL,
	"reviewed_at"	DATETIME(3)		NULL,
	"uploaded_by"	BIGINT		NULL,
	"process_id"	BIGINT		NULL
);

CREATE TABLE "sensor_daily" (
	"day"	DATE		NOT NULL,
	"sensor_id"	BIGINT		NOT NULL,
	"avg_v"	DOUBLE		NULL,
	"min_v"	DOUBLE		NULL,
	"max_v"	DOUBLE		NULL,
	"n"	INT		NULL,
	"lost_n"	INT		NULL
);

CREATE TABLE "user_assignment" (
	"assignment_id"	BIGINT		NOT NULL,
	"user_id"	BIGINT		NULL,
	"plant_id"	BIGINT		NULL,
	"factory_id"	BIGINT		NULL,
	"process_id"	BIGINT		NULL,
	"created_at"	DATETIME(3)		NULL
);

CREATE TABLE "plant" (
	"plant_id"	BIGINT		NOT NULL,
	"name"	VARCHAR(50)		NULL,
	"code"	VARCHAR(10)		NULL,
	"address"	VARCHAR(200)		NULL,
	"lat"	DOUBLE		NULL,
	"lng"	DOUBLE		NULL,
	"map_file_id"	BIGINT		NULL
);

CREATE TABLE "equipment" (
	"equipment_id"	BIGINT		NOT NULL,
	"process_id"	BIGINT		NULL,
	"code"	VARCHAR(20)		NULL,
	"name"	VARCHAR(50)		NULL,
	"equipment_type"	VARCHAR(30)		NULL,
	"shape"	VARCHAR(20)		NULL,
	"pos_x"	DOUBLE		NULL,
	"pos_y"	DOUBLE		NULL,
	"pos_z"	DOUBLE		NULL,
	"size_w"	DOUBLE		NULL,
	"size_d"	DOUBLE		NULL,
	"size_h"	DOUBLE		NULL,
	"is_active"	BOOLEAN		NULL,
	"run_state"	VARCHAR(10)		NULL,
	"fan_rpm"	INT		NULL,
	"fan_auto"	TINYINT(1)		NULL
);

CREATE TABLE "process" (
	"process_id"	BIGINT		NOT NULL,
	"factory_id"	BIGINT		NULL,
	"code"	VARCHAR(10)		NULL,
	"name"	VARCHAR(50)		NULL,
	"tag_prefix"	VARCHAR(5)		NULL,
	"floorplan_file_id"	BIGINT		NULL
);

CREATE TABLE "role" (
	"role_id"	BIGINT		NOT NULL,
	"code"	VARCHAR(12)		NULL,
	"name"	VARCHAR(30)		NULL
);

CREATE TABLE "checklist" (
	"checklist_id"	BIGINT		NOT NULL,
	"alarm_id"	BIGINT		NULL,
	"template_id"	BIGINT		NULL,
	"assignee_id"	BIGINT		NULL,
	"status"	VARCHAR(12)		NULL,
	"sent_by"	BIGINT		NULL,
	"sent_at"	DATETIME(3)		NULL,
	"remind_count"	SMALLINT		NULL,
	"last_remind_at"	DATETIME(3)		NULL,
	"reported_at"	DATETIME(3)		NULL,
	"confirmed_by"	BIGINT		NULL,
	"confirmed_at"	DATETIME(3)		NULL
);

CREATE TABLE "sensor_trend" (
	"ts"	DATETIME(3)		NOT NULL,
	"sensor_id"	BIGINT		NOT NULL,
	"avg_v"	DOUBLE		NULL,
	"min_v"	DOUBLE		NULL,
	"max_v"	DOUBLE		NULL,
	"n"	SMALLINT		NULL,
	"lost_n"	SMALLINT		NULL
);

CREATE TABLE "equipment_manager" (
	"equipment_id"	BIGINT		NOT NULL,
	"user_id"	BIGINT		NOT NULL,
	"is_primary"	BOOLEAN		NULL
);

ALTER TABLE "alarm_event" ADD CONSTRAINT "PK_ALARM_EVENT" PRIMARY KEY (
	"alarm_id",
	"event_id"
);

ALTER TABLE "control_unit_sensor" ADD CONSTRAINT "PK_CONTROL_UNIT_SENSOR" PRIMARY KEY (
	"hazard",
	"unit_id",
	"sensor_id"
);

ALTER TABLE "app_user" ADD CONSTRAINT "PK_APP_USER" PRIMARY KEY (
	"user_id"
);

ALTER TABLE "fire_incident" ADD CONSTRAINT "PK_FIRE_INCIDENT" PRIMARY KEY (
	"fire_id"
);

ALTER TABLE "sensor_event" ADD CONSTRAINT "PK_SENSOR_EVENT" PRIMARY KEY (
	"event_id"
);

ALTER TABLE "doc_form" ADD CONSTRAINT "PK_DOC_FORM" PRIMARY KEY (
	"form_type"
);

ALTER TABLE "equipment_command" ADD CONSTRAINT "PK_EQUIPMENT_COMMAND" PRIMARY KEY (
	"command_id"
);

ALTER TABLE "chat_message" ADD CONSTRAINT "PK_CHAT_MESSAGE" PRIMARY KEY (
	"msg_id"
);

ALTER TABLE "sensor" ADD CONSTRAINT "PK_SENSOR" PRIMARY KEY (
	"sensor_id"
);

ALTER TABLE "checklist_item" ADD CONSTRAINT "PK_CHECKLIST_ITEM" PRIMARY KEY (
	"item_id"
);

ALTER TABLE "safety_grade" ADD CONSTRAINT "PK_SAFETY_GRADE" PRIMARY KEY (
	"month",
	"factory_id"
);

ALTER TABLE "sensor_event_sample" ADD CONSTRAINT "PK_SENSOR_EVENT_SAMPLE" PRIMARY KEY (
	"ts",
	"event_id"
);

ALTER TABLE "sensor_threshold" ADD CONSTRAINT "PK_SENSOR_THRESHOLD" PRIMARY KEY (
	"threshold_id"
);

ALTER TABLE "alarm_action" ADD CONSTRAINT "PK_ALARM_ACTION" PRIMARY KEY (
	"action_id"
);

ALTER TABLE "alarm" ADD CONSTRAINT "PK_ALARM" PRIMARY KEY (
	"alarm_id"
);

ALTER TABLE "work_shift" ADD CONSTRAINT "PK_WORK_SHIFT" PRIMARY KEY (
	"shift_id"
);

ALTER TABLE "inspection_schedule" ADD CONSTRAINT "PK_INSPECTION_SCHEDULE" PRIMARY KEY (
	"schedule_id"
);

ALTER TABLE "control_unit" ADD CONSTRAINT "PK_CONTROL_UNIT" PRIMARY KEY (
	"unit_id"
);

ALTER TABLE "chat_read" ADD CONSTRAINT "PK_CHAT_READ" PRIMARY KEY (
	"user_id",
	"plant_id"
);

ALTER TABLE "checklist_template" ADD CONSTRAINT "PK_CHECKLIST_TEMPLATE" PRIMARY KEY (
	"template_id"
);

ALTER TABLE "file_asset" ADD CONSTRAINT "PK_FILE_ASSET" PRIMARY KEY (
	"file_id"
);

ALTER TABLE "alarm_sensor_sample" ADD CONSTRAINT "PK_ALARM_SENSOR_SAMPLE" PRIMARY KEY (
	"ts",
	"alarm_id",
	"sensor_id"
);

ALTER TABLE "activity_log" ADD CONSTRAINT "PK_ACTIVITY_LOG" PRIMARY KEY (
	"log_id"
);

ALTER TABLE "login_history" ADD CONSTRAINT "PK_LOGIN_HISTORY" PRIMARY KEY (
	"login_id_seq"
);

ALTER TABLE "factory" ADD CONSTRAINT "PK_FACTORY" PRIMARY KEY (
	"factory_id"
);

ALTER TABLE "ocr_result" ADD CONSTRAINT "PK_OCR_RESULT" PRIMARY KEY (
	"ocr_id"
);

ALTER TABLE "sensor_daily" ADD CONSTRAINT "PK_SENSOR_DAILY" PRIMARY KEY (
	"day",
	"sensor_id"
);

ALTER TABLE "user_assignment" ADD CONSTRAINT "PK_USER_ASSIGNMENT" PRIMARY KEY (
	"assignment_id"
);

ALTER TABLE "plant" ADD CONSTRAINT "PK_PLANT" PRIMARY KEY (
	"plant_id"
);

ALTER TABLE "equipment" ADD CONSTRAINT "PK_EQUIPMENT" PRIMARY KEY (
	"equipment_id"
);

ALTER TABLE "process" ADD CONSTRAINT "PK_PROCESS" PRIMARY KEY (
	"process_id"
);

ALTER TABLE "role" ADD CONSTRAINT "PK_ROLE" PRIMARY KEY (
	"role_id"
);

ALTER TABLE "checklist" ADD CONSTRAINT "PK_CHECKLIST" PRIMARY KEY (
	"checklist_id"
);

ALTER TABLE "sensor_trend" ADD CONSTRAINT "PK_SENSOR_TREND" PRIMARY KEY (
	"ts",
	"sensor_id"
);

ALTER TABLE "equipment_manager" ADD CONSTRAINT "PK_EQUIPMENT_MANAGER" PRIMARY KEY (
	"equipment_id",
	"user_id"
);

ALTER TABLE "alarm_event" ADD CONSTRAINT "FK_alarm_TO_alarm_event_1" FOREIGN KEY (
	"alarm_id"
)
REFERENCES "alarm" (
	"alarm_id"
);

ALTER TABLE "alarm_event" ADD CONSTRAINT "FK_sensor_event_TO_alarm_event_1" FOREIGN KEY (
	"event_id"
)
REFERENCES "sensor_event" (
	"event_id"
);

ALTER TABLE "control_unit_sensor" ADD CONSTRAINT "FK_control_unit_TO_control_unit_sensor_1" FOREIGN KEY (
	"unit_id"
)
REFERENCES "control_unit" (
	"unit_id"
);

ALTER TABLE "control_unit_sensor" ADD CONSTRAINT "FK_sensor_TO_control_unit_sensor_1" FOREIGN KEY (
	"sensor_id"
)
REFERENCES "sensor" (
	"sensor_id"
);

ALTER TABLE "safety_grade" ADD CONSTRAINT "FK_factory_TO_safety_grade_1" FOREIGN KEY (
	"factory_id"
)
REFERENCES "factory" (
	"factory_id"
);

ALTER TABLE "sensor_event_sample" ADD CONSTRAINT "FK_sensor_event_TO_sensor_event_sample_1" FOREIGN KEY (
	"event_id"
)
REFERENCES "sensor_event" (
	"event_id"
);

ALTER TABLE "chat_read" ADD CONSTRAINT "FK_app_user_TO_chat_read_1" FOREIGN KEY (
	"user_id"
)
REFERENCES "app_user" (
	"user_id"
);

ALTER TABLE "chat_read" ADD CONSTRAINT "FK_plant_TO_chat_read_1" FOREIGN KEY (
	"plant_id"
)
REFERENCES "plant" (
	"plant_id"
);

ALTER TABLE "alarm_sensor_sample" ADD CONSTRAINT "FK_alarm_TO_alarm_sensor_sample_1" FOREIGN KEY (
	"alarm_id"
)
REFERENCES "alarm" (
	"alarm_id"
);

ALTER TABLE "alarm_sensor_sample" ADD CONSTRAINT "FK_sensor_TO_alarm_sensor_sample_1" FOREIGN KEY (
	"sensor_id"
)
REFERENCES "sensor" (
	"sensor_id"
);

ALTER TABLE "sensor_daily" ADD CONSTRAINT "FK_sensor_TO_sensor_daily_1" FOREIGN KEY (
	"sensor_id"
)
REFERENCES "sensor" (
	"sensor_id"
);

ALTER TABLE "sensor_trend" ADD CONSTRAINT "FK_sensor_TO_sensor_trend_1" FOREIGN KEY (
	"sensor_id"
)
REFERENCES "sensor" (
	"sensor_id"
);

ALTER TABLE "equipment_manager" ADD CONSTRAINT "FK_equipment_TO_equipment_manager_1" FOREIGN KEY (
	"equipment_id"
)
REFERENCES "equipment" (
	"equipment_id"
);

ALTER TABLE "equipment_manager" ADD CONSTRAINT "FK_app_user_TO_equipment_manager_1" FOREIGN KEY (
	"user_id"
)
REFERENCES "app_user" (
	"user_id"
);

