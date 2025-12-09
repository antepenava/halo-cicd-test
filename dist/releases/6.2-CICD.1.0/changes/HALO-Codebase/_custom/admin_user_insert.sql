-- liquibase formatted sql
-- changeset  SqlCl:1764172800672 stripComments:false logicalFilePath:HALO-Codebase\_custom\admin_user_and_users_in_groups_manual_insert.sql
-- sqlcl_snapshot dist\releases\next\changes\HALO-Codebase\_custom\admin_user_and_users_in_groups_manual_insert.sql:null:null:custom

alter session set current_schema = halodb;

REM INSERTING into GOM_USERS
SET DEFINE OFF;
Insert into GOM_USERS (USER_ID,USER_LOGIN_ID,USER_FULLNAME,USER_REGION_ID,USER_TERRITORY_ID,USER_CREATETIME,USER_LASTCHANGED,USER_LASTLOGGEDIN,EMAIL_NOTIFICATION,USER_S3_ID,USER_S3_KEY,USER_S3_USERNAME,USER_ORGENTITY,USER_EMAIL,USER_PHONE,USER_FAX,USER_MOBILE,USER_COMMENT,USER_LOCKED,USER_TYPE,WORKFLOW_NOTES,DELETED,ENFORCE_TLS,USER_ALLOWASSIGN,USER_LEVEL,USER_MAX_ASSIGN,LAST_MODIFIED_DATE,ENTITY_ID,DEFAULT_LANG,DEFAULT_COUNTRY,USER_MANAGER_ID) values (5183,'ADMIN','Builtin admin',null,null,to_timestamp('16-MAY-22 12.00.00.000000000 AM','DD-MON-RR HH.MI.SSXFF AM'),to_timestamp('16-JUL-25 08.51.06.000000000 PM','DD-MON-RR HH.MI.SSXFF AM'),null,1,null,null,null,23295154,null,null,null,null,null,0,1,0,0,1,1,1,null,to_timestamp('16-JUL-25 08.51.06.931486000 PM','DD-MON-RR HH.MI.SSXFF AM'),1,null,null,null);

