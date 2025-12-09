-- liquibase formatted sql
-- changeset HALODB:1764329825563 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_users_in_groups_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_users_in_groups_audit.sql:null:b5a02cd6672e11a7e89fabb324201b513fffa351:create

create or replace editionable trigger halodb.trg_gom_users_in_groups_audit after
    insert or update or delete on halodb.gom_users_in_groups
    for each row
declare
    record_version     number;
    decode_value       varchar2(4000 char);
    decode_value_old   varchar2(4000 char);
    decode_label       apex_application_page_items.label%type;
    usergroup_name     gom_usergroups.usergroup_name%type;
    usergroup_name_old gom_usergroups.usergroup_name%type;
begin
    if v('APP_USER') is not null then -- For ICSR, bypass audit if the update is not made by an end user (i.e. updated via interface)
        if inserting
        or updating then
            record_version := halo.gom_current_record_version(-99999) + 1;
            begin
                select
                    usergroup_name
                into usergroup_name
                from
                    gom_usergroups
                where
                    usergroup_id = :new.users_in_groups_usergroup_id;

            exception
                when others then
                    null;
            end;

            begin
                select
                    usergroup_name
                into usergroup_name_old
                from
                    gom_usergroups
                where
                    usergroup_id = :old.users_in_groups_usergroup_id;

            exception
                when others then
                    null;
            end;

            if nvl(:old.users_in_groups_usergroup_id,
                   '-1') <> nvl(:new.users_in_groups_usergroup_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'USERS_IN_GROUPS_USERGROUP_ID',
                    p_page_id          => 21,
                    p_value            => :new.users_in_groups_usergroup_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.users_in_groups_usergroup_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label
                    || ' '
                    || :new.users_in_groups_user_id,
                    usergroup_name,
                    -99999,
                    record_version,
                    usergroup_name_old
                );

            end if;

            if nvl(:old.users_in_groups_territory,
                   '-1') <> nvl(:new.users_in_groups_territory,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'USERS_IN_GROUPS_TERRITORY',
                    p_page_id          => 21,
                    p_value            => :new.users_in_groups_territory,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.users_in_groups_territory,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label
                    || ' '
                    || :new.users_in_groups_user_id
                    || ' ['
                    || usergroup_name
                    || ']',
                    decode_value,
                    -99999,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.users_in_groups_readonly,
                   '-1') <> nvl(:new.users_in_groups_readonly,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'USERS_IN_GROUPS_READONLY',
                    p_page_id          => 21,
                    p_value            =>
                             case :new.users_in_groups_readonly
                                 when '0' then
                                     'Full access'
                                 when '1' then
                                     'Read only'
                                 else
                                     to_char(:new.users_in_groups_readonly)
                             end,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        =>
                                 case :old.users_in_groups_readonly
                                     when '0' then
                                         'Full access'
                                     when '1' then
                                         'Read only'
                                     else
                                         to_char(:old.users_in_groups_readonly)
                                 end,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label
                    || ' '
                    || :new.users_in_groups_user_id
                    || ' ['
                    || usergroup_name
                    || ']',
                    decode_value,
                    -99999,
                    record_version,
                    decode_value_old
                );

            end if;

        elsif deleting then
            record_version := halo.gom_current_record_version(-99999) + 1;
            begin
                select
                    usergroup_name
                into usergroup_name_old
                from
                    gom_usergroups
                where
                    usergroup_id = :old.users_in_groups_usergroup_id;

            exception
                when others then
                    null;
            end;

            if :old.users_in_groups_user_id is not null then
                halo.get_audit_label(
                    p_source_name => 'USERS_IN_GROUPS_USER_ID',
                    p_page_id     => 21,
                    p_label       => decode_label
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label
                    || ' '
                    || :old.users_in_groups_user_id
                    || ' ['
                    || usergroup_name_old
                    || ']',
                    '[Deleted]',
                    -99999,
                    record_version
                );

            end if;

            if :old.users_in_groups_territory is not null then
                halo.get_audit_label(
                    p_source_name => 'USERS_IN_GROUPS_TERRITORY',
                    p_page_id     => 21,
                    p_label       => decode_label
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label
                    || ' '
                    || :old.users_in_groups_user_id
                    || ' ['
                    || usergroup_name_old
                    || ']',
                    '[Deleted]',
                    -99999,
                    record_version
                );

            end if;

            if :old.users_in_groups_readonly is not null then
                halo.get_audit_label(
                    p_source_name => 'USERS_IN_GROUPS_READONLY',
                    p_page_id     => 21,
                    p_label       => decode_label
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label
                    || ' '
                    || :old.users_in_groups_user_id
                    || ' ['
                    || usergroup_name_old
                    || ']',
                    '[Deleted]',
                    -99999,
                    record_version
                );

            end if;

        end if;

    end if;
end;
/

alter trigger halodb.trg_gom_users_in_groups_audit enable;

