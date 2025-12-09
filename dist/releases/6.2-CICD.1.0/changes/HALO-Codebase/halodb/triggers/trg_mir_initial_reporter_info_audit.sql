-- liquibase formatted sql
-- changeset HALODB:1764329847419 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_initial_reporter_info_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_initial_reporter_info_audit.sql:null:a2554e313f99a333b82a3db521455f9f18002daa:create

create or replace editionable trigger halodb.trg_mir_initial_reporter_info_audit after
    insert or update or delete on halodb.mir_initial_reporter_info
    for each row
declare
    record_version   number;
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
    l_revision_only  number;
begin
    if v('APP_USER') is not null then -- For ICSR, bypass audit if the update is not made by an end user (i.e. updated via interface)
        select
            count(1)
        into l_revision_only
        from
            halo_audit_rev_only
        where
            master_id = :old.master_id;

        if (
            inserting
            and ( l_revision_only = 0 )
        )
        or updating then
            record_version := halo.gom_current_record_version(:new.master_id) + 1;
            if nvl(:old.mir_reporter_details_id,
                   '-1') <> nvl(:new.mir_reporter_details_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_REPORTER_DETAILS_ID',
                    p_page_id          => 245,
                    p_value            => :new.mir_reporter_details_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_reporter_details_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.initial_reporter_role,
                   '-1') <> nvl(:new.initial_reporter_role,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'INITIAL_REPORTER_ROLE',
                    p_page_id          => 245,
                    p_value            => :new.initial_reporter_role,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.initial_reporter_role,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.initial_reporter_role_other,
                   '-1') <> nvl(:new.initial_reporter_role_other,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'INITIAL_REPORTER_ROLE_OTHER',
                    p_page_id          => 245,
                    p_value            => :new.initial_reporter_role_other,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.initial_reporter_role_other,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.hc_fac_report_num,
                   '-1') <> nvl(:new.hc_fac_report_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'HC_FAC_REPORT_NUM',
                    p_page_id          => 245,
                    p_value            => :new.hc_fac_report_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.hc_fac_report_num,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.allow_contact_flag,
                   '-1') <> nvl(:new.allow_contact_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ALLOW_CONTACT_FLAG',
                    p_page_id          => 245,
                    p_value            => :new.allow_contact_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.allow_contact_flag,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

        elsif deleting then
            record_version := halo.gom_current_record_version(:old.master_id) + 1;
            if :old.mir_reporter_details_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_REPORTER_DETAILS_ID',
                    p_page_id          => 245,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_reporter_details_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.initial_reporter_role is not null then
                halo.get_audit_values(
                    p_source_name      => 'INITIAL_REPORTER_ROLE',
                    p_page_id          => 245,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.initial_reporter_role,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.initial_reporter_role_other is not null then
                halo.get_audit_values(
                    p_source_name      => 'INITIAL_REPORTER_ROLE_OTHER',
                    p_page_id          => 245,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.initial_reporter_role_other,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.hc_fac_report_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'HC_FAC_REPORT_NUM',
                    p_page_id          => 245,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.hc_fac_report_num,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.allow_contact_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'ALLOW_CONTACT_FLAG',
                    p_page_id          => 245,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.allow_contact_flag,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

        end if;

    end if;
end;
/

alter trigger halodb.trg_mir_initial_reporter_info_audit enable;

