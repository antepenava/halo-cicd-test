-- liquibase formatted sql
-- changeset HALODB:1764329823983 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_usergroups_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_usergroups_audit.sql:null:842270f0f191b8597e6a076b6771671ef112042a:create

create or replace editionable trigger halodb.trg_gom_usergroups_audit after
    insert or update or delete on halodb.gom_usergroups
    for each row
declare
    record_version   number;
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
begin
    if v('APP_USER') is not null then
        if inserting
        or updating then
            record_version := halo.gom_current_record_version(-66666) + 1;
            if nvl(:old.sync_with_sso,
                   '-1') <> nvl(:new.sync_with_sso,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SYNC_WITH_SSO',
                    p_page_id          => 4,
                    p_value            => :new.sync_with_sso,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => - 66666,
                    p_value_old        => :old.sync_with_sso,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    -66666,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.sync_with_sso_group_name,
                   '-1') <> nvl(:new.sync_with_sso_group_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SYNC_WITH_SSO_GROUP_NAME',
                    p_page_id          => 4,
                    p_value            => :new.sync_with_sso_group_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => - 66666,
                    p_value_old        => :old.sync_with_sso_group_name,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    -66666,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.usergroup_name,
                   '-1') <> nvl(:new.usergroup_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'USERGROUP_NAME',
                    p_page_id          => 4,
                    p_value            => :new.usergroup_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => - 66666,
                    p_value_old        => :old.usergroup_name,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    -66666,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.usergroup_description,
                   '-1') <> nvl(:new.usergroup_description,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'USERGROUP_DESCRIPTION',
                    p_page_id          => 4,
                    p_value            => :new.usergroup_description,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => - 66666,
                    p_value_old        => :old.usergroup_description,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    -66666,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.usergroup_processid,
                   '-1') <> nvl(:new.usergroup_processid,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'USERGROUP_PROCESSID',
                    p_page_id          => 4,
                    p_value            => :new.usergroup_processid,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => - 66666,
                    p_value_old        => :old.usergroup_processid,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    -66666,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.usergroup_limit_to_group,
                   '-1') <> nvl(:new.usergroup_limit_to_group,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'USERGROUP_LIMIT_TO_GROUP',
                    p_page_id          => 4,
                    p_value            => :new.usergroup_limit_to_group,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => - 66666,
                    p_value_old        => :old.usergroup_limit_to_group,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    -66666,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.usergroup_factory,
                   '-1') <> nvl(:new.usergroup_factory,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'USERGROUP_FACTORY',
                    p_page_id          => 4,
                    p_value            => :new.usergroup_factory,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => - 66666,
                    p_value_old        => :old.usergroup_factory,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    -66666,
                    record_version,
                    decode_value_old
                );

            end if;

        elsif deleting then
            record_version := halo.gom_current_record_version(-66666) + 1;
            if :old.sync_with_sso is not null then
                halo.get_audit_values(
                    p_source_name      => 'SYNC_WITH_SSO',
                    p_page_id          => 4,
                    p_value            => :old.sync_with_sso,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => - 66666,
                    p_value_old        => :old.sync_with_sso,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    -66666,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.sync_with_sso_group_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'SYNC_WITH_SSO_GROUP_NAME',
                    p_page_id          => 4,
                    p_value            => :old.sync_with_sso_group_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => - 66666,
                    p_value_old        => :old.sync_with_sso_group_name,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    -66666,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.usergroup_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'USERGROUP_NAME',
                    p_page_id          => 4,
                    p_value            => :old.usergroup_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => - 66666,
                    p_value_old        => :old.usergroup_name,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    -66666,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.usergroup_description is not null then
                halo.get_audit_values(
                    p_source_name      => 'USERGROUP_DESCRIPTION',
                    p_page_id          => 4,
                    p_value            => :old.usergroup_description,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => - 66666,
                    p_value_old        => :old.usergroup_description,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    -66666,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.usergroup_processid is not null then
                halo.get_audit_values(
                    p_source_name      => 'USERGROUP_PROCESSID',
                    p_page_id          => 4,
                    p_value            => :old.usergroup_processid,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => - 66666,
                    p_value_old        => :old.usergroup_processid,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    -66666,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.usergroup_limit_to_group is not null then
                halo.get_audit_values(
                    p_source_name      => 'USERGROUP_LIMIT_TO_GROUP',
                    p_page_id          => 4,
                    p_value            => :old.usergroup_limit_to_group,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => - 66666,
                    p_value_old        => :old.usergroup_limit_to_group,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    -66666,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.usergroup_factory is not null then
                halo.get_audit_values(
                    p_source_name      => 'USERGROUP_FACTORY',
                    p_page_id          => 4,
                    p_value            => :old.usergroup_factory,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => - 66666,
                    p_value_old        => :old.usergroup_factory,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    -66666,
                    record_version,
                    decode_value_old
                );

            end if;

        end if;

    end if;
end;
/

alter trigger halodb.trg_gom_usergroups_audit enable;

