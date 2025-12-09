-- liquibase formatted sql
-- changeset HALODB:1764329791083 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_g_k_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_g_k_audit.sql:null:c1fd9403d5ec842158dafb993b23ad1519def421:create

create or replace editionable trigger halodb.trg_gom_e2br3_g_k_audit after
    insert or update or delete on halodb.gom_e2br3_g_k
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
            if nvl(:old.g_k_1,
                   '-1') <> nvl(:new.g_k_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_1',
                    p_page_id          => 640,
                    p_value            => :new.g_k_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_1,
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

            if nvl(:old.g_k_2_2,
                   '-1') <> nvl(:new.g_k_2_2,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_2',
                    p_page_id          => 640,
                    p_value            => :new.g_k_2_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_2,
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

            if nvl(:old.g_k_2_4,
                   '-1') <> nvl(:new.g_k_2_4,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_4',
                    p_page_id          => 640,
                    p_value            => :new.g_k_2_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_4,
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

            if nvl(:old.g_k_2_5,
                   '-1') <> nvl(:new.g_k_2_5,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_5',
                    p_page_id          => 640,
                    p_value            => :new.g_k_2_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_5,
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

            if nvl(:old.g_k_3_1,
                   '-1') <> nvl(:new.g_k_3_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_3_1',
                    p_page_id          => 640,
                    p_value            => :new.g_k_3_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_3_1,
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

            if nvl(:old.g_k_3_3,
                   '-1') <> nvl(:new.g_k_3_3,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_3_3',
                    p_page_id          => 640,
                    p_value            => :new.g_k_3_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_3_3,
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

            if nvl(:old.g_k_5a,
                   '-1') <> nvl(:new.g_k_5a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_5A',
                    p_page_id          => 640,
                    p_value            => :new.g_k_5a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_5a,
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

            if nvl(:old.g_k_5b,
                   '-1') <> nvl(:new.g_k_5b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_5B',
                    p_page_id          => 640,
                    p_value            => :new.g_k_5b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_5b,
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

            if nvl(:old.g_k_6a,
                   '-1') <> nvl(:new.g_k_6a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_6A',
                    p_page_id          => 640,
                    p_value            => :new.g_k_6a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_6a,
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

            if nvl(:old.g_k_6b,
                   '-1') <> nvl(:new.g_k_6b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_6B',
                    p_page_id          => 640,
                    p_value            => :new.g_k_6b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_6b,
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

            if nvl(:old.g_k_8,
                   '-1') <> nvl(:new.g_k_8,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_8',
                    p_page_id          => 640,
                    p_value            => :new.g_k_8,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_8,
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

            if nvl(:old.g_k_3_2,
                   '-1') <> nvl(:new.g_k_3_2,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_3_2',
                    p_page_id          => 640,
                    p_value            => :new.g_k_3_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_3_2,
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

            if nvl(:old.g_k_2_1_1a,
                   '-1') <> nvl(:new.g_k_2_1_1a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_1_1A',
                    p_page_id          => 640,
                    p_value            => :new.g_k_2_1_1a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_1_1a,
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

            if nvl(:old.g_k_2_1_2b,
                   '-1') <> nvl(:new.g_k_2_1_2b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_1_2B',
                    p_page_id          => 640,
                    p_value            => :new.g_k_2_1_2b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_1_2b,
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

            if nvl(:old.g_k_2_1_2a,
                   '-1') <> nvl(:new.g_k_2_1_2a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_1_2A',
                    p_page_id          => 640,
                    p_value            => :new.g_k_2_1_2a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_1_2a,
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

            if nvl(:old.g_k_2_1_1b,
                   '-1') <> nvl(:new.g_k_2_1_1b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_1_1B',
                    p_page_id          => 640,
                    p_value            => :new.g_k_2_1_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_1_1b,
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

            if nvl(:old.product_type,
                   '-1') <> nvl(:new.product_type,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_TYPE',
                    p_page_id          => 640,
                    p_value            => :new.product_type,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.product_type,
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

            if nvl(:old.unique_safety_db_product_id,
                   '-1') <> nvl(:new.unique_safety_db_product_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'UNIQUE_SAFETY_DB_PRODUCT_ID',
                    p_page_id          => 640,
                    p_value            => :new.unique_safety_db_product_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.unique_safety_db_product_id,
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

            if nvl(:old.uuid,
                   '-1') <> nvl(:new.uuid,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'UUID',
                    p_page_id          => 640,
                    p_value            => :new.uuid,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.uuid,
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

            if nvl(:old.whodrug_id,
                   '-1') <> nvl(:new.whodrug_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'WHODRUG_ID',
                    p_page_id          => 640,
                    p_value            => :new.whodrug_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.whodrug_id,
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

            if nvl(:old.g_k_2_1_kr_1a,
                   '-1') <> nvl(:new.g_k_2_1_kr_1a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_1_KR_1A',
                    p_page_id          => 640,
                    p_value            => :new.g_k_2_1_kr_1a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_1_kr_1a,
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

            if nvl(:old.g_k_2_1_kr_1b,
                   '-1') <> nvl(:new.g_k_2_1_kr_1b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_1_KR_1B',
                    p_page_id          => 640,
                    p_value            => :new.g_k_2_1_kr_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_1_kr_1b,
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

            if nvl(:old.whodrug_version,
                   '-1') <> nvl(:new.whodrug_version,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'WHODRUG_VERSION',
                    p_page_id          => 640,
                    p_value            => :new.whodrug_version,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.whodrug_version,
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

            if nvl(:old.acute_flag,
                   '-1') <> nvl(:new.acute_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ACUTE_FLAG',
                    p_page_id          => 640,
                    p_value            => :new.acute_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.acute_flag,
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

            if nvl(:old.bioavailability_flag,
                   '-1') <> nvl(:new.bioavailability_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'BIOAVAILABILITY_FLAG',
                    p_page_id          => 640,
                    p_value            => :new.bioavailability_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.bioavailability_flag,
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

            if nvl(:old.black_triangle_flag,
                   '-1') <> nvl(:new.black_triangle_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'BLACK_TRIANGLE_FLAG',
                    p_page_id          => 640,
                    p_value            => :new.black_triangle_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.black_triangle_flag,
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

            if nvl(:old.bt_assessor_flag,
                   '-1') <> nvl(:new.bt_assessor_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'BT_ASSESSOR_FLAG',
                    p_page_id          => 640,
                    p_value            => :new.bt_assessor_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.bt_assessor_flag,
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

            if nvl(:old.controlled_release_flag,
                   '-1') <> nvl(:new.controlled_release_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'CONTROLLED_RELEASE_FLAG',
                    p_page_id          => 640,
                    p_value            => :new.controlled_release_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.controlled_release_flag,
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

            if nvl(:old.drug_name_override,
                   '-1') <> nvl(:new.drug_name_override,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DRUG_NAME_OVERRIDE',
                    p_page_id          => 640,
                    p_value            => :new.drug_name_override,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.drug_name_override,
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

            if nvl(:old.mpid_target_override,
                   '-1') <> nvl(:new.mpid_target_override,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MPID_TARGET_OVERRIDE',
                    p_page_id          => 640,
                    p_value            => :new.mpid_target_override,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mpid_target_override,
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

            if nvl(:old.phpid_target_override,
                   '-1') <> nvl(:new.phpid_target_override,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PHPID_TARGET_OVERRIDE',
                    p_page_id          => 640,
                    p_value            => :new.phpid_target_override,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.phpid_target_override,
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

            if nvl(:old.map_reported_term_id,
                   '-1') <> nvl(:new.map_reported_term_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MAP_REPORTED_TERM_ID',
                    p_page_id          => 640,
                    p_value            => :new.map_reported_term_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.map_reported_term_id,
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

            if nvl(:old.blinded_derived_flag,
                   '-1') <> nvl(:new.blinded_derived_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'BLINDED_DERIVED_FLAG',
                    p_page_id          => 640,
                    p_value            => :new.blinded_derived_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.blinded_derived_flag,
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
                    p_page_id          => 640,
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

            if nvl(:old.drugsource,
                   '-1') <> nvl(:new.drugsource,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DRUGSOURCE',
                    p_page_id          => 640,
                    p_value            => :new.drugsource,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.drugsource,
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

            if nvl(:old.drugsourcetext,
                   '-1') <> nvl(:new.drugsourcetext,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DRUGSOURCETEXT',
                    p_page_id          => 640,
                    p_value            => :new.drugsourcetext,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.drugsourcetext,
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

            if nvl(:old.migration_drug_type,
                   '-1') <> nvl(:new.migration_drug_type,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_DRUG_TYPE',
                    p_page_id          => 640,
                    p_value            => :new.migration_drug_type,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.migration_drug_type,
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

            if nvl(:old.formulation_freetext,
                   '-1') <> nvl(:new.formulation_freetext,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'FORMULATION_FREETEXT',
                    p_page_id          => 640,
                    p_value            => :new.formulation_freetext,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.formulation_freetext,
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

            if nvl(:old.formulation_freetext_local,
                   '-1') <> nvl(:new.formulation_freetext_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'FORMULATION_FREETEXT_LOCAL',
                    p_page_id          => 640,
                    p_value            => :new.formulation_freetext_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.formulation_freetext_local,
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

            if nvl(:old.g_k_11,
                   '-1') <> nvl(:new.g_k_11,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_11',
                    p_page_id          => 640,
                    p_value            => :new.g_k_11,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_11,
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

            if nvl(:old.migration_drug_term,
                   '-1') <> nvl(:new.migration_drug_term,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_DRUG_TERM',
                    p_page_id          => 640,
                    p_value            => :new.migration_drug_term,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.migration_drug_term,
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

            if nvl(:old.scientific_code,
                   '-1') <> nvl(:new.scientific_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SCIENTIFIC_CODE',
                    p_page_id          => 640,
                    p_value            => :new.scientific_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.scientific_code,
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

            if nvl(:old.migration_drug_code,
                   '-1') <> nvl(:new.migration_drug_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_DRUG_CODE',
                    p_page_id          => 640,
                    p_value            => :new.migration_drug_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.migration_drug_code,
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

            if nvl(:old.g_k_cn_1,
                   '-1') <> nvl(:new.g_k_cn_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_CN_1',
                    p_page_id          => 640,
                    p_value            => :new.g_k_cn_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_cn_1,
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

            if nvl(:old.g_k_cn_2,
                   '-1') <> nvl(:new.g_k_cn_2,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_CN_2',
                    p_page_id          => 640,
                    p_value            => :new.g_k_cn_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_cn_2,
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

            if nvl(:old.g_k_cn_3,
                   '-1') <> nvl(:new.g_k_cn_3,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_CN_3',
                    p_page_id          => 640,
                    p_value            => :new.g_k_cn_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_cn_3,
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

            if nvl(:old.g_k_cn_4,
                   '-1') <> nvl(:new.g_k_cn_4,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_CN_4',
                    p_page_id          => 640,
                    p_value            => :new.g_k_cn_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_cn_4,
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

            if nvl(:old.sort_order,
                   '-1') <> nvl(:new.sort_order,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SORT_ORDER',
                    p_page_id          => 640,
                    p_value            => :new.sort_order,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.sort_order,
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

            if nvl(:old.g_k_2_2_cn,
                   '-1') <> nvl(:new.g_k_2_2_cn,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_2_CN',
                    p_page_id          => 640,
                    p_value            => :new.g_k_2_2_cn,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_2_cn,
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

            if nvl(:old.g_k_2_2_eu_1_invented_name,
                   '-1') <> nvl(:new.g_k_2_2_eu_1_invented_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_2_EU_1_INVENTED_NAME',
                    p_page_id          => 640,
                    p_value            => :new.g_k_2_2_eu_1_invented_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_2_eu_1_invented_name,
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

            if nvl(:old.g_k_2_2_eu_2_scientific_name,
                   '-1') <> nvl(:new.g_k_2_2_eu_2_scientific_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_2_EU_2_SCIENTIFIC_NAME',
                    p_page_id          => 640,
                    p_value            => :new.g_k_2_2_eu_2_scientific_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_2_eu_2_scientific_name,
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

            if nvl(:old.g_k_2_2_eu_3_trademark_name,
                   '-1') <> nvl(:new.g_k_2_2_eu_3_trademark_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_2_EU_3_TRADEMARK_NAME',
                    p_page_id          => 640,
                    p_value            => :new.g_k_2_2_eu_3_trademark_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_2_eu_3_trademark_name,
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

            if nvl(:old.g_k_2_2_eu_4_strength_name,
                   '-1') <> nvl(:new.g_k_2_2_eu_4_strength_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_2_EU_4_STRENGTH_NAME',
                    p_page_id          => 640,
                    p_value            => :new.g_k_2_2_eu_4_strength_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_2_eu_4_strength_name,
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

            if nvl(:old.g_k_2_2_eu_5_form_name,
                   '-1') <> nvl(:new.g_k_2_2_eu_5_form_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_2_EU_5_FORM_NAME',
                    p_page_id          => 640,
                    p_value            => :new.g_k_2_2_eu_5_form_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_2_eu_5_form_name,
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

            if nvl(:old.g_k_2_2_local,
                   '-1') <> nvl(:new.g_k_2_2_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_2_LOCAL',
                    p_page_id          => 640,
                    p_value            => :new.g_k_2_2_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_2_2_local,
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

            if nvl(:old.g_k_3_3_local,
                   '-1') <> nvl(:new.g_k_3_3_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_3_3_LOCAL',
                    p_page_id          => 640,
                    p_value            => :new.g_k_3_3_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_3_3_local,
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

            if nvl(:old.drugsourcetext_local,
                   '-1') <> nvl(:new.drugsourcetext_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DRUGSOURCETEXT_LOCAL',
                    p_page_id          => 640,
                    p_value            => :new.drugsourcetext_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.drugsourcetext_local,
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

            if nvl(:old.g_k_11_local,
                   '-1') <> nvl(:new.g_k_11_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'G_K_11_LOCAL',
                    p_page_id          => 640,
                    p_value            => :new.g_k_11_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.g_k_11_local,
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
            if :old.g_k_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_1',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_1,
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

            if :old.g_k_2_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_2',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_2,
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

            if :old.g_k_2_4 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_4',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_4,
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

            if :old.g_k_2_5 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_5',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_5,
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

            if :old.g_k_3_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_3_1',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_3_1,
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

            if :old.g_k_3_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_3_3',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_3_3,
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

            if :old.g_k_5a is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_5A',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_5a,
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

            if :old.g_k_5b is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_5B',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_5b,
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

            if :old.g_k_6a is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_6A',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_6a,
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

            if :old.g_k_6b is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_6B',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_6b,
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

            if :old.g_k_8 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_8',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_8,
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

            if :old.g_k_3_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_3_2',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_3_2,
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

            if :old.g_k_2_1_1a is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_1_1A',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_1_1a,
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

            if :old.g_k_2_1_2b is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_1_2B',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_1_2b,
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

            if :old.g_k_2_1_2a is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_1_2A',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_1_2a,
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

            if :old.g_k_2_1_1b is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_1_1B',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_1_1b,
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

            if :old.product_type is not null then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_TYPE',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.product_type,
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

            if :old.unique_safety_db_product_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'UNIQUE_SAFETY_DB_PRODUCT_ID',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.unique_safety_db_product_id,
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

            if :old.uuid is not null then
                halo.get_audit_values(
                    p_source_name      => 'UUID',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.uuid,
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

            if :old.whodrug_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'WHODRUG_ID',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.whodrug_id,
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

            if :old.g_k_2_1_kr_1a is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_1_KR_1A',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_1_kr_1a,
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

            if :old.g_k_2_1_kr_1b is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_1_KR_1B',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_1_kr_1b,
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

            if :old.whodrug_version is not null then
                halo.get_audit_values(
                    p_source_name      => 'WHODRUG_VERSION',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.whodrug_version,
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

            if :old.acute_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'ACUTE_FLAG',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.acute_flag,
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

            if :old.bioavailability_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'BIOAVAILABILITY_FLAG',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.bioavailability_flag,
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

            if :old.black_triangle_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'BLACK_TRIANGLE_FLAG',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.black_triangle_flag,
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

            if :old.bt_assessor_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'BT_ASSESSOR_FLAG',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.bt_assessor_flag,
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

            if :old.controlled_release_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'CONTROLLED_RELEASE_FLAG',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.controlled_release_flag,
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

            if :old.drug_name_override is not null then
                halo.get_audit_values(
                    p_source_name      => 'DRUG_NAME_OVERRIDE',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.drug_name_override,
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

            if :old.mpid_target_override is not null then
                halo.get_audit_values(
                    p_source_name      => 'MPID_TARGET_OVERRIDE',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mpid_target_override,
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

            if :old.phpid_target_override is not null then
                halo.get_audit_values(
                    p_source_name      => 'PHPID_TARGET_OVERRIDE',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.phpid_target_override,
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

            if :old.map_reported_term_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MAP_REPORTED_TERM_ID',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.map_reported_term_id,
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

            if :old.blinded_derived_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'BLINDED_DERIVED_FLAG',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.blinded_derived_flag,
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
                    p_page_id          => 640,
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

            if :old.drugsource is not null then
                halo.get_audit_values(
                    p_source_name      => 'DRUGSOURCE',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.drugsource,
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

            if :old.drugsourcetext is not null then
                halo.get_audit_values(
                    p_source_name      => 'DRUGSOURCETEXT',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.drugsourcetext,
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

            if :old.migration_drug_type is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_DRUG_TYPE',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.migration_drug_type,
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

            if :old.formulation_freetext is not null then
                halo.get_audit_values(
                    p_source_name      => 'FORMULATION_FREETEXT',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.formulation_freetext,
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

            if :old.formulation_freetext_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'FORMULATION_FREETEXT_LOCAL',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.formulation_freetext_local,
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

            if :old.g_k_11 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_11',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_11,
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

            if :old.migration_drug_term is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_DRUG_TERM',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.migration_drug_term,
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

            if :old.scientific_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'SCIENTIFIC_CODE',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.scientific_code,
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

            if :old.migration_drug_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIGRATION_DRUG_CODE',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.migration_drug_code,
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

            if :old.g_k_cn_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_CN_1',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_cn_1,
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

            if :old.g_k_cn_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_CN_2',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_cn_2,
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

            if :old.g_k_cn_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_CN_3',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_cn_3,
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

            if :old.g_k_cn_4 is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_CN_4',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_cn_4,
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

            if :old.sort_order is not null then
                halo.get_audit_values(
                    p_source_name      => 'SORT_ORDER',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.sort_order,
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

            if :old.g_k_2_2_cn is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_2_CN',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_2_cn,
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

            if :old.g_k_2_2_eu_1_invented_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_2_EU_1_INVENTED_NAME',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_2_eu_1_invented_name,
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

            if :old.g_k_2_2_eu_2_scientific_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_2_EU_2_SCIENTIFIC_NAME',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_2_eu_2_scientific_name,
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

            if :old.g_k_2_2_eu_3_trademark_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_2_EU_3_TRADEMARK_NAME',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_2_eu_3_trademark_name,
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

            if :old.g_k_2_2_eu_4_strength_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_2_EU_4_STRENGTH_NAME',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_2_eu_4_strength_name,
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

            if :old.g_k_2_2_eu_5_form_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_2_EU_5_FORM_NAME',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_2_eu_5_form_name,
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

            if :old.g_k_2_2_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_2_2_LOCAL',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_2_2_local,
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

            if :old.g_k_3_3_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_3_3_LOCAL',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_3_3_local,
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

            if :old.drugsourcetext_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'DRUGSOURCETEXT_LOCAL',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.drugsourcetext_local,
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

            if :old.g_k_11_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'G_K_11_LOCAL',
                    p_page_id          => 640,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.g_k_11_local,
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

alter trigger halodb.trg_gom_e2br3_g_k_audit enable;

