-- liquibase formatted sql
-- changeset HALODB:1764329864769 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_audit.sql:null:1331f1f938d71f39311487b06e69fbb81fabf042:create

create or replace editionable trigger halodb.trg_mpd_mp_audit after
    insert or update or delete on halodb.mpd_mp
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
            if nvl(:old.mpd_mp_id,
                   '-1') <> nvl(:new.mpd_mp_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MPD_MP_ID',
                    p_page_id          => 200,
                    p_value            => :new.mpd_mp_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mpd_mp_id,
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

            if nvl(:old.invented_name_part,
                   '-1') <> nvl(:new.invented_name_part,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'INVENTED_NAME_PART',
                    p_page_id          => 200,
                    p_value            => :new.invented_name_part,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.invented_name_part,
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

            if nvl(:old.orphan_designation_flag,
                   '-1') <> nvl(:new.orphan_designation_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ORPHAN_DESIGNATION_FLAG',
                    p_page_id          => 200,
                    p_value            => :new.orphan_designation_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.orphan_designation_flag,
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

            if nvl(:old.product_company_name,
                   '-1') <> nvl(:new.product_company_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_COMPANY_NAME',
                    p_page_id          => 200,
                    p_value            => :new.product_company_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.product_company_name,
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

            if nvl(:old.mah_org_id,
                   '-1') <> nvl(:new.mah_org_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MAH_ORG_ID',
                    p_page_id          => 200,
                    p_value            => :new.mah_org_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mah_org_id,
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

            if nvl(:old.halo_code,
                   '-1') <> nvl(:new.halo_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'HALO_CODE',
                    p_page_id          => 200,
                    p_value            => :new.halo_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.halo_code,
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

            if nvl(:old.product_short_name,
                   '-1') <> nvl(:new.product_short_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_SHORT_NAME',
                    p_page_id          => 200,
                    p_value            => :new.product_short_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.product_short_name,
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

            if nvl(:old.scientific_name_part,
                   '-1') <> nvl(:new.scientific_name_part,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SCIENTIFIC_NAME_PART',
                    p_page_id          => 200,
                    p_value            => :new.scientific_name_part,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.scientific_name_part,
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

            if nvl(:old.orphan_indication_type,
                   '-1') <> nvl(:new.orphan_indication_type,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ORPHAN_INDICATION_TYPE',
                    p_page_id          => 200,
                    p_value            => :new.orphan_indication_type,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.orphan_indication_type,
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

            if nvl(:old.effective_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.effective_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'EFFECTIVE_DATE',
                    p_page_id          => 200,
                    p_value            => :new.effective_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.effective_date,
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

            if nvl(:old.product_generic_name,
                   '-1') <> nvl(:new.product_generic_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_GENERIC_NAME',
                    p_page_id          => 200,
                    p_value            => :new.product_generic_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.product_generic_name,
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

            if nvl(:old.sender_local_code,
                   '-1') <> nvl(:new.sender_local_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SENDER_LOCAL_CODE',
                    p_page_id          => 200,
                    p_value            => :new.sender_local_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.sender_local_code,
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

            if nvl(:old.strength_part,
                   '-1') <> nvl(:new.strength_part,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'STRENGTH_PART',
                    p_page_id          => 200,
                    p_value            => :new.strength_part,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.strength_part,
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

            if nvl(:old.orphan_procedure_num,
                   '-1') <> nvl(:new.orphan_procedure_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ORPHAN_PROCEDURE_NUM',
                    p_page_id          => 200,
                    p_value            => :new.orphan_procedure_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.orphan_procedure_num,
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

            if nvl(:old.withdrawn_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.withdrawn_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'WITHDRAWN_DATE',
                    p_page_id          => 200,
                    p_value            => :new.withdrawn_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.withdrawn_date,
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

            if nvl(:old.product_other_name,
                   '-1') <> nvl(:new.product_other_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_OTHER_NAME',
                    p_page_id          => 200,
                    p_value            => :new.product_other_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.product_other_name,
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

            if nvl(:old.product_code,
                   '-1') <> nvl(:new.product_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_CODE',
                    p_page_id          => 200,
                    p_value            => :new.product_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.product_code,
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

            if nvl(:old.pharm_form_part,
                   '-1') <> nvl(:new.pharm_form_part,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PHARM_FORM_PART',
                    p_page_id          => 200,
                    p_value            => :new.pharm_form_part,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.pharm_form_part,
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

            if nvl(:old.orphan_auth_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.orphan_auth_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'ORPHAN_AUTH_DATE',
                    p_page_id          => 200,
                    p_value            => :new.orphan_auth_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.orphan_auth_date,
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

            if nvl(:old.product_type_id,
                   '-1') <> nvl(:new.product_type_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_TYPE_ID',
                    p_page_id          => 200,
                    p_value            => :new.product_type_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.product_type_id,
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

            if nvl(:old.formulation_part,
                   '-1') <> nvl(:new.formulation_part,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'FORMULATION_PART',
                    p_page_id          => 200,
                    p_value            => :new.formulation_part,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.formulation_part,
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

            if nvl(:old.orphan_auth_status,
                   '-1') <> nvl(:new.orphan_auth_status,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ORPHAN_AUTH_STATUS',
                    p_page_id          => 200,
                    p_value            => :new.orphan_auth_status,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.orphan_auth_status,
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

            if nvl(:old.info_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.info_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'INFO_DATE',
                    p_page_id          => 200,
                    p_value            => :new.info_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.info_date,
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

            if nvl(:old.intended_use_part,
                   '-1') <> nvl(:new.intended_use_part,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'INTENDED_USE_PART',
                    p_page_id          => 200,
                    p_value            => :new.intended_use_part,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.intended_use_part,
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

            if nvl(:old.orphan_designation_num,
                   '-1') <> nvl(:new.orphan_designation_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ORPHAN_DESIGNATION_NUM',
                    p_page_id          => 200,
                    p_value            => :new.orphan_designation_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.orphan_designation_num,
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

            if nvl(:old.mpd_st_mfl_id,
                   '-1') <> nvl(:new.mpd_st_mfl_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MPD_ST_MFL_ID',
                    p_page_id          => 200,
                    p_value            => :new.mpd_st_mfl_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mpd_st_mfl_id,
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

            if nvl(:old.target_pop_part,
                   '-1') <> nvl(:new.target_pop_part,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'TARGET_POP_PART',
                    p_page_id          => 200,
                    p_value            => :new.target_pop_part,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.target_pop_part,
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

            if nvl(:old.halo_code_mfl,
                   '-1') <> nvl(:new.halo_code_mfl,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'HALO_CODE_MFL',
                    p_page_id          => 200,
                    p_value            => :new.halo_code_mfl,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.halo_code_mfl,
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

            if nvl(:old.container_pack_part,
                   '-1') <> nvl(:new.container_pack_part,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'CONTAINER_PACK_PART',
                    p_page_id          => 200,
                    p_value            => :new.container_pack_part,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.container_pack_part,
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

            if nvl(:old.device_part,
                   '-1') <> nvl(:new.device_part,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEVICE_PART',
                    p_page_id          => 200,
                    p_value            => :new.device_part,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.device_part,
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

            if nvl(:old.trademark_name_part,
                   '-1') <> nvl(:new.trademark_name_part,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'TRADEMARK_NAME_PART',
                    p_page_id          => 200,
                    p_value            => :new.trademark_name_part,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.trademark_name_part,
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

            if nvl(:old.special_measures,
                   '-1') <> nvl(:new.special_measures,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SPECIAL_MEASURES',
                    p_page_id          => 200,
                    p_value            => :new.special_measures,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.special_measures,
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

            if nvl(:old.time_period_part,
                   '-1') <> nvl(:new.time_period_part,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'TIME_PERIOD_PART',
                    p_page_id          => 200,
                    p_value            => :new.time_period_part,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.time_period_part,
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

            if nvl(:old.paediatric_use_flag,
                   '-1') <> nvl(:new.paediatric_use_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PAEDIATRIC_USE_FLAG',
                    p_page_id          => 200,
                    p_value            => :new.paediatric_use_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.paediatric_use_flag,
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

            if nvl(:old.delimiter_part,
                   '-1') <> nvl(:new.delimiter_part,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DELIMITER_PART',
                    p_page_id          => 200,
                    p_value            => :new.delimiter_part,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.delimiter_part,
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

            if nvl(:old.additional_monitoring,
                   '-1') <> nvl(:new.additional_monitoring,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ADDITIONAL_MONITORING',
                    p_page_id          => 200,
                    p_value            => :new.additional_monitoring,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.additional_monitoring,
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

            if nvl(:old.flavour_part,
                   '-1') <> nvl(:new.flavour_part,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'FLAVOUR_PART',
                    p_page_id          => 200,
                    p_value            => :new.flavour_part,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.flavour_part,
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

            if nvl(:old.country_iso2_code,
                   '-1') <> nvl(:new.country_iso2_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'COUNTRY_ISO2_CODE',
                    p_page_id          => 200,
                    p_value            => :new.country_iso2_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.country_iso2_code,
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

            if nvl(:old.language_code,
                   '-1') <> nvl(:new.language_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'LANGUAGE_CODE',
                    p_page_id          => 200,
                    p_value            => :new.language_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.language_code,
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

            if nvl(:old.mpd_st_source_id,
                   '-1') <> nvl(:new.mpd_st_source_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MPD_ST_SOURCE_ID',
                    p_page_id          => 200,
                    p_value            => :new.mpd_st_source_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mpd_st_source_id,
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

            if nvl(:old.jurisdiction,
                   '-1') <> nvl(:new.jurisdiction,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'JURISDICTION',
                    p_page_id          => 200,
                    p_value            => :new.jurisdiction,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.jurisdiction,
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

            if nvl(:old.comment_product,
                   '-1') <> nvl(:new.comment_product,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'COMMENT_PRODUCT',
                    p_page_id          => 200,
                    p_value            => :new.comment_product,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.comment_product,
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
            record_version := halo.gom_current_record_version(:new.master_id) + 1;
            if :old.mpd_mp_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MPD_MP_ID',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mpd_mp_id,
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

            if :old.invented_name_part is not null then
                halo.get_audit_values(
                    p_source_name      => 'INVENTED_NAME_PART',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.invented_name_part,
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

            if :old.orphan_designation_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'ORPHAN_DESIGNATION_FLAG',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.orphan_designation_flag,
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

            if :old.product_company_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_COMPANY_NAME',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.product_company_name,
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

            if :old.mah_org_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MAH_ORG_ID',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mah_org_id,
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

            if :old.halo_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'HALO_CODE',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.halo_code,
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

            if :old.product_short_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_SHORT_NAME',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.product_short_name,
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

            if :old.scientific_name_part is not null then
                halo.get_audit_values(
                    p_source_name      => 'SCIENTIFIC_NAME_PART',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.scientific_name_part,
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

            if :old.orphan_indication_type is not null then
                halo.get_audit_values(
                    p_source_name      => 'ORPHAN_INDICATION_TYPE',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.orphan_indication_type,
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

            if :old.effective_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'EFFECTIVE_DATE',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.effective_date,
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

            if :old.product_generic_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_GENERIC_NAME',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.product_generic_name,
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

            if :old.sender_local_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'SENDER_LOCAL_CODE',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.sender_local_code,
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

            if :old.strength_part is not null then
                halo.get_audit_values(
                    p_source_name      => 'STRENGTH_PART',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.strength_part,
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

            if :old.orphan_procedure_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'ORPHAN_PROCEDURE_NUM',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.orphan_procedure_num,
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

            if :old.withdrawn_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'WITHDRAWN_DATE',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.withdrawn_date,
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

            if :old.product_other_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_OTHER_NAME',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.product_other_name,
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

            if :old.product_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_CODE',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.product_code,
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

            if :old.pharm_form_part is not null then
                halo.get_audit_values(
                    p_source_name      => 'PHARM_FORM_PART',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.pharm_form_part,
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

            if :old.orphan_auth_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'ORPHAN_AUTH_DATE',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.orphan_auth_date,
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

            if :old.product_type_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'PRODUCT_TYPE_ID',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.product_type_id,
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

            if :old.formulation_part is not null then
                halo.get_audit_values(
                    p_source_name      => 'FORMULATION_PART',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.formulation_part,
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

            if :old.orphan_auth_status is not null then
                halo.get_audit_values(
                    p_source_name      => 'ORPHAN_AUTH_STATUS',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.orphan_auth_status,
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

            if :old.info_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'INFO_DATE',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.info_date,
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

            if :old.intended_use_part is not null then
                halo.get_audit_values(
                    p_source_name      => 'INTENDED_USE_PART',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.intended_use_part,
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

            if :old.orphan_designation_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'ORPHAN_DESIGNATION_NUM',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.orphan_designation_num,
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

            if :old.mpd_st_mfl_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MPD_ST_MFL_ID',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mpd_st_mfl_id,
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

            if :old.target_pop_part is not null then
                halo.get_audit_values(
                    p_source_name      => 'TARGET_POP_PART',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.target_pop_part,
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

            if :old.halo_code_mfl is not null then
                halo.get_audit_values(
                    p_source_name      => 'HALO_CODE_MFL',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.halo_code_mfl,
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

            if :old.container_pack_part is not null then
                halo.get_audit_values(
                    p_source_name      => 'CONTAINER_PACK_PART',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.container_pack_part,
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

            if :old.device_part is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEVICE_PART',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.device_part,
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

            if :old.trademark_name_part is not null then
                halo.get_audit_values(
                    p_source_name      => 'TRADEMARK_NAME_PART',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.trademark_name_part,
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

            if :old.special_measures is not null then
                halo.get_audit_values(
                    p_source_name      => 'SPECIAL_MEASURES',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.special_measures,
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

            if :old.time_period_part is not null then
                halo.get_audit_values(
                    p_source_name      => 'TIME_PERIOD_PART',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.time_period_part,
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

            if :old.paediatric_use_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'PAEDIATRIC_USE_FLAG',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.paediatric_use_flag,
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

            if :old.delimiter_part is not null then
                halo.get_audit_values(
                    p_source_name      => 'DELIMITER_PART',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.delimiter_part,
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

            if :old.additional_monitoring is not null then
                halo.get_audit_values(
                    p_source_name      => 'ADDITIONAL_MONITORING',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.additional_monitoring,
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

            if :old.flavour_part is not null then
                halo.get_audit_values(
                    p_source_name      => 'FLAVOUR_PART',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.flavour_part,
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

            if :old.country_iso2_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'COUNTRY_ISO2_CODE',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.country_iso2_code,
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

            if :old.language_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'LANGUAGE_CODE',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.language_code,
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

            if :old.mpd_st_source_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MPD_ST_SOURCE_ID',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mpd_st_source_id,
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

            if :old.jurisdiction is not null then
                halo.get_audit_values(
                    p_source_name      => 'JURISDICTION',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.jurisdiction,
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

            if :old.comment_product is not null then
                halo.get_audit_values(
                    p_source_name      => 'COMMENT_PRODUCT',
                    p_page_id          => 200,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.comment_product,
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

alter trigger halodb.trg_mpd_mp_audit disable;

