-- liquibase formatted sql
-- changeset HALODB:1764329822784 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_user_insert_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_user_insert_special.sql:null:c010dd596615e2c2624879a51ee57fbfcf4a9ace:create

create or replace editionable trigger halodb.trg_gom_user_insert_special before
    insert on halodb.gom_users
    for each row
begin
    :new.user_createtime := current_date;
    :new.user_lastchanged := current_date;
    :new.user_login_id := upper(:new.user_login_id);
    if :new.user_s3_id is null then
        :new.user_s3_id := halo.gom_get_common_profile_value('S3 Integration', 'S3_INTEGRATION_ACCOUNT'); 
		--:new.user_s3_key := HALO.GOM_GET_COMMON_PROFILE_VALUE('S3 Integration','S3_INTEGRATION_PW'); 
        :new.user_s3_username := halo.gom_get_common_profile_value('S3 Integration', 'S3_INTEGRATION_USER');
    end if;

end;
/

alter trigger halodb.trg_gom_user_insert_special enable;

