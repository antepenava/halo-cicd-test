create or replace editionable trigger halodb.trg_gom_user_other_organizations_audit after
    insert or update or delete on halodb.gom_user_other_organizations
    for each row
declare
    record_version     number;
    user_login_id      gom_users.user_login_id%type;
    orgentity_name     gom_process_master.master_title%type;
    orgentity_name_old gom_process_master.master_title%type;
begin
    begin
        select
            user_login_id
        into user_login_id
        from
            gom_users
        where
            nvl(:old.user_id,
                :new.user_id) = user_id;

    exception
        when others then
            null;
    end;

    if inserting
    or updating then  
        -- OBS: User audit logs are marked with process record ID -1!  
        record_version := halo.gom_current_record_version(-1) + 1;
        begin
            select
                master_title
            into orgentity_name
            from
                gom_process_master
            where
                    master_id = :new.orgentity_id
                and current_revision = 1;

        exception
            when others then
                null;
        end;

        begin
            select
                master_title
            into orgentity_name_old
            from
                gom_process_master
            where
                    master_id = :old.orgentity_id
                and current_revision = 1;

        exception
            when others then
                null;
        end;

        if nvl(:old.orgentity_id,
               '-1') <> nvl(:new.orgentity_id,
                            '-1') then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                user_login_id || ' [Additional organization]',
                orgentity_name,
                -1,
                record_version,
                orgentity_name_old
            );
        end if;

    elsif deleting then
        record_version := halo.gom_current_record_version(-1) + 1;
        begin
            select
                master_title
            into orgentity_name_old
            from
                gom_process_master
            where
                    master_id = :old.orgentity_id
                and current_revision = 1;

        exception
            when others then
                null;
        end;

        if :old.orgentity_id is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                user_login_id || ' [Additional organization]',
                '[Deleted]',
                -1,
                record_version,
                orgentity_name_old
            );
        end if;

    end if;

end;
/

alter trigger halodb.trg_gom_user_other_organizations_audit enable;


-- sqlcl_snapshot {"hash":"b1a9b67dae5aed09e44ce3e3176f427aed56ac81","type":"TRIGGER","name":"TRG_GOM_USER_OTHER_ORGANIZATIONS_AUDIT","schemaName":"HALODB","sxml":""}