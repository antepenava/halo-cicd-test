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


-- sqlcl_snapshot {"hash":"cac2d347d03622485232266a43839e486bf9799b","type":"TRIGGER","name":"TRG_GOM_USER_INSERT_SPECIAL","schemaName":"HALODB","sxml":""}