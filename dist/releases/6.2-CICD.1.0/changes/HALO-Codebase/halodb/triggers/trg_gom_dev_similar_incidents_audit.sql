-- liquibase formatted sql
-- changeset HALODB:1764329748044 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_dev_similar_incidents_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_dev_similar_incidents_audit.sql:null:058b0260491d78a5d54d38b3c42e465a6e82c60e:create

create or replace editionable trigger halodb.trg_gom_dev_similar_incidents_audit after
    insert or update or delete on halodb.gom_dev_similar_incidents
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
        p_procedurename => 'TRG_GOM_DEV_SIMILAR_INCIDENTS_AUDIT',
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
            if nvl(:old.event_id,
                   -1) <> nvl(:new.event_id,
                              -1) then
                auditing.get_audit_values(
                    p_in_source_name       => 'EVENT_ID',
                    p_in_page_id           => 902,
                    p_in_value             => :new.event_id,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.event_id,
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

            if nvl(:old.other_repg_codes_text,
                   '-1') <> nvl(:new.other_repg_codes_text,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'OTHER_REPG_CODES_TEXT',
                    p_in_page_id           => 902,
                    p_in_value             => :new.other_repg_codes_text,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.other_repg_codes_text,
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

            if nvl(:old.md_codes_choice1_code,
                   '-1') <> nvl(:new.md_codes_choice1_code,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'MD_CODES_CHOICE1_CODE',
                    p_in_page_id           => 902,
                    p_in_value             => :new.md_codes_choice1_code,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.md_codes_choice1_code,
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

            if nvl(:old.md_codes_choice1_term,
                   '-1') <> nvl(:new.md_codes_choice1_term,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'MD_CODES_CHOICE1_TERM',
                    p_in_page_id           => 902,
                    p_in_value             => :new.md_codes_choice1_term,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.md_codes_choice1_term,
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

            if nvl(:old.root_cause_codes_choice1_code,
                   '-1') <> nvl(:new.root_cause_codes_choice1_code,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'ROOT_CAUSE_CODES_CHOICE1_CODE',
                    p_in_page_id           => 902,
                    p_in_value             => :new.root_cause_codes_choice1_code,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.root_cause_codes_choice1_code,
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

            if nvl(:old.root_cause_codes_choice1_term,
                   '-1') <> nvl(:new.root_cause_codes_choice1_term,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'ROOT_CAUSE_CODES_CHOICE1_TERM',
                    p_in_page_id           => 902,
                    p_in_value             => :new.root_cause_codes_choice1_term,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.root_cause_codes_choice1_term,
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

            if nvl(:old.other_in_house_codes,
                   -1) <> nvl(:new.other_in_house_codes,
                              -1) then
                auditing.get_audit_values(
                    p_in_source_name       => 'OTHER_IN_HOUSE_CODES',
                    p_in_page_id           => 902,
                    p_in_value             => :new.other_in_house_codes,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.other_in_house_codes,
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

            if nvl(:old.other_in_house_codes_text,
                   '-1') <> nvl(:new.other_in_house_codes_text,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'OTHER_IN_HOUSE_CODES_TEXT',
                    p_in_page_id           => 902,
                    p_in_value             => :new.other_in_house_codes_text,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.other_in_house_codes_text,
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

            if nvl(:old.other_repg_codes_flag,
                   -1) <> nvl(:new.other_repg_codes_flag,
                              -1) then
                auditing.get_audit_values(
                    p_in_source_name       => 'OTHER_REPG_CODES_FLAG',
                    p_in_page_id           => 902,
                    p_in_value             => :new.other_repg_codes_flag,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.other_repg_codes_flag,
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

            if nvl(:old.similar_variant,
                   '-1') <> nvl(:new.similar_variant,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'SIMILAR_VARIANT',
                    p_in_page_id           => 902,
                    p_in_value             => :new.similar_variant,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.similar_variant,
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

            if nvl(:old.similar_variant_details,
                   '-1') <> nvl(:new.similar_variant_details,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'SIMILAR_VARIANT_DETAILS',
                    p_in_page_id           => 902,
                    p_in_value             => :new.similar_variant_details,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.similar_variant_details,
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

            if nvl(:old.similar_variant_details_local,
                   '-1') <> nvl(:new.similar_variant_details_local,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'SIMILAR_VARIANT_DETAILS_LOCAL',
                    p_in_page_id           => 902,
                    p_in_value             => :new.similar_variant_details_local,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.similar_variant_details_local,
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

            if nvl(:old.number_based_on,
                   '-1') <> nvl(:new.number_based_on,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'NUMBER_BASED_ON',
                    p_in_page_id           => 902,
                    p_in_value             => :new.number_based_on,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.number_based_on,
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

            if nvl(:old.how_were_determined,
                   '-1') <> nvl(:new.how_were_determined,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'HOW_WERE_DETERMINED',
                    p_in_page_id           => 902,
                    p_in_value             => :new.how_were_determined,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.how_were_determined,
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

            if nvl(:old.how_were_determined_local,
                   '-1') <> nvl(:new.how_were_determined_local,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'HOW_WERE_DETERMINED_LOCAL',
                    p_in_page_id           => 902,
                    p_in_value             => :new.how_were_determined_local,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.how_were_determined_local,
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

            if nvl(:old.imdrf_codes_annex_a_flag,
                   -1) <> nvl(:new.imdrf_codes_annex_a_flag,
                              -1) then
                auditing.get_audit_values(
                    p_in_source_name       => 'IMDRF_CODES_ANNEX_A_FLAG',
                    p_in_page_id           => 902,
                    p_in_value             => :new.imdrf_codes_annex_a_flag,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.imdrf_codes_annex_a_flag,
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

            if nvl(:old.imdrf_codes_annex_c_flag,
                   -1) <> nvl(:new.imdrf_codes_annex_c_flag,
                              -1) then
                auditing.get_audit_values(
                    p_in_source_name       => 'IMDRF_CODES_ANNEX_C_FLAG',
                    p_in_page_id           => 902,
                    p_in_value             => :new.imdrf_codes_annex_c_flag,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.imdrf_codes_annex_c_flag,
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
                    p_in_page_id           => 902,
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
            if :old.event_id is not null then
                auditing.get_audit_label(
                    p_source_name      => 'EVENT_ID',
                    p_page_id          => 902,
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

            if :old.other_repg_codes_text is not null then
                auditing.get_audit_label(
                    p_source_name      => 'OTHER_REPG_CODES_TEXT',
                    p_page_id          => 902,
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

            if :old.md_codes_choice1_code is not null then
                auditing.get_audit_label(
                    p_source_name      => 'MD_CODES_CHOICE1_CODE',
                    p_page_id          => 902,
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

            if :old.md_codes_choice1_term is not null then
                auditing.get_audit_label(
                    p_source_name      => 'MD_CODES_CHOICE1_TERM',
                    p_page_id          => 902,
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

            if :old.root_cause_codes_choice1_code is not null then
                auditing.get_audit_label(
                    p_source_name      => 'ROOT_CAUSE_CODES_CHOICE1_CODE',
                    p_page_id          => 902,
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

            if :old.root_cause_codes_choice1_term is not null then
                auditing.get_audit_label(
                    p_source_name      => 'ROOT_CAUSE_CODES_CHOICE1_TERM',
                    p_page_id          => 902,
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

            if :old.other_in_house_codes is not null then
                auditing.get_audit_label(
                    p_source_name      => 'OTHER_IN_HOUSE_CODES',
                    p_page_id          => 902,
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

            if :old.other_in_house_codes_text is not null then
                auditing.get_audit_label(
                    p_source_name      => 'OTHER_IN_HOUSE_CODES_TEXT',
                    p_page_id          => 902,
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

            if :old.other_repg_codes_flag is not null then
                auditing.get_audit_label(
                    p_source_name      => 'OTHER_REPG_CODES_FLAG',
                    p_page_id          => 902,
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

            if :old.similar_variant is not null then
                auditing.get_audit_label(
                    p_source_name      => 'SIMILAR_VARIANT',
                    p_page_id          => 902,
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

            if :old.similar_variant_details is not null then
                auditing.get_audit_label(
                    p_source_name      => 'SIMILAR_VARIANT_DETAILS',
                    p_page_id          => 902,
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

            if :old.similar_variant_details_local is not null then
                auditing.get_audit_label(
                    p_source_name      => 'SIMILAR_VARIANT_DETAILS_LOCAL',
                    p_page_id          => 902,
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

            if :old.number_based_on is not null then
                auditing.get_audit_label(
                    p_source_name      => 'NUMBER_BASED_ON',
                    p_page_id          => 902,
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

            if :old.how_were_determined is not null then
                auditing.get_audit_label(
                    p_source_name      => 'HOW_WERE_DETERMINED',
                    p_page_id          => 902,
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

            if :old.how_were_determined_local is not null then
                auditing.get_audit_label(
                    p_source_name      => 'HOW_WERE_DETERMINED_LOCAL',
                    p_page_id          => 902,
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

            if :old.imdrf_codes_annex_a_flag is not null then
                auditing.get_audit_label(
                    p_source_name      => 'IMDRF_CODES_ANNEX_A_FLAG',
                    p_page_id          => 902,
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

            if :old.imdrf_codes_annex_c_flag is not null then
                auditing.get_audit_label(
                    p_source_name      => 'IMDRF_CODES_ANNEX_C_FLAG',
                    p_page_id          => 902,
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
                    p_page_id          => 902,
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
            p_procedurename => 'TRG_GOM_DEV_SIMILAR_INCIDENTS_AUDIT',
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

alter trigger halodb.trg_gom_dev_similar_incidents_audit enable;

