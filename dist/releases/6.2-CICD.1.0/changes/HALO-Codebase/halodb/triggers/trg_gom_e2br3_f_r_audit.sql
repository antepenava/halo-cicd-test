-- liquibase formatted sql
-- changeset HALODB:1764329780996 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_f_r_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_f_r_audit.sql:null:f69fb6418db1b5b88fe081d0d213ea11677cb3d7:create

create or replace editionable trigger halodb.trg_gom_e2br3_f_r_audit after
    insert or update or delete on halodb.gom_e2br3_f_r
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
            if nvl(:old.f_r_1,
                   '-1') <> nvl(:new.f_r_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'F_R_1',
                    p_page_id          => 672,
                    p_value            => :new.f_r_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.f_r_1,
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

            if nvl(:old.f_r_2_1,
                   '-1') <> nvl(:new.f_r_2_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'F_R_2_1',
                    p_page_id          => 672,
                    p_value            => :new.f_r_2_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.f_r_2_1,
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

            if nvl(:old.f_r_2_2a,
                   '-1') <> nvl(:new.f_r_2_2a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'F_R_2_2A',
                    p_page_id          => 672,
                    p_value            => :new.f_r_2_2a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.f_r_2_2a,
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

            if nvl(:old.f_r_2_2b,
                   '-1') <> nvl(:new.f_r_2_2b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'F_R_2_2B',
                    p_page_id          => 672,
                    p_value            => :new.f_r_2_2b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.f_r_2_2b,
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

            if nvl(:old.f_r_3_1,
                   '-1') <> nvl(:new.f_r_3_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'F_R_3_1',
                    p_page_id          => 672,
                    p_value            => :new.f_r_3_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.f_r_3_1,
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

            if nvl(:old.f_r_3_2,
                   '-1') <> nvl(:new.f_r_3_2,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'F_R_3_2',
                    p_page_id          => 672,
                    p_value            => :new.f_r_3_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.f_r_3_2,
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

            if nvl(:old.f_r_3_3,
                   '-1') <> nvl(:new.f_r_3_3,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'F_R_3_3',
                    p_page_id          => 672,
                    p_value            => :new.f_r_3_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.f_r_3_3,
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

            if nvl(:old.f_r_4,
                   '-1') <> nvl(:new.f_r_4,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'F_R_4',
                    p_page_id          => 672,
                    p_value            => :new.f_r_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.f_r_4,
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

            if nvl(:old.f_r_5,
                   '-1') <> nvl(:new.f_r_5,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'F_R_5',
                    p_page_id          => 672,
                    p_value            => :new.f_r_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.f_r_5,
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

            if nvl(:old.f_r_7,
                   '-1') <> nvl(:new.f_r_7,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'F_R_7',
                    p_page_id          => 672,
                    p_value            => :new.f_r_7,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.f_r_7,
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

            if nvl(:old.f_r_4_unit,
                   '-1') <> nvl(:new.f_r_4_unit,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'F_R_4_UNIT',
                    p_page_id          => 672,
                    p_value            => :new.f_r_4_unit,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.f_r_4_unit,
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

            if nvl(:old.f_r_5_unit,
                   '-1') <> nvl(:new.f_r_5_unit,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'F_R_5_UNIT',
                    p_page_id          => 672,
                    p_value            => :new.f_r_5_unit,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.f_r_5_unit,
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
                    p_page_id          => 672,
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

            if nvl(:old.f_r_2_2b_pt_code,
                   '-1') <> nvl(:new.f_r_2_2b_pt_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'F_R_2_2B_PT_CODE',
                    p_page_id          => 672,
                    p_value            => :new.f_r_2_2b_pt_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.f_r_2_2b_pt_code,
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

            if nvl(:old.f_r_2_2b_hlt_code,
                   '-1') <> nvl(:new.f_r_2_2b_hlt_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'F_R_2_2B_HLT_CODE',
                    p_page_id          => 672,
                    p_value            => :new.f_r_2_2b_hlt_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.f_r_2_2b_hlt_code,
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

            if nvl(:old.f_r_2_2b_hlgt_code,
                   '-1') <> nvl(:new.f_r_2_2b_hlgt_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'F_R_2_2B_HLGT_CODE',
                    p_page_id          => 672,
                    p_value            => :new.f_r_2_2b_hlgt_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.f_r_2_2b_hlgt_code,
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

            if nvl(:old.f_r_2_2b_soc_code,
                   '-1') <> nvl(:new.f_r_2_2b_soc_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'F_R_2_2B_SOC_CODE',
                    p_page_id          => 672,
                    p_value            => :new.f_r_2_2b_soc_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.f_r_2_2b_soc_code,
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

            if nvl(:old.f_r_6,
                   '-1') <> nvl(:new.f_r_6,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'F_R_6',
                    p_page_id          => 672,
                    p_value            => :new.f_r_6,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.f_r_6,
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

            if nvl(:old.f_r_3_4,
                   '-1') <> nvl(:new.f_r_3_4,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'F_R_3_4',
                    p_page_id          => 672,
                    p_value            => :new.f_r_3_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.f_r_3_4,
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

            if nvl(:old.f_r_2_1_local,
                   '-1') <> nvl(:new.f_r_2_1_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'F_R_2_1_LOCAL',
                    p_page_id          => 672,
                    p_value            => :new.f_r_2_1_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.f_r_2_1_local,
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

            if nvl(:old.f_r_6_local,
                   '-1') <> nvl(:new.f_r_6_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'F_R_6_LOCAL',
                    p_page_id          => 672,
                    p_value            => :new.f_r_6_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.f_r_6_local,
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

            if nvl(:old.f_r_3_4_local,
                   '-1') <> nvl(:new.f_r_3_4_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'F_R_3_4_LOCAL',
                    p_page_id          => 672,
                    p_value            => :new.f_r_3_4_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.f_r_3_4_local,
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
            if :old.f_r_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'F_R_1',
                    p_page_id          => 672,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.f_r_1,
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

            if :old.f_r_2_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'F_R_2_1',
                    p_page_id          => 672,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.f_r_2_1,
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

            if :old.f_r_2_2a is not null then
                halo.get_audit_values(
                    p_source_name      => 'F_R_2_2A',
                    p_page_id          => 672,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.f_r_2_2a,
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

            if :old.f_r_2_2b is not null then
                halo.get_audit_values(
                    p_source_name      => 'F_R_2_2B',
                    p_page_id          => 672,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.f_r_2_2b,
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

            if :old.f_r_3_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'F_R_3_1',
                    p_page_id          => 672,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.f_r_3_1,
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

            if :old.f_r_3_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'F_R_3_2',
                    p_page_id          => 672,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.f_r_3_2,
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

            if :old.f_r_3_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'F_R_3_3',
                    p_page_id          => 672,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.f_r_3_3,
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

            if :old.f_r_4 is not null then
                halo.get_audit_values(
                    p_source_name      => 'F_R_4',
                    p_page_id          => 672,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.f_r_4,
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

            if :old.f_r_5 is not null then
                halo.get_audit_values(
                    p_source_name      => 'F_R_5',
                    p_page_id          => 672,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.f_r_5,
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

            if :old.f_r_7 is not null then
                halo.get_audit_values(
                    p_source_name      => 'F_R_7',
                    p_page_id          => 672,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.f_r_7,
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

            if :old.f_r_4_unit is not null then
                halo.get_audit_values(
                    p_source_name      => 'F_R_4_UNIT',
                    p_page_id          => 672,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.f_r_4_unit,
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

            if :old.f_r_5_unit is not null then
                halo.get_audit_values(
                    p_source_name      => 'F_R_5_UNIT',
                    p_page_id          => 672,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.f_r_5_unit,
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
                    p_page_id          => 672,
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

            if :old.f_r_2_2b_pt_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'F_R_2_2B_PT_CODE',
                    p_page_id          => 672,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.f_r_2_2b_pt_code,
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

            if :old.f_r_2_2b_hlt_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'F_R_2_2B_HLT_CODE',
                    p_page_id          => 672,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.f_r_2_2b_hlt_code,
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

            if :old.f_r_2_2b_hlgt_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'F_R_2_2B_HLGT_CODE',
                    p_page_id          => 672,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.f_r_2_2b_hlgt_code,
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

            if :old.f_r_2_2b_soc_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'F_R_2_2B_SOC_CODE',
                    p_page_id          => 672,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.f_r_2_2b_soc_code,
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

            if :old.f_r_6 is not null then
                halo.get_audit_values(
                    p_source_name      => 'F_R_6',
                    p_page_id          => 672,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.f_r_6,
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

            if :old.f_r_3_4 is not null then
                halo.get_audit_values(
                    p_source_name      => 'F_R_3_4',
                    p_page_id          => 672,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.f_r_3_4,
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

            if :old.f_r_2_1_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'F_R_2_1_LOCAL',
                    p_page_id          => 672,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.f_r_2_1_local,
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

            if :old.f_r_6_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'F_R_6_LOCAL',
                    p_page_id          => 672,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.f_r_6_local,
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

            if :old.f_r_3_4_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'F_R_3_4_LOCAL',
                    p_page_id          => 672,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.f_r_3_4_local,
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

alter trigger halodb.trg_gom_e2br3_f_r_audit enable;

