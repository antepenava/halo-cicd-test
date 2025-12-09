-- liquibase formatted sql
-- changeset HALODB:1764329822468 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_user_entities_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_user_entities_audit.sql:null:ada01eb467fd5ac9152a35f88142873aabcf4668:create

create or replace editionable trigger halodb.trg_gom_user_entities_audit after
    insert or update on halodb.gom_user_entities
    for each row
declare
    record_version    number;
    decode_value      varchar2(4000 char);
    decode_value_old  varchar2(4000 char);
    decode_label      apex_application_page_items.label%type;
    userorgentity     gom_process_master.master_title%type;
    userorgentity_old gom_process_master.master_title%type;
    username          gom_users.user_login_id%type;
    username_old      gom_users.user_login_id%type;
    entity            gom_halo_entities.entity_name%type;
    entity_old        gom_halo_entities.entity_name%type;
begin
    record_version := halo.gom_current_record_version(-1) + 1;
    begin
        select
            user_login_id
        into username
        from
            gom_users
        where
            user_id = :new.user_id;

    exception
        when others then
            username := null;
    end;

    begin
        select
            user_login_id
        into username_old
        from
            gom_users
        where
            user_id = :old.user_id;

    exception
        when others then
            username_old := null;
    end;

    begin
        select
            master_title
        into userorgentity
        from
            gom_process_master
        where
                master_id = :new.user_orgentity_id
            and current_revision = 1
            and nvl(master_deactivated, 0) = 0;

    exception
        when others then
            userorgentity := null;
    end;

    begin
        select
            master_title
        into userorgentity_old
        from
            gom_process_master
        where
                master_id = :old.user_orgentity_id
            and current_revision = 1
            and nvl(master_deactivated, 0) = 0;

    exception
        when others then
            userorgentity_old := null;
    end;

    begin
        select
            entity_name
        into entity
        from
            gom_halo_entities
        where
            entity_id = :new.entity_id;

    exception
        when others then
            entity := null;
    end;

    begin
        select
            entity_name
        into entity_old
        from
            gom_halo_entities
        where
            entity_id = :old.entity_id;

    exception
        when others then
            entity_old := null;
    end;

    if inserting then
        if :new.nullified_date is null then
        --nvl(:old.ENTITY_ID, '-1') <> nvl(:new.ENTITY_ID, '-1') and 
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'Entity Subscription > ' || username,
                entity || ' [Access granted]',
                -1,
                record_version,
                ''
            );
        end if;

        if :new.nullified_date is null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'Entity Subscription > '
                || username
                || ' > '
                || entity
                || ' [User Organization]',
                userorgentity,
                -1,
                record_version,
                userorgentity_old
            );

        end if;

    elsif updating then
        if :old.entity_id <> :new.entity_id then -- not possible via front-end
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'Entity Subscription > ' || username,
                entity_old || ' [Access revoked]',
                -1,
                record_version,
                ''
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'Entity Subscription > ' || username,
                entity || ' [Access granted]',
                -1,
                record_version,
                ''
            );

        end if;

        if
            :old.entity_id = :new.entity_id
            and :old.nullified_date is null
            and :new.nullified_date is not null
        then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'Entity Subscription > ' || username,
                entity || ' [Access revoked]',
                -1,
                record_version,
                ''
            );

        end if;

        if
            :old.entity_id = :new.entity_id
            and :old.nullified_date is not null
            and :new.nullified_date is null
        then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'Entity Subscription > ' || username,
                entity || ' [Access granted]',
                -1,
                record_version,
                ''
            );
        end if;

        if nvl(:old.user_orgentity_id,
               '-1') <> nvl(:new.user_orgentity_id,
                            '-1') then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'Entity Subscription > '
                || username
                || ' > '
                || entity
                || ' [User Organization]',
                userorgentity,
                -1,
                record_version,
                userorgentity_old
            );
        end if;

    end if;

end;
/

alter trigger halodb.trg_gom_user_entities_audit enable;

