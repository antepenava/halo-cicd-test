-- liquibase formatted sql
-- changeset HALODB:1764329835810 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_contact_info_reporter_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_contact_info_reporter_audit.sql:null:1a817d2297a38df8b2a21e204645f1b9981110a2:create

create or replace editionable trigger halodb.trg_mir_contact_info_reporter_audit after
    insert or update or delete on halodb.mir_contact_info_reporter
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
            if nvl(:old.mir_contact_info_auth_rep_details_id,
                   '-1') <> nvl(:new.mir_contact_info_auth_rep_details_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_CONTACT_INFO_AUTH_REP_DETAILS_ID',
                    p_page_id          => 245,
                    p_value            => :new.mir_contact_info_auth_rep_details_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_contact_info_auth_rep_details_id,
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

            if nvl(:old.mir_contact_info_mfr_rep_details_id,
                   '-1') <> nvl(:new.mir_contact_info_mfr_rep_details_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_CONTACT_INFO_MFR_REP_DETAILS_ID',
                    p_page_id          => 245,
                    p_value            => :new.mir_contact_info_mfr_rep_details_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_contact_info_mfr_rep_details_id,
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

            if nvl(:old.mir_contact_info_other_rep_details_id,
                   '-1') <> nvl(:new.mir_contact_info_other_rep_details_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_CONTACT_INFO_OTHER_REP_DETAILS_ID',
                    p_page_id          => 245,
                    p_value            => :new.mir_contact_info_other_rep_details_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_contact_info_other_rep_details_id,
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

            if nvl(:old.status_reporter,
                   '-1') <> nvl(:new.status_reporter,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'STATUS_REPORTER',
                    p_page_id          => 245,
                    p_value            => :new.status_reporter,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.status_reporter,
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

            if nvl(:old.mir_reporter_details_type_id,
                   '-1') <> nvl(:new.mir_reporter_details_type_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_REPORTER_DETAILS_TYPE_ID',
                    p_page_id          => 245,
                    p_value            => :new.mir_reporter_details_type_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_reporter_details_type_id,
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

            if nvl(:old.other_reporter_type_text,
                   '-1') <> nvl(:new.other_reporter_type_text,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'OTHER_REPORTER_TYPE_TEXT',
                    p_page_id          => 245,
                    p_value            => :new.other_reporter_type_text,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.other_reporter_type_text,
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
            if :old.mir_contact_info_auth_rep_details_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_CONTACT_INFO_AUTH_REP_DETAILS_ID',
                    p_page_id          => 245,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_contact_info_auth_rep_details_id,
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

            if :old.mir_contact_info_mfr_rep_details_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_CONTACT_INFO_MFR_REP_DETAILS_ID',
                    p_page_id          => 245,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_contact_info_mfr_rep_details_id,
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

            if :old.mir_contact_info_other_rep_details_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_CONTACT_INFO_OTHER_REP_DETAILS_ID',
                    p_page_id          => 245,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_contact_info_other_rep_details_id,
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

            if :old.status_reporter is not null then
                halo.get_audit_values(
                    p_source_name      => 'STATUS_REPORTER',
                    p_page_id          => 245,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.status_reporter,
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

            if :old.mir_reporter_details_type_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_REPORTER_DETAILS_TYPE_ID',
                    p_page_id          => 245,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_reporter_details_type_id,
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

            if :old.other_reporter_type_text is not null then
                halo.get_audit_values(
                    p_source_name      => 'OTHER_REPORTER_TYPE_TEXT',
                    p_page_id          => 245,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.other_reporter_type_text,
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

alter trigger halodb.trg_mir_contact_info_reporter_audit enable;

