-- liquibase formatted sql
-- changeset HALODB:1764329744497 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_dev_mfr_inv_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_dev_mfr_inv_audit.sql:null:5bad84526e8431beec308642f2a445c8e0562a12:create

create or replace editionable trigger halodb.trg_gom_dev_mfr_inv_audit after
    insert or update or delete on halodb.gom_dev_mfr_inv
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
         -- OBS: Narrative fields are not in scope of audit - instead they are revisioned
         --IF NVL(:OLD.MIR_SIMILAR_INCIDENTS_ID, '-1') <> NVL(:NEW.MIR_SIMILAR_INCIDENTS_ID, '-1') THEN HALO.GET_AUDIT_VALUES(P_SOURCE_NAME => 'MIR_SIMILAR_INCIDENTS_ID', P_PAGE_ID => 904, P_VALUE => :NEW.MIR_SIMILAR_INCIDENTS_ID, P_DECODE_VALUE => DECODE_VALUE, P_LABEL => DECODE_LABEL, P_VALUE_OLD => :OLD.MIR_SIMILAR_INCIDENTS_ID, P_INTERACTIVE_GRID => 0, P_DECODE_VALUE_OLD => DECODE_VALUE_OLD); HALO.GOM_AUDIT_CHAR_ADD(V('APP_USER'), CURRENT_TIMESTAMP, DECODE_LABEL , DECODE_VALUE, :NEW.MASTER_ID, RECORD_VERSION, DECODE_VALUE_OLD); END IF;
            if nvl(:old.prelim_analysis,
                   '-1') <> nvl(:new.prelim_analysis,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PRELIM_ANALYSIS',
                    p_page_id          => 904,
                    p_value            => :new.prelim_analysis,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.prelim_analysis,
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

            if nvl(:old.prelim_analysis_local,
                   '-1') <> nvl(:new.prelim_analysis_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PRELIM_ANALYSIS_LOCAL',
                    p_page_id          => 904,
                    p_value            => :new.prelim_analysis_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.prelim_analysis_local,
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

            if nvl(:old.root_cause_confirmed,
                   '-1') <> nvl(:new.root_cause_confirmed,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ROOT_CAUSE_CONFIRMED',
                    p_page_id          => 904,
                    p_value            => :new.root_cause_confirmed,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.root_cause_confirmed,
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

            if nvl(:old.risk_reviewed_flag,
                   '-1') <> nvl(:new.risk_reviewed_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'RISK_REVIEWED_FLAG',
                    p_page_id          => 904,
                    p_value            => :new.risk_reviewed_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.risk_reviewed_flag,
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

            if nvl(:old.rationale_no_review,
                   '-1') <> nvl(:new.rationale_no_review,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'RATIONALE_NO_REVIEW',
                    p_page_id          => 904,
                    p_value            => :new.rationale_no_review,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.rationale_no_review,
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

            if nvl(:old.rationale_no_review_local,
                   '-1') <> nvl(:new.rationale_no_review_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'RATIONALE_NO_REVIEW_LOCAL',
                    p_page_id          => 904,
                    p_value            => :new.rationale_no_review_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.rationale_no_review_local,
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

            if nvl(:old.risk_adequate_flag,
                   '-1') <> nvl(:new.risk_adequate_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'RISK_ADEQUATE_FLAG',
                    p_page_id          => 904,
                    p_value            => :new.risk_adequate_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.risk_adequate_flag,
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

            if nvl(:old.risk_results,
                   '-1') <> nvl(:new.risk_results,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'RISK_RESULTS',
                    p_page_id          => 904,
                    p_value            => :new.risk_results,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.risk_results,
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

            if nvl(:old.risk_results_local,
                   '-1') <> nvl(:new.risk_results_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'RISK_RESULTS_LOCAL',
                    p_page_id          => 904,
                    p_value            => :new.risk_results_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.risk_results_local,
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

            if nvl(:old.internal_outcome,
                   '-1') <> nvl(:new.internal_outcome,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'INTERNAL_OUTCOME',
                    p_page_id          => 904,
                    p_value            => :new.internal_outcome,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.internal_outcome,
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
         --IF :OLD.MIR_SIMILAR_INCIDENTS_ID IS NOT NULL THEN HALO.GET_AUDIT_VALUES(P_SOURCE_NAME => 'MIR_SIMILAR_INCIDENTS_ID', P_PAGE_ID => 904, P_VALUE => NULL, P_DECODE_VALUE => DECODE_VALUE, P_LABEL => DECODE_LABEL, P_INTERACTIVE_GRID => 0, P_VALUE_OLD => :OLD.MIR_SIMILAR_INCIDENTS_ID, P_DECODE_VALUE_OLD => DECODE_VALUE_OLD); HALO.GOM_AUDIT_CHAR_ADD(V('APP_USER'), CURRENT_TIMESTAMP, DECODE_LABEL , '[Deleted]', :OLD.MASTER_ID, RECORD_VERSION, DECODE_VALUE_OLD); END IF;
            if :old.prelim_analysis is not null then
                halo.get_audit_values(
                    p_source_name      => 'PRELIM_ANALYSIS',
                    p_page_id          => 904,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.prelim_analysis,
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

            if :old.prelim_analysis_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'PRELIM_ANALYSIS_LOCAL',
                    p_page_id          => 904,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.prelim_analysis_local,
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

            if :old.root_cause_confirmed is not null then
                halo.get_audit_values(
                    p_source_name      => 'ROOT_CAUSE_CONFIRMED',
                    p_page_id          => 904,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.root_cause_confirmed,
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

            if :old.risk_reviewed_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'RISK_REVIEWED_FLAG',
                    p_page_id          => 904,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.risk_reviewed_flag,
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

            if :old.rationale_no_review is not null then
                halo.get_audit_values(
                    p_source_name      => 'RATIONALE_NO_REVIEW',
                    p_page_id          => 904,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.rationale_no_review,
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

            if :old.rationale_no_review_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'RATIONALE_NO_REVIEW_LOCAL',
                    p_page_id          => 904,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.rationale_no_review_local,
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

            if :old.risk_adequate_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'RISK_ADEQUATE_FLAG',
                    p_page_id          => 904,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.risk_adequate_flag,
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

            if :old.risk_results is not null then
                halo.get_audit_values(
                    p_source_name      => 'RISK_RESULTS',
                    p_page_id          => 904,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.risk_results,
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

            if :old.risk_results_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'RISK_RESULTS_LOCAL',
                    p_page_id          => 904,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.risk_results_local,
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

            if :old.internal_outcome is not null then
                halo.get_audit_values(
                    p_source_name      => 'INTERNAL_OUTCOME',
                    p_page_id          => 904,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.internal_outcome,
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

alter trigger halodb.trg_gom_dev_mfr_inv_audit enable;

