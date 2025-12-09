-- liquibase formatted sql
-- changeset HALODB:1764329848879 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_mfr_investigation_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_mfr_investigation_audit.sql:null:ba7cca78ecb61587c3154fa123b73b51f2a0939d:create

create or replace editionable trigger halodb.trg_mir_mfr_investigation_audit after
    insert or update or delete on halodb.mir_mfr_investigation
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
            if nvl(:old.mir_similar_incidents_id,
                   '-1') <> nvl(:new.mir_similar_incidents_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_SIMILAR_INCIDENTS_ID',
                    p_page_id          => 246,
                    p_value            => :new.mir_similar_incidents_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_similar_incidents_id,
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
                    p_page_id          => 246,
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

            if nvl(:old.risk_ass_reviewed,
                   '-1') <> nvl(:new.risk_ass_reviewed,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'RISK_ASS_REVIEWED',
                    p_page_id          => 246,
                    p_value            => :new.risk_ass_reviewed,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.risk_ass_reviewed,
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
                    p_page_id          => 246,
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

            if nvl(:old.risk_ass_adequate,
                   '-1') <> nvl(:new.risk_ass_adequate,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'RISK_ASS_ADEQUATE',
                    p_page_id          => 246,
                    p_value            => :new.risk_ass_adequate,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.risk_ass_adequate,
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

            if nvl(:old.risk_ass_results,
                   '-1') <> nvl(:new.risk_ass_results,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'RISK_ASS_RESULTS',
                    p_page_id          => 246,
                    p_value            => :new.risk_ass_results,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.risk_ass_results,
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
                    p_page_id          => 246,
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
            if :old.mir_similar_incidents_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_SIMILAR_INCIDENTS_ID',
                    p_page_id          => 246,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_similar_incidents_id,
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
                    p_page_id          => 246,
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

            if :old.risk_ass_reviewed is not null then
                halo.get_audit_values(
                    p_source_name      => 'RISK_ASS_REVIEWED',
                    p_page_id          => 246,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.risk_ass_reviewed,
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
                    p_page_id          => 246,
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

            if :old.risk_ass_adequate is not null then
                halo.get_audit_values(
                    p_source_name      => 'RISK_ASS_ADEQUATE',
                    p_page_id          => 246,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.risk_ass_adequate,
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

            if :old.risk_ass_results is not null then
                halo.get_audit_values(
                    p_source_name      => 'RISK_ASS_RESULTS',
                    p_page_id          => 246,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.risk_ass_results,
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
                    p_page_id          => 246,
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

alter trigger halodb.trg_mir_mfr_investigation_audit enable;

