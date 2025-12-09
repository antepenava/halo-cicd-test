-- liquibase formatted sql
-- changeset HALODB:1764329766766 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_d_7_1_r_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_d_7_1_r_audit.sql:null:f5cc0ae3a2dce3eee549166cbfdeb31037943b01:create

create or replace editionable trigger halodb.trg_gom_e2br3_d_7_1_r_audit after
    insert or update or delete on halodb.gom_e2br3_d_7_1_r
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
            if nvl(:old.d_7_1_r_1a,
                   '-1') <> nvl(:new.d_7_1_r_1a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_1A',
                    p_page_id          => 683,
                    p_value            => :new.d_7_1_r_1a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_7_1_r_1a,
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

            if nvl(:old.d_7_1_r_1b,
                   '-1') <> nvl(:new.d_7_1_r_1b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_1B',
                    p_page_id          => 683,
                    p_value            => :new.d_7_1_r_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_7_1_r_1b,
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

            if nvl(:old.d_7_1_r_2,
                   '-1') <> nvl(:new.d_7_1_r_2,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_2',
                    p_page_id          => 683,
                    p_value            => :new.d_7_1_r_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_7_1_r_2,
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

            if nvl(:old.d_7_1_r_3,
                   '-1') <> nvl(:new.d_7_1_r_3,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_3',
                    p_page_id          => 683,
                    p_value            => :new.d_7_1_r_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_7_1_r_3,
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

            if nvl(:old.d_7_1_r_4,
                   '-1') <> nvl(:new.d_7_1_r_4,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_4',
                    p_page_id          => 683,
                    p_value            => :new.d_7_1_r_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_7_1_r_4,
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

            if nvl(:old.d_7_1_r_5,
                   '-1') <> nvl(:new.d_7_1_r_5,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_5',
                    p_page_id          => 683,
                    p_value            => :new.d_7_1_r_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_7_1_r_5,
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

            if nvl(:old.d_7_1_r_6,
                   '-1') <> nvl(:new.d_7_1_r_6,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_6',
                    p_page_id          => 683,
                    p_value            => :new.d_7_1_r_6,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_7_1_r_6,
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

            if nvl(:old.seq_num,
                   '-1') <> nvl(:new.seq_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SEQ_NUM',
                    p_page_id          => 683,
                    p_value            => :new.seq_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.seq_num,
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

            if nvl(:old.d_7_1_r_1b_pt_code,
                   '-1') <> nvl(:new.d_7_1_r_1b_pt_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_1B_PT_CODE',
                    p_page_id          => 683,
                    p_value            => :new.d_7_1_r_1b_pt_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_7_1_r_1b_pt_code,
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

            if nvl(:old.d_7_1_r_1b_hlt_code,
                   '-1') <> nvl(:new.d_7_1_r_1b_hlt_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_1B_HLT_CODE',
                    p_page_id          => 683,
                    p_value            => :new.d_7_1_r_1b_hlt_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_7_1_r_1b_hlt_code,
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

            if nvl(:old.d_7_1_r_1b_hlgt_code,
                   '-1') <> nvl(:new.d_7_1_r_1b_hlgt_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_1B_HLGT_CODE',
                    p_page_id          => 683,
                    p_value            => :new.d_7_1_r_1b_hlgt_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_7_1_r_1b_hlgt_code,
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

            if nvl(:old.d_7_1_r_1b_soc_code,
                   '-1') <> nvl(:new.d_7_1_r_1b_soc_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_1B_SOC_CODE',
                    p_page_id          => 683,
                    p_value            => :new.d_7_1_r_1b_soc_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_7_1_r_1b_soc_code,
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
            --if nvl(:OLD.D_7_1_R_LOCALTEXT, '-1') <> nvl(:NEW.D_7_1_R_LOCALTEXT, '-1') then HALO.GET_AUDIT_VALUES(p_source_name => 'D_7_1_R_LOCALTEXT', p_page_id => 683, p_value => :NEW.D_7_1_R_LOCALTEXT, p_decode_value => decode_value, p_label => decode_label, p_value_old => :OLD.D_7_1_R_LOCALTEXT, p_interactive_grid => 0, p_decode_value_old => decode_value_old); HALO.GOM_AUDIT_CHAR_ADD(V('APP_USER'), current_timestamp, decode_label , decode_value, :NEW.master_id, record_version, decode_value_old); end if;
            if nvl(:old.d_7_1_r_5_local,
                   '-1') <> nvl(:new.d_7_1_r_5_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_5_LOCAL',
                    p_page_id          => 683,
                    p_value            => :new.d_7_1_r_5_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_7_1_r_5_local,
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

            if nvl(:old.d_7_1_r_locallang,
                   '-1') <> nvl(:new.d_7_1_r_locallang,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_LOCALLANG',
                    p_page_id          => 683,
                    p_value            => :new.d_7_1_r_locallang,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_7_1_r_locallang,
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
            if :old.d_7_1_r_1a is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_1A',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_7_1_r_1a,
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

            if :old.d_7_1_r_1b is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_1B',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_7_1_r_1b,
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

            if :old.d_7_1_r_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_2',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_7_1_r_2,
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

            if :old.d_7_1_r_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_3',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_7_1_r_3,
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

            if :old.d_7_1_r_4 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_4',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_7_1_r_4,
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

            if :old.d_7_1_r_5 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_5',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_7_1_r_5,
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

            if :old.d_7_1_r_6 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_6',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_7_1_r_6,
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

            if :old.seq_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'SEQ_NUM',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.seq_num,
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

            if :old.d_7_1_r_1b_pt_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_1B_PT_CODE',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_7_1_r_1b_pt_code,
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

            if :old.d_7_1_r_1b_hlt_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_1B_HLT_CODE',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_7_1_r_1b_hlt_code,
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

            if :old.d_7_1_r_1b_hlgt_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_1B_HLGT_CODE',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_7_1_r_1b_hlgt_code,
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

            if :old.d_7_1_r_1b_soc_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_1B_SOC_CODE',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_7_1_r_1b_soc_code,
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
            --if :OLD.D_7_1_R_LOCALTEXT is not null then HALO.GET_AUDIT_VALUES(p_source_name => 'D_7_1_R_LOCALTEXT', p_page_id => 683, p_value => null, p_decode_value => decode_value, p_label => decode_label, p_interactive_grid => 0, p_value_old => :OLD.D_7_1_R_LOCALTEXT, p_decode_value_old => decode_value_old); HALO.GOM_AUDIT_CHAR_ADD(V('APP_USER'), current_timestamp, decode_label , '[Deleted]', :OLD.master_id, record_version, decode_value_old); end if;
            if :old.d_7_1_r_5_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_5_LOCAL',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_7_1_r_5_local,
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

            if :old.d_7_1_r_locallang is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_7_1_R_LOCALLANG',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_7_1_r_locallang,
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

alter trigger halodb.trg_gom_e2br3_d_7_1_r_audit enable;

