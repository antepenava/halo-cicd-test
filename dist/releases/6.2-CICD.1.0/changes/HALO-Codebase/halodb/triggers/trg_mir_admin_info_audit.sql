-- liquibase formatted sql
-- changeset HALODB:1764329834038 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_admin_info_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_admin_info_audit.sql:null:136a2b40dc9180dade71b78d6f86a62fdc1f7e91:create

create or replace editionable trigger halodb.trg_mir_admin_info_audit after
    insert or update or delete on halodb.mir_admin_info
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
            if nvl(:old.mir_contact_info_rep_ar_id,
                   '-1') <> nvl(:new.mir_contact_info_rep_ar_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_CONTACT_INFO_REP_AR_ID',
                    p_page_id          => 241,
                    p_value            => :new.mir_contact_info_rep_ar_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_contact_info_rep_ar_id,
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

            if nvl(:old.mir_contact_info_rep_mfr_id,
                   '-1') <> nvl(:new.mir_contact_info_rep_mfr_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_CONTACT_INFO_REP_MFR_ID',
                    p_page_id          => 241,
                    p_value            => :new.mir_contact_info_rep_mfr_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_contact_info_rep_mfr_id,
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

            if nvl(:old.mir_contact_info_rep_other_id,
                   '-1') <> nvl(:new.mir_contact_info_rep_other_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_CONTACT_INFO_REP_OTHER_ID',
                    p_page_id          => 241,
                    p_value            => :new.mir_contact_info_rep_other_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_contact_info_rep_other_id,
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

            if nvl(:old.nca_name,
                   '-1') <> nvl(:new.nca_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'NCA_NAME',
                    p_page_id          => 241,
                    p_value            => :new.nca_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.nca_name,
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

            if nvl(:old.nca_address,
                   '-1') <> nvl(:new.nca_address,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'NCA_ADDRESS',
                    p_page_id          => 241,
                    p_value            => :new.nca_address,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.nca_address,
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

            if nvl(:old.nca_eudamed_num,
                   '-1') <> nvl(:new.nca_eudamed_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'NCA_EUDAMED_NUM',
                    p_page_id          => 241,
                    p_value            => :new.nca_eudamed_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.nca_eudamed_num,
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

            if nvl(:old.nca_ref_num,
                   '-1') <> nvl(:new.nca_ref_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'NCA_REF_NUM',
                    p_page_id          => 241,
                    p_value            => :new.nca_ref_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.nca_ref_num,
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

            if nvl(:old.eudamed_ref_num,
                   '-1') <> nvl(:new.eudamed_ref_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'EUDAMED_REF_NUM',
                    p_page_id          => 241,
                    p_value            => :new.eudamed_ref_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.eudamed_ref_num,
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

            if nvl(:old.report_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.report_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'REPORT_DATE',
                    p_page_id          => 241,
                    p_value            => :new.report_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.report_date,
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

            if nvl(:old.adverse_event_date_from,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.adverse_event_date_from,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'ADVERSE_EVENT_DATE_FROM',
                    p_page_id          => 241,
                    p_value            => :new.adverse_event_date_from,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.adverse_event_date_from,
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

            if nvl(:old.adverse_event_date_to,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.adverse_event_date_to,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'ADVERSE_EVENT_DATE_TO',
                    p_page_id          => 241,
                    p_value            => :new.adverse_event_date_to,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.adverse_event_date_to,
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

            if nvl(:old.mfr_awareness_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.mfr_awareness_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'MFR_AWARENESS_DATE',
                    p_page_id          => 241,
                    p_value            => :new.mfr_awareness_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mfr_awareness_date,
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

            if nvl(:old.report_type,
                   '-1') <> nvl(:new.report_type,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'REPORT_TYPE',
                    p_page_id          => 241,
                    p_value            => :new.report_type,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.report_type,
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

            if nvl(:old.report_next_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.report_next_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'REPORT_NEXT_DATE',
                    p_page_id          => 241,
                    p_value            => :new.report_next_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.report_next_date,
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

            if nvl(:old.event_classification,
                   '-1') <> nvl(:new.event_classification,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'EVENT_CLASSIFICATION',
                    p_page_id          => 241,
                    p_value            => :new.event_classification,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.event_classification,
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

            if nvl(:old.mfr_ref_num,
                   '-1') <> nvl(:new.mfr_ref_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MFR_REF_NUM',
                    p_page_id          => 241,
                    p_value            => :new.mfr_ref_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mfr_ref_num,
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

            if nvl(:old.fsca_mfr_internal_num,
                   '-1') <> nvl(:new.fsca_mfr_internal_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'FSCA_MFR_INTERNAL_NUM',
                    p_page_id          => 241,
                    p_value            => :new.fsca_mfr_internal_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.fsca_mfr_internal_num,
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

            if nvl(:old.fsca_incidence_ref_num,
                   '-1') <> nvl(:new.fsca_incidence_ref_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'FSCA_INCIDENCE_REF_NUM',
                    p_page_id          => 241,
                    p_value            => :new.fsca_incidence_ref_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.fsca_incidence_ref_num,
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

            if nvl(:old.fsca_nca_coordinating,
                   '-1') <> nvl(:new.fsca_nca_coordinating,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'FSCA_NCA_COORDINATING',
                    p_page_id          => 241,
                    p_value            => :new.fsca_nca_coordinating,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.fsca_nca_coordinating,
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

            if nvl(:old.trend_other_nca_recipients,
                   '-1') <> nvl(:new.trend_other_nca_recipients,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'TREND_OTHER_NCA_RECIPIENTS',
                    p_page_id          => 241,
                    p_value            => :new.trend_other_nca_recipients,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.trend_other_nca_recipients,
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
            if :old.mir_contact_info_rep_ar_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_CONTACT_INFO_REP_AR_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_contact_info_rep_ar_id,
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

            if :old.mir_contact_info_rep_mfr_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_CONTACT_INFO_REP_MFR_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_contact_info_rep_mfr_id,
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

            if :old.mir_contact_info_rep_other_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_CONTACT_INFO_REP_OTHER_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_contact_info_rep_other_id,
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

            if :old.nca_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'NCA_NAME',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.nca_name,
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

            if :old.nca_address is not null then
                halo.get_audit_values(
                    p_source_name      => 'NCA_ADDRESS',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.nca_address,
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

            if :old.nca_eudamed_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'NCA_EUDAMED_NUM',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.nca_eudamed_num,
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

            if :old.nca_ref_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'NCA_REF_NUM',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.nca_ref_num,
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

            if :old.eudamed_ref_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'EUDAMED_REF_NUM',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.eudamed_ref_num,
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

            if :old.report_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'REPORT_DATE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.report_date,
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

            if :old.adverse_event_date_from is not null then
                halo.get_audit_values(
                    p_source_name      => 'ADVERSE_EVENT_DATE_FROM',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.adverse_event_date_from,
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

            if :old.adverse_event_date_to is not null then
                halo.get_audit_values(
                    p_source_name      => 'ADVERSE_EVENT_DATE_TO',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.adverse_event_date_to,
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

            if :old.mfr_awareness_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'MFR_AWARENESS_DATE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mfr_awareness_date,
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

            if :old.report_type is not null then
                halo.get_audit_values(
                    p_source_name      => 'REPORT_TYPE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.report_type,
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

            if :old.report_next_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'REPORT_NEXT_DATE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.report_next_date,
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

            if :old.event_classification is not null then
                halo.get_audit_values(
                    p_source_name      => 'EVENT_CLASSIFICATION',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.event_classification,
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

            if :old.mfr_ref_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'MFR_REF_NUM',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mfr_ref_num,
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

            if :old.fsca_mfr_internal_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'FSCA_MFR_INTERNAL_NUM',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.fsca_mfr_internal_num,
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

            if :old.fsca_incidence_ref_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'FSCA_INCIDENCE_REF_NUM',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.fsca_incidence_ref_num,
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

            if :old.fsca_nca_coordinating is not null then
                halo.get_audit_values(
                    p_source_name      => 'FSCA_NCA_COORDINATING',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.fsca_nca_coordinating,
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

            if :old.trend_other_nca_recipients is not null then
                halo.get_audit_values(
                    p_source_name      => 'TREND_OTHER_NCA_RECIPIENTS',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.trend_other_nca_recipients,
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

alter trigger halodb.trg_mir_admin_info_audit enable;

