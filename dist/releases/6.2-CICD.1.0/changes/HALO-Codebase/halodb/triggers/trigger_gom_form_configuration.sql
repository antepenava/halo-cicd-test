-- liquibase formatted sql
-- changeset HALODB:1764329883471 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trigger_gom_form_configuration.sql
-- sqlcl_snapshot src/database/halodb/triggers/trigger_gom_form_configuration.sql:null:6a0f8aba71f90b74bd7fac5bb36460b4108060ad:create

create or replace editionable trigger halodb.trigger_gom_form_configuration before
    insert or update or delete on halodb.gom_form_configuration
    referencing
            new as new
            old as old
    for each row
declare
    v_name varchar2(2000);
    v_id   number;
begin
    if inserting then
        v_id := :new.id;
        v_name := 'CONFIG_FORM - ADD - ' || to_char(v_id);
        insert into gom_audit_chars (
            gom_audit_chars_id,
            field_label,
            field_value,
            audit_value_old,
            update_user,
            process_record_id,
            update_time
        ) values ( halo.seq_gom_audit_chars_pk.nextval,
                   v_name,
                   :new.label,
                   null,
                   v('APP_USER'),
                   '-1011113',
                   to_char(sysdate, 'DD-MON-YYYY') );

    elsif updating then
        v_id := :new.id;
        if nvl(:old.label,
               '0') != nvl(:new.label,
                           '0') then
            v_name := 'CONFIG_FORM - LABEL - ' || to_char(v_id);
            insert into gom_audit_chars (
                gom_audit_chars_id,
                field_label,
                field_value,
                audit_value_old,
                update_user,
                process_record_id,
                update_time
            ) values ( halo.seq_gom_audit_chars_pk.nextval,
                       v_name,
                       :new.label,
                       :old.label,
                       v('APP_USER'),
                       '-1011113',
                       to_char(sysdate, 'DD-MON-YYYY') );

        end if;

        if nvl(:old.ich_field,
               '0') != nvl(:new.ich_field,
                           '0') then
            v_name := 'CONFIG_FORM - ICH_FIELD - ' || to_char(v_id);
            insert into gom_audit_chars (
                gom_audit_chars_id,
                field_label,
                field_value,
                audit_value_old,
                update_user,
                process_record_id,
                update_time
            ) values ( halo.seq_gom_audit_chars_pk.nextval,
                       v_name,
                       :new.ich_field,
                       :old.ich_field,
                       v('APP_USER'),
                       '-1011113',
                       to_char(sysdate, 'DD-MON-YYYY') );

        end if;

        if nvl(:old.parent_ich_field,
               '0') != nvl(:new.parent_ich_field,
                           '0') then
            v_name := 'CONFIG_FORM - PARENT_ICH_FIELD - ' || to_char(v_id);
            insert into gom_audit_chars (
                gom_audit_chars_id,
                field_label,
                field_value,
                audit_value_old,
                update_user,
                process_record_id,
                update_time
            ) values ( halo.seq_gom_audit_chars_pk.nextval,
                       v_name,
                       :new.parent_ich_field,
                       :old.parent_ich_field,
                       v('APP_USER'),
                       '-1011113',
                       to_char(sysdate, 'DD-MON-YYYY') );

        end if;

        if nvl(:old.dataelement,
               '0') != nvl(:new.dataelement,
                           '0') then
            v_name := 'CONFIG_FORM - DATAELEMENT - ' || to_char(v_id);
            insert into gom_audit_chars (
                gom_audit_chars_id,
                field_label,
                field_value,
                audit_value_old,
                update_user,
                process_record_id,
                update_time
            ) values ( halo.seq_gom_audit_chars_pk.nextval,
                       v_name,
                       :new.dataelement,
                       :old.dataelement,
                       v('APP_USER'),
                       '-1011113',
                       to_char(sysdate, 'DD-MON-YYYY') );

        end if;

        if nvl(:old.transformation,
               '0') != nvl(:new.transformation,
                           '0') then
            v_name := 'CONFIG_FORM - TRANSFORMATION - ' || to_char(v_id);
            insert into gom_audit_chars (
                gom_audit_chars_id,
                field_label,
                field_value,
                audit_value_old,
                update_user,
                process_record_id,
                update_time
            ) values ( halo.seq_gom_audit_chars_pk.nextval,
                       v_name,
                       :new.transformation,
                       :old.transformation,
                       v('APP_USER'),
                       '-1011113',
                       to_char(sysdate, 'DD-MON-YYYY') );

        end if;

        if nvl(:old.coordinates,
               '0') != nvl(:new.coordinates,
                           '0') then
            v_name := 'CONFIG_FORM - COORDINATES - ' || to_char(v_id);
            insert into gom_audit_chars (
                gom_audit_chars_id,
                field_label,
                field_value,
                audit_value_old,
                update_user,
                process_record_id,
                update_time
            ) values ( halo.seq_gom_audit_chars_pk.nextval,
                       v_name,
                       :new.coordinates,
                       :old.coordinates,
                       v('APP_USER'),
                       '-1011113',
                       to_char(sysdate, 'DD-MON-YYYY') );

        end if;

        if nvl(:old.height,
               '0') != nvl(:new.height,
                           '0') then
            v_name := 'CONFIG_FORM - HEIGHT - ' || to_char(v_id);
            insert into gom_audit_chars (
                gom_audit_chars_id,
                field_label,
                field_value,
                audit_value_old,
                update_user,
                process_record_id,
                update_time
            ) values ( halo.seq_gom_audit_chars_pk.nextval,
                       v_name,
                       :new.height,
                       :old.height,
                       v('APP_USER'),
                       '-1011113',
                       to_char(sysdate, 'DD-MON-YYYY') );

        end if;

        if nvl(:old.width,
               '0') != nvl(:new.width,
                           '0') then
            v_name := 'CONFIG_FORM - WIDTH - ' || to_char(v_id);
            insert into gom_audit_chars (
                gom_audit_chars_id,
                field_label,
                field_value,
                audit_value_old,
                update_user,
                process_record_id,
                update_time
            ) values ( halo.seq_gom_audit_chars_pk.nextval,
                       v_name,
                       :new.width,
                       :old.width,
                       v('APP_USER'),
                       '-1011113',
                       to_char(sysdate, 'DD-MON-YYYY') );

        end if;

        if nvl(:old.start_with,
               '0') != nvl(:new.start_with,
                           '0') then
            v_name := 'CONFIG_FORM - START_WITH - ' || to_char(v_id);
            insert into gom_audit_chars (
                gom_audit_chars_id,
                field_label,
                field_value,
                audit_value_old,
                update_user,
                process_record_id,
                update_time
            ) values ( halo.seq_gom_audit_chars_pk.nextval,
                       v_name,
                       :new.start_with,
                       :old.start_with,
                       v('APP_USER'),
                       '-1011113',
                       to_char(sysdate, 'DD-MON-YYYY') );

        end if;

        if nvl(:old.end_with,
               '0') != nvl(:new.end_with,
                           '0') then
            v_name := 'CONFIG_FORM - END_WITH - ' || to_char(v_id);
            insert into gom_audit_chars (
                gom_audit_chars_id,
                field_label,
                field_value,
                audit_value_old,
                update_user,
                process_record_id,
                update_time
            ) values ( halo.seq_gom_audit_chars_pk.nextval,
                       v_name,
                       :new.end_with,
                       :old.end_with,
                       v('APP_USER'),
                       '-1011113',
                       to_char(sysdate, 'DD-MON-YYYY') );

        end if;

        if nvl(:old.logic,
               '0') != nvl(:new.logic,
                           '0') then
            v_name := 'CONFIG_FORM - LOGIC - ' || to_char(v_id);
            insert into gom_audit_chars (
                gom_audit_chars_id,
                field_label,
                field_value,
                audit_value_old,
                update_user,
                process_record_id,
                update_time
            ) values ( halo.seq_gom_audit_chars_pk.nextval,
                       v_name,
                       :new.logic,
                       :old.logic,
                       v('APP_USER'),
                       '-1011113',
                       to_char(sysdate, 'DD-MON-YYYY') );

        end if;

    end if;
end;
/

alter trigger halodb.trigger_gom_form_configuration enable;

