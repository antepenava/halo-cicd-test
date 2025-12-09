-- liquibase formatted sql
-- changeset HALODB:1764329766078 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_d_10_8_r_substance_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_d_10_8_r_substance_audit.sql:null:513b5d26ed4c6ff22fd9f206723ee5a8d4a82fa3:create

create or replace editionable trigger halodb.trg_gom_e2br3_d_10_8_r_substance_audit after
    insert or update or delete on halodb.gom_e2br3_d_10_8_r_substance
    for each row
declare
    v_record_version   number;
    v_decode_value     varchar2(4000 char);
    v_decode_value_old varchar2(4000 char);
    v_decode_label     apex_application_page_items.label%type;
    v_l_revision_only  number;
   --v_master_id          NUMBER;
   --v_revision           NUMBER;
begin
    halo.halo_db_logger.write_log(
        p_modulename    => 'AUDITING',
        p_username      => v('APP_USER'),
        p_packagename   => null,
        p_procedurename => 'TRG_GOM_E2BR3_D_10_8_R_SUBSTANCE_AUDIT',
        p_loglevel      => halo.halo_db_logger.k_ll_debug,
        p_text          => 'BEGIN'
    );

    if v('APP_USER') is not null then   -- For ICSR, bypass audit if the update is not made by an end user (i.e. updated via interface)

      -- Check the REVISION-ONLY flag
        select
            count(1)
        into v_l_revision_only
        from
            halo_audit_rev_only
        where
            master_id = :old.master_id;

        if (
            inserting
            and ( v_l_revision_only = 0 )
        )
        or updating then
            v_record_version := auditing.get_current_revision(p_master_id => :new.master_id) + 1;
            if nvl(:old.gom_e2br3_d_10_8_r_id,
                   -1) <> nvl(:new.gom_e2br3_d_10_8_r_id,
                              -1) then
                auditing.get_audit_values(
                    p_in_source_name       => 'GOM_E2BR3_D_10_8_R_ID',
                    p_in_page_id           => 999999999,
                    p_in_value             => :new.gom_e2br3_d_10_8_r_id,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.gom_e2br3_d_10_8_r_id,
                    p_out_decode_value_old => v_decode_value_old
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => v_decode_value,
                    p_master_id       => :new.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if nvl(:old.seq_num,
                   -1) <> nvl(:new.seq_num,
                              -1) then
                auditing.get_audit_values(
                    p_in_source_name       => 'SEQ_NUM',
                    p_in_page_id           => 999999999,
                    p_in_value             => :new.seq_num,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.seq_num,
                    p_out_decode_value_old => v_decode_value_old
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => v_decode_value,
                    p_master_id       => :new.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if nvl(:old.subid,
                   '-1') <> nvl(:new.subid,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'SUBID',
                    p_in_page_id           => 999999999,
                    p_in_value             => :new.subid,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.subid,
                    p_out_decode_value_old => v_decode_value_old
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => v_decode_value,
                    p_master_id       => :new.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if nvl(:old.subid_version,
                   -1) <> nvl(:new.subid_version,
                              -1) then
                auditing.get_audit_values(
                    p_in_source_name       => 'SUBID_VERSION',
                    p_in_page_id           => 999999999,
                    p_in_value             => :new.subid_version,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.subid_version,
                    p_out_decode_value_old => v_decode_value_old
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => v_decode_value,
                    p_master_id       => :new.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if nvl(:old.subid_target_override,
                   '-1') <> nvl(:new.subid_target_override,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'SUBID_TARGET_OVERRIDE',
                    p_in_page_id           => 999999999,
                    p_in_value             => :new.subid_target_override,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.subid_target_override,
                    p_out_decode_value_old => v_decode_value_old
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => v_decode_value,
                    p_master_id       => :new.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if nvl(:old.substance_name,
                   '-1') <> nvl(:new.substance_name,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'SUBSTANCE_NAME',
                    p_in_page_id           => 999999999,
                    p_in_value             => :new.substance_name,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.substance_name,
                    p_out_decode_value_old => v_decode_value_old
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => v_decode_value,
                    p_master_id       => :new.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if nvl(:old.substance_name_local,
                   '-1') <> nvl(:new.substance_name_local,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'SUBSTANCE_NAME_LOCAL',
                    p_in_page_id           => 999999999,
                    p_in_value             => :new.substance_name_local,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.substance_name_local,
                    p_out_decode_value_old => v_decode_value_old
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => v_decode_value,
                    p_master_id       => :new.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if nvl(:old.substance_name_override,
                   '-1') <> nvl(:new.substance_name_override,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'SUBSTANCE_NAME_OVERRIDE',
                    p_in_page_id           => 999999999,
                    p_in_value             => :new.substance_name_override,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.substance_name_override,
                    p_out_decode_value_old => v_decode_value_old
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => v_decode_value,
                    p_master_id       => :new.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if nvl(:old.substance_strength_value,
                   -1) <> nvl(:new.substance_strength_value,
                              -1) then
                auditing.get_audit_values(
                    p_in_source_name       => 'SUBSTANCE_STRENGTH_VALUE',
                    p_in_page_id           => 999999999,
                    p_in_value             => :new.substance_strength_value,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.substance_strength_value,
                    p_out_decode_value_old => v_decode_value_old
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => v_decode_value,
                    p_master_id       => :new.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if nvl(:old.substance_strength_unit,
                   '-1') <> nvl(:new.substance_strength_unit,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'SUBSTANCE_STRENGTH_UNIT',
                    p_in_page_id           => 999999999,
                    p_in_value             => :new.substance_strength_unit,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.substance_strength_unit,
                    p_out_decode_value_old => v_decode_value_old
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => v_decode_value,
                    p_master_id       => :new.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if nvl(:old.whodrug_id,
                   '-1') <> nvl(:new.whodrug_id,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'WHODRUG_ID',
                    p_in_page_id           => 999999999,
                    p_in_value             => :new.whodrug_id,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.whodrug_id,
                    p_out_decode_value_old => v_decode_value_old
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => v_decode_value,
                    p_master_id       => :new.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if nvl(:old.whodrug_version,
                   '-1') <> nvl(:new.whodrug_version,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'WHODRUG_VERSION',
                    p_in_page_id           => 999999999,
                    p_in_value             => :new.whodrug_version,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.whodrug_version,
                    p_out_decode_value_old => v_decode_value_old
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => v_decode_value,
                    p_master_id       => :new.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if nvl(:old.map_icsr_substance_term_id,
                   -1) <> nvl(:new.map_icsr_substance_term_id,
                              -1) then
                auditing.get_audit_values(
                    p_in_source_name       => 'MAP_ICSR_SUBSTANCE_TERM_ID',
                    p_in_page_id           => 999999999,
                    p_in_value             => :new.map_icsr_substance_term_id,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.map_icsr_substance_term_id,
                    p_out_decode_value_old => v_decode_value_old
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => v_decode_value,
                    p_master_id       => :new.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if nvl(:old.migration_substance_term,
                   '-1') <> nvl(:new.migration_substance_term,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'MIGRATION_SUBSTANCE_TERM',
                    p_in_page_id           => 999999999,
                    p_in_value             => :new.migration_substance_term,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.migration_substance_term,
                    p_out_decode_value_old => v_decode_value_old
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => v_decode_value,
                    p_master_id       => :new.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if nvl(:old.migration_substance_type,
                   '-1') <> nvl(:new.migration_substance_type,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'MIGRATION_SUBSTANCE_TYPE',
                    p_in_page_id           => 999999999,
                    p_in_value             => :new.migration_substance_type,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.migration_substance_type,
                    p_out_decode_value_old => v_decode_value_old
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => v_decode_value,
                    p_master_id       => :new.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if nvl(:old.migration_substance_code,
                   '-1') <> nvl(:new.migration_substance_code,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'MIGRATION_SUBSTANCE_CODE',
                    p_in_page_id           => 999999999,
                    p_in_value             => :new.migration_substance_code,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.migration_substance_code,
                    p_out_decode_value_old => v_decode_value_old
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => v_decode_value,
                    p_master_id       => :new.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if nvl(:old.entity_id,
                   -1) <> nvl(:new.entity_id,
                              -1) then
                auditing.get_audit_values(
                    p_in_source_name       => 'ENTITY_ID',
                    p_in_page_id           => 999999999,
                    p_in_value             => :new.entity_id,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.entity_id,
                    p_out_decode_value_old => v_decode_value_old
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => v_decode_value,
                    p_master_id       => :new.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

        elsif deleting then
            v_record_version := auditing.get_current_revision(:old.master_id) + 1;
            if :old.gom_e2br3_d_10_8_r_id is not null then
                auditing.get_audit_label(
                    p_source_name      => 'GOM_E2BR3_D_10_8_R_ID',
                    p_page_id          => 999999999,
                    p_label            => v_decode_label,
                    p_interactive_grid => 0
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => :old.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if :old.seq_num is not null then
                auditing.get_audit_label(
                    p_source_name      => 'SEQ_NUM',
                    p_page_id          => 999999999,
                    p_label            => v_decode_label,
                    p_interactive_grid => 0
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => :old.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if :old.subid is not null then
                auditing.get_audit_label(
                    p_source_name      => 'SUBID',
                    p_page_id          => 999999999,
                    p_label            => v_decode_label,
                    p_interactive_grid => 0
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => :old.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if :old.subid_version is not null then
                auditing.get_audit_label(
                    p_source_name      => 'SUBID_VERSION',
                    p_page_id          => 999999999,
                    p_label            => v_decode_label,
                    p_interactive_grid => 0
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => :old.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if :old.subid_target_override is not null then
                auditing.get_audit_label(
                    p_source_name      => 'SUBID_TARGET_OVERRIDE',
                    p_page_id          => 999999999,
                    p_label            => v_decode_label,
                    p_interactive_grid => 0
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => :old.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if :old.substance_name is not null then
                auditing.get_audit_label(
                    p_source_name      => 'SUBSTANCE_NAME',
                    p_page_id          => 999999999,
                    p_label            => v_decode_label,
                    p_interactive_grid => 0
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => :old.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if :old.substance_name_local is not null then
                auditing.get_audit_label(
                    p_source_name      => 'SUBSTANCE_NAME_LOCAL',
                    p_page_id          => 999999999,
                    p_label            => v_decode_label,
                    p_interactive_grid => 0
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => :old.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if :old.substance_name_override is not null then
                auditing.get_audit_label(
                    p_source_name      => 'SUBSTANCE_NAME_OVERRIDE',
                    p_page_id          => 999999999,
                    p_label            => v_decode_label,
                    p_interactive_grid => 0
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => :old.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if :old.substance_strength_value is not null then
                auditing.get_audit_label(
                    p_source_name      => 'SUBSTANCE_STRENGTH_VALUE',
                    p_page_id          => 999999999,
                    p_label            => v_decode_label,
                    p_interactive_grid => 0
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => :old.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if :old.substance_strength_unit is not null then
                auditing.get_audit_label(
                    p_source_name      => 'SUBSTANCE_STRENGTH_UNIT',
                    p_page_id          => 999999999,
                    p_label            => v_decode_label,
                    p_interactive_grid => 0
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => :old.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if :old.whodrug_id is not null then
                auditing.get_audit_label(
                    p_source_name      => 'WHODRUG_ID',
                    p_page_id          => 999999999,
                    p_label            => v_decode_label,
                    p_interactive_grid => 0
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => :old.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if :old.whodrug_version is not null then
                auditing.get_audit_label(
                    p_source_name      => 'WHODRUG_VERSION',
                    p_page_id          => 999999999,
                    p_label            => v_decode_label,
                    p_interactive_grid => 0
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => :old.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if :old.map_icsr_substance_term_id is not null then
                auditing.get_audit_label(
                    p_source_name      => 'MAP_ICSR_SUBSTANCE_TERM_ID',
                    p_page_id          => 999999999,
                    p_label            => v_decode_label,
                    p_interactive_grid => 0
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => :old.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if :old.migration_substance_term is not null then
                auditing.get_audit_label(
                    p_source_name      => 'MIGRATION_SUBSTANCE_TERM',
                    p_page_id          => 999999999,
                    p_label            => v_decode_label,
                    p_interactive_grid => 0
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => :old.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if :old.migration_substance_type is not null then
                auditing.get_audit_label(
                    p_source_name      => 'MIGRATION_SUBSTANCE_TYPE',
                    p_page_id          => 999999999,
                    p_label            => v_decode_label,
                    p_interactive_grid => 0
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => :old.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if :old.migration_substance_code is not null then
                auditing.get_audit_label(
                    p_source_name      => 'MIGRATION_SUBSTANCE_CODE',
                    p_page_id          => 999999999,
                    p_label            => v_decode_label,
                    p_interactive_grid => 0
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => :old.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

            if :old.entity_id is not null then
                auditing.get_audit_label(
                    p_source_name      => 'ENTITY_ID',
                    p_page_id          => 999999999,
                    p_label            => v_decode_label,
                    p_interactive_grid => 0
                );

                auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => v_decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => :old.master_id,
                    p_revision        => v_record_version,
                    p_audit_value_old => v_decode_value_old
                );

            end if;

        end if;

    end if;

exception
    when others then
        halo.halo_db_logger.write_log(
            p_modulename    => 'AUDITING',
            p_username      => v('APP_USER'),
            p_packagename   => null,
            p_procedurename => 'TRG_GOM_E2BR3_D_10_8_R_SUBSTANCE_AUDIT',
            p_loglevel      => halo.halo_db_logger.k_ll_error,
            p_text          => 'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace()
        );

        raise;
end;
/

alter trigger halodb.trg_gom_e2br3_d_10_8_r_substance_audit enable;

