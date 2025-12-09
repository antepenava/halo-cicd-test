-- liquibase formatted sql
-- changeset HALODB:1764329848244 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_mfr_inv_code_choice_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_mfr_inv_code_choice_audit.sql:null:93c824c10ec43bc9f2791bb523a3bb13bc7c640e:create

create or replace editionable trigger halodb.trg_mir_mfr_inv_code_choice_audit after
    insert or update or delete on halodb.mir_mfr_inv_code_choice
    for each row
declare
    record_version   number;
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
    v_master_id      number;
    l_revision_only  number;
    type_id          number;
    prefix           varchar2(4000 char);
begin
    if v('APP_USER') is not null then -- For ICSR, bypass audit if the update is not made by an end user (i.e. updated via interface)
        select
            master_id
        into v_master_id
        from
            mir_mfr_investigation
        where
                mir_mfr_investigation_id = nvl(:new.mir_mfr_investigation_id,
                                               :old.mir_mfr_investigation_id)
            and rownum = 1
        order by
            revision desc;

        type_id := nvl(:new.mir_mfr_inv_code_choice_type_id,
                       1);
        case type_id
            when 6 then
                prefix := 'Investigation Codes > Type of investigation (Annex B)';  --Annex B
            when 7 then
                prefix := 'Investigation Codes > Investigation findings (Annex C)';  --Annex C
            when 8 then
                prefix := 'Investigation Codes > Investigation conclusion (Annex D)';  --Annex D
            when 9 then
                prefix := 'Investigation Codes > Investigation conclusion (Annex G)';  --Annex G
            else
                prefix := '';
        end case;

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
            if nvl(:old.mir_mfr_investigation_id,
                   '-1') <> nvl(:new.mir_mfr_investigation_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_MFR_INVESTIGATION_ID',
                    p_page_id          => 241,
                    p_value            => :new.mir_mfr_investigation_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_mfr_investigation_id,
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

            if nvl(:old.mir_mfr_inv_code_choice_value,
                   '-1') <> nvl(:new.mir_mfr_inv_code_choice_value,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_MFR_INV_CODE_CHOICE_VALUE',
                    p_page_id          => 241,
                    p_value            => :new.mir_mfr_inv_code_choice_value,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_mfr_inv_code_choice_value,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    prefix,
                    decode_value,
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.mir_mfr_inv_code_choice_type_id,
                   '-1') <> nvl(:new.mir_mfr_inv_code_choice_type_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_MFR_INV_CODE_CHOICE_TYPE_ID',
                    p_page_id          => 241,
                    p_value            => :new.mir_mfr_inv_code_choice_type_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_mfr_inv_code_choice_type_id,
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
            if :old.mir_mfr_investigation_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_MFR_INVESTIGATION_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_mfr_investigation_id,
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

            if :old.mir_mfr_inv_code_choice_value is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_MFR_INV_CODE_CHOICE_VALUE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_mfr_inv_code_choice_value,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    prefix,
                    '[Deleted]',
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.mir_mfr_inv_code_choice_type_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_MFR_INV_CODE_CHOICE_TYPE_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_mfr_inv_code_choice_type_id,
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

alter trigger halodb.trg_mir_mfr_inv_code_choice_audit enable;

