-- liquibase formatted sql
-- changeset HALODB:1764329825193 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_users_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_users_audit.sql:null:527afa9ddbf4bb213d1deec78085185913dc7968:create

create or replace editionable trigger halodb.trg_gom_users_audit after
    insert or update or delete on halodb.gom_users
    for each row
declare
    record_version   number;
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
    l_revision_only  number;
begin
    if inserting
    or updating then  
        -- OBS: User audit logs are marked with process record ID -1!  
        record_version := halo.gom_current_record_version(-1) + 1;
        if nvl(:old.user_id,
               -1) <> nvl(:new.user_id,
                          -1) then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :new.user_login_id
                || ' [User ID]',
                :new.user_id,
                -1,
                record_version,
                :old.user_id
            );

        end if;

        if nvl(:old.user_login_id,
               -1) <> nvl(:new.user_login_id,
                          -1) then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :new.user_login_id
                || ' [Login ID]',
                :new.user_login_id,
                -1,
                record_version,
                :old.user_login_id
            );
        end if;

        if nvl(:old.user_fullname,
               -1) <> nvl(:new.user_fullname,
                          -1) then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :new.user_login_id
                || ' [Fullname]',
                :new.user_fullname,
                -1,
                record_version,
                :old.user_fullname
            );
        end if;

        if nvl(:old.user_region_id,
               '-1') <> nvl(:new.user_region_id,
                            '-1') then
            halo.get_audit_values(
                p_source_name      => 'USER_REGION_ID',
                p_page_id          => 47,
                p_value            => :new.user_region_id,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_value_old        => :old.user_region_id,
                p_interactive_grid => 0,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :new.user_login_id
                || ' - '
                || decode_label,
                decode_value,
                -1,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.user_type,
               '-1') <> nvl(:new.user_type,
                            '-1') then
            halo.get_audit_values(
                p_source_name      => 'USER_TYPE',
                p_page_id          => 47,
                p_value            => :new.user_type,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_value_old        => :old.user_type,
                p_interactive_grid => 0,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :new.user_login_id
                || ' - '
                || decode_label,
                decode_value,
                -1,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.user_territory_id,
               '-1') <> nvl(:new.user_territory_id,
                            '-1') then
            halo.get_audit_values(
                p_source_name      => 'USER_TERRITORY_ID',
                p_page_id          => 47,
                p_value            => :new.user_territory_id,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_value_old        => :old.user_territory_id,
                p_interactive_grid => 0,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :new.user_login_id
                || ' - '
                || decode_label,
                decode_value,
                -1,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.email_notification,
               '-1') <> nvl(:new.email_notification,
                            '-1') then
            halo.get_audit_values(
                p_source_name      => 'EMAIL_NOTIFICATION',
                p_page_id          => 47,
                p_value            => :new.email_notification,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_value_old        => :old.email_notification,
                p_interactive_grid => 0,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :new.user_login_id
                || ' - '
                || decode_label,
                decode_value,
                -1,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.workflow_notes,
               '-1') <> nvl(:new.workflow_notes,
                            '-1') then
            halo.get_audit_values(
                p_source_name      => 'WORKFLOW_NOTES',
                p_page_id          => 47,
                p_value            => :new.workflow_notes,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_value_old        => :old.workflow_notes,
                p_interactive_grid => 0,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :new.user_login_id
                || ' - '
                || decode_label,
                decode_value,
                -1,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.user_locked,
               -1) <> nvl(:new.user_locked,
                          -1) then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :new.user_login_id
                || ' [Locked]',
                halo.gom_decode_yesno(:new.user_locked),
                -1,
                record_version,
                halo.gom_decode_yesno(:old.user_locked)
            );
        end if;

        if nvl(:old.user_orgentity,
               '-1') <> nvl(:new.user_orgentity,
                            '-1') then
            halo.get_audit_values(
                p_source_name      => 'USER_ORGENTITY',
                p_page_id          => 47,
                p_value            => :new.user_orgentity,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_value_old        => :old.user_orgentity,
                p_interactive_grid => 0,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :new.user_login_id
                || ' - '
                || decode_label,
                decode_value,
                -1,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.deleted,
               '-1') <> nvl(:new.deleted,
                            '-1') then
            halo.get_audit_values(
                p_source_name      => 'DELETED',
                p_page_id          => 47,
                p_value            => :new.deleted,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_value_old        => :old.deleted,
                p_interactive_grid => 0,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :new.user_login_id
                || ' - '
                || decode_label,
                decode_value,
                -1,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.user_email,
               -1) <> nvl(:new.user_email,
                          -1) then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :new.user_login_id
                || ' [Email]',
                :new.user_email,
                -1,
                record_version,
                :old.user_email
            );
        end if;

        if nvl(:old.user_phone,
               -1) <> nvl(:new.user_phone,
                          -1) then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :new.user_login_id
                || ' [Phone]',
                :new.user_phone,
                -1,
                record_version,
                :old.user_phone
            );
        end if;

        if nvl(:old.user_fax,
               -1) <> nvl(:new.user_fax,
                          -1) then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :new.user_login_id
                || ' [FAX]',
                :new.user_fax,
                -1,
                record_version,
                :old.user_fax
            );
        end if;

        if nvl(:old.user_mobile,
               -1) <> nvl(:new.user_mobile,
                          -1) then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :new.user_login_id
                || ' [Mobile]',
                :new.user_mobile,
                -1,
                record_version,
                :old.user_mobile
            );
        end if;

        if nvl(:old.enforce_tls,
               -1) <> nvl(:new.enforce_tls,
                          -1) then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :new.user_login_id
                || ' [Enforce secure email]',
                halo.gom_decode_yesno(:new.enforce_tls),
                -1,
                record_version,
                halo.gom_decode_yesno(:old.enforce_tls)
            );
        end if;

        if nvl(:old.user_allowassign,
               -1) <> nvl(:new.user_allowassign,
                          -1) then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :new.user_login_id
                || ' [Allow assignment]',
                halo.gom_decode_yesno(:new.user_allowassign),
                -1,
                record_version,
                halo.gom_decode_yesno(:old.user_allowassign)
            );
        end if;

        if nvl(:old.user_level,
               -1) <> nvl(:new.user_level,
                          -1) then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :new.user_login_id
                || ' [User level]',
                :new.user_level,
                -1,
                record_version,
                :old.user_level
            );
        end if;

        if nvl(:old.user_max_assign,
               -1) <> nvl(:new.user_max_assign,
                          -1) then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :new.user_login_id
                || ' [User max auto-assign]',
                :new.user_max_assign,
                -1,
                record_version,
                :old.user_max_assign
            );
        end if;

        if nvl(:old.default_lang,
               -1) <> nvl(:new.default_lang,
                          -1) then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :new.user_login_id
                || ' [User default langauge]',
                :new.default_lang,
                -1,
                record_version,
                :old.default_lang
            );
        end if;

        if nvl(:old.default_country,
               -1) <> nvl(:new.default_country,
                          -1) then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :new.user_login_id
                || ' [User default country]',
                :new.default_country,
                -1,
                record_version,
                :old.default_country
            );
        end if;

    elsif deleting then
        record_version := halo.gom_current_record_version(-1) + 1;
        if :old.user_id is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :old.user_login_id
                || ' [User ID]',
                '[Deleted]',
                -1,
                record_version
            );

        end if;

        if :old.user_type is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :old.user_login_id
                || ' [Type]',
                '[Deleted]',
                -1,
                record_version
            );
        end if;

        if :old.user_login_id is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :old.user_login_id
                || ' [Login ID]',
                '[Deleted]',
                -1,
                record_version
            );
        end if;

        if :old.user_fullname is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :old.user_login_id
                || ' [Fullname]',
                '[Deleted]',
                -1,
                record_version
            );
        end if;

        if :old.user_region_id is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :old.user_login_id
                || ' [Region]',
                '[Deleted]',
                -1,
                record_version
            );
        end if;

        if :old.user_territory_id is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :old.user_login_id
                || ' [Territory]',
                '[Deleted]',
                -1,
                record_version
            );
        end if;

        if :old.email_notification is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :old.user_login_id
                || ' [Email notification]',
                '[Deleted]',
                -1,
                record_version
            );
        end if;

        if :old.workflow_notes is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :old.user_login_id
                || ' [Workflow notes]',
                '[Deleted]',
                -1,
                record_version
            );
        end if;

        if :old.user_locked is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :old.user_login_id
                || ' [Locked]',
                '[Deleted]',
                -1,
                record_version
            );
        end if;

        if :old.deleted is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :old.user_login_id
                || ' [Deleted]',
                '[Deleted]',
                -1,
                record_version
            );
        end if;

        if :old.user_email is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :old.user_login_id
                || ' [Email]',
                '[Deleted]',
                -1,
                record_version
            );
        end if;

        if :old.user_phone is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :old.user_login_id
                || ' [Phone]',
                '[Deleted]',
                -1,
                record_version
            );
        end if;

        if :old.user_fax is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :old.user_login_id
                || ' [FAX]',
                '[Deleted]',
                -1,
                record_version
            );
        end if;

        if :old.user_mobile is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :old.user_login_id
                || ' [Mobile]',
                '[Deleted]',
                -1,
                record_version
            );
        end if;

        if :old.enforce_tls is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :old.user_login_id
                || ' [Enforce secure email]',
                '[Deleted]',
                -1,
                record_version
            );
        end if;

        if :old.user_allowassign is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :old.user_login_id
                || ' [Allow assignment]',
                '[Deleted]',
                -1,
                record_version
            );
        end if;

        if :old.user_level is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :old.user_login_id
                || ' [User level]',
                '[Deleted]',
                -1,
                record_version
            );
        end if;

        if :old.user_max_assign is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :old.user_login_id
                || ' [User max auto-assign]',
                '[Deleted]',
                -1,
                record_version
            );
        end if;

        if :old.default_lang is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :old.user_login_id
                || ' [User default language]',
                '[Deleted]',
                -1,
                record_version
            );
        end if;

        if :old.default_country is not null then
            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                :old.user_login_id
                || ' [User default country]',
                '[Deleted]',
                -1,
                record_version
            );
        end if;

    end if;
end;
/

alter trigger halodb.trg_gom_users_audit enable;

