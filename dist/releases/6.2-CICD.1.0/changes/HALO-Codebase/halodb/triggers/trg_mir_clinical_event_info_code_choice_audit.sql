-- liquibase formatted sql
-- changeset HALODB:1764329835124 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_clinical_event_info_code_choice_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_clinical_event_info_code_choice_audit.sql:null:a6c748f75b52d25098fcda50e9cc4017cdfc34cb:create

create or replace editionable trigger halodb.trg_mir_clinical_event_info_code_choice_audit after
    insert or update or delete on halodb.mir_clinical_event_info_code_choice
    for each row
declare
    record_version   number;
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
    v_master_id      number;
    l_revision_only  number;
begin
    if v('APP_USER') is not null then -- For ICSR, bypass audit if the update is not made by an end user (i.e. updated via interface)
        select
            master_id
        into v_master_id
        from
            mir_clinical_event_info
        where
                mir_clinical_event_info_id = nvl(:old.mir_clinical_event_info_id,
                                                 :new.mir_clinical_event_info_id)
            and rownum = 1
        order by
            revision desc;

        select
            count(1)
        into l_revision_only
        from
            halo_audit_rev_only
        where
            master_id = v_master_id;

        if (
            inserting
            and ( l_revision_only = 0 )
        )
        or updating then
            record_version := halo.gom_current_record_version(v_master_id) + 1;
            if nvl(:old.mir_clinical_event_info_id,
                   '-1') <> nvl(:new.mir_clinical_event_info_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_CLINICAL_EVENT_INFO_ID',
                    p_page_id          => 241,
                    p_value            => :new.mir_clinical_event_info_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_clinical_event_info_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.imdrf_code_choice_value,
                   '-1') <> nvl(:new.imdrf_code_choice_value,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IMDRF_CODE_CHOICE_VALUE',
                    p_page_id          => 241,
                    p_value            => :new.imdrf_code_choice_value,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.imdrf_code_choice_value,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.seq_significance,
                   '-1') <> nvl(:new.seq_significance,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SEQ_SIGNIFICANCE',
                    p_page_id          => 241,
                    p_value            => :new.seq_significance,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.seq_significance,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

        elsif deleting then
            record_version := halo.gom_current_record_version(v_master_id) + 1;
            if :old.mir_clinical_event_info_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_CLINICAL_EVENT_INFO_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_clinical_event_info_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.imdrf_code_choice_value is not null then
                halo.get_audit_values(
                    p_source_name      => 'IMDRF_CODE_CHOICE_VALUE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.imdrf_code_choice_value,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.seq_significance is not null then
                halo.get_audit_values(
                    p_source_name      => 'SEQ_SIGNIFICANCE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.seq_significance,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

        end if;

    end if;
end;
/

alter trigger halodb.trg_mir_clinical_event_info_code_choice_audit enable;

