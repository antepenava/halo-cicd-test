-- liquibase formatted sql
-- changeset HALODB:1764329818209 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_safety_topic_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_safety_topic_audit.sql:null:80f4a7118335fbb912fc903bf29d4e809b52b43b:create

create or replace editionable trigger halodb.trg_gom_safety_topic_audit after
    insert or update or delete on halodb.gom_safety_topic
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
        p_procedurename => 'TRG_GOM_SAFETY_TOPIC_AUDIT',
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
            if nvl(:old.topic_id,
                   -1) <> nvl(:new.topic_id,
                              -1) then
                auditing.get_audit_values(
                    p_in_source_name       => 'TOPIC_ID',
                    p_in_page_id           => 341,
                    p_in_value             => :new.topic_id,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.topic_id,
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

            if nvl(:old.safety_topic_name,
                   '-1') <> nvl(:new.safety_topic_name,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'SAFETY_TOPIC_NAME',
                    p_in_page_id           => 341,
                    p_in_value             => :new.safety_topic_name,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.safety_topic_name,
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

            if nvl(:old.incoming_version,
                   -1) <> nvl(:new.incoming_version,
                              -1) then
                auditing.get_audit_values(
                    p_in_source_name       => 'INCOMING_VERSION',
                    p_in_page_id           => 341,
                    p_in_value             => :new.incoming_version,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.incoming_version,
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

            if nvl(:old.gender,
                   '-1') <> nvl(:new.gender,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'GENDER',
                    p_in_page_id           => 341,
                    p_in_value             => :new.gender,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.gender,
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

            if nvl(:old.age_group,
                   '-1') <> nvl(:new.age_group,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'AGE_GROUP',
                    p_in_page_id           => 341,
                    p_in_value             => :new.age_group,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.age_group,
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

            if nvl(:old.age_min,
                   -1) <> nvl(:new.age_min,
                              -1) then
                auditing.get_audit_values(
                    p_in_source_name       => 'AGE_MIN',
                    p_in_page_id           => 341,
                    p_in_value             => :new.age_min,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.age_min,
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

            if nvl(:old.age_max,
                   -1) <> nvl(:new.age_max,
                              -1) then
                auditing.get_audit_values(
                    p_in_source_name       => 'AGE_MAX',
                    p_in_page_id           => 341,
                    p_in_value             => :new.age_max,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.age_max,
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

            if nvl(:old.age_unit,
                   '-1') <> nvl(:new.age_unit,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'AGE_UNIT',
                    p_in_page_id           => 341,
                    p_in_value             => :new.age_unit,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.age_unit,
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

            if nvl(:old.user_soc,
                   '-1') <> nvl(:new.user_soc,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'USER_SOC',
                    p_in_page_id           => 341,
                    p_in_value             => :new.user_soc,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.user_soc,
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

            if nvl(:old.adr_confirmed,
                   -1) <> nvl(:new.adr_confirmed,
                              -1) then
                auditing.get_audit_values(
                    p_in_source_name       => 'ADR_CONFIRMED',
                    p_in_page_id           => 341,
                    p_in_value             => :new.adr_confirmed,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.adr_confirmed,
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

            if nvl(:old.crscomment,
                   '-1') <> nvl(:new.crscomment,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'CRSCOMMENT',
                    p_in_page_id           => 341,
                    p_in_value             => :new.crscomment,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.crscomment,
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

            if nvl(:old.rk_dspp,
                   '-1') <> nvl(:new.rk_dspp,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'RK_DSPP',
                    p_in_page_id           => 341,
                    p_in_value             => :new.rk_dspp,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.rk_dspp,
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

            if nvl(:old.rk_psur,
                   '-1') <> nvl(:new.rk_psur,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'RK_PSUR',
                    p_in_page_id           => 341,
                    p_in_value             => :new.rk_psur,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.rk_psur,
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

            if nvl(:old.rk_rmp,
                   '-1') <> nvl(:new.rk_rmp,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'RK_RMP',
                    p_in_page_id           => 341,
                    p_in_value             => :new.rk_rmp,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.rk_rmp,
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

            if nvl(:old.rk_ib,
                   '-1') <> nvl(:new.rk_ib,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'RK_IB',
                    p_in_page_id           => 341,
                    p_in_value             => :new.rk_ib,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.rk_ib,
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

            if nvl(:old.rk_cds,
                   '-1') <> nvl(:new.rk_cds,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'RK_CDS',
                    p_in_page_id           => 341,
                    p_in_value             => :new.rk_cds,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.rk_cds,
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

            if nvl(:old.rk_umc,
                   '-1') <> nvl(:new.rk_umc,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'RK_UMC',
                    p_in_page_id           => 341,
                    p_in_value             => :new.rk_umc,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.rk_umc,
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

            if nvl(:old.rk_smpc,
                   '-1') <> nvl(:new.rk_smpc,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'RK_SMPC',
                    p_in_page_id           => 341,
                    p_in_value             => :new.rk_smpc,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.rk_smpc,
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

            if nvl(:old.rk_uspi,
                   '-1') <> nvl(:new.rk_uspi,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'RK_USPI',
                    p_in_page_id           => 341,
                    p_in_value             => :new.rk_uspi,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.rk_uspi,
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

            if nvl(:old.rk_dsur,
                   '-1') <> nvl(:new.rk_dsur,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'RK_DSUR',
                    p_in_page_id           => 341,
                    p_in_value             => :new.rk_dsur,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.rk_dsur,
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

            if nvl(:old.rk_mi,
                   '-1') <> nvl(:new.rk_mi,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'RK_MI',
                    p_in_page_id           => 341,
                    p_in_value             => :new.rk_mi,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.rk_mi,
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

            if nvl(:old.rk_os,
                   '-1') <> nvl(:new.rk_os,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'RK_OS',
                    p_in_page_id           => 341,
                    p_in_value             => :new.rk_os,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.rk_os,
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

            if nvl(:old.rk_jppi,
                   '-1') <> nvl(:new.rk_jppi,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'RK_JPPI',
                    p_in_page_id           => 341,
                    p_in_value             => :new.rk_jppi,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.rk_jppi,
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

            if nvl(:old.rk_other1,
                   '-1') <> nvl(:new.rk_other1,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'RK_OTHER1',
                    p_in_page_id           => 341,
                    p_in_value             => :new.rk_other1,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.rk_other1,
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

            if nvl(:old.rk_other2,
                   '-1') <> nvl(:new.rk_other2,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'RK_OTHER2',
                    p_in_page_id           => 341,
                    p_in_value             => :new.rk_other2,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.rk_other2,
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

            if nvl(:old.domain_name,
                   '-1') <> nvl(:new.domain_name,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'DOMAIN_NAME',
                    p_in_page_id           => 341,
                    p_in_value             => :new.domain_name,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.domain_name,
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

            if nvl(:old.additional_instructions,
                   '-1') <> nvl(:new.additional_instructions,
                                '-1') then
                auditing.get_audit_values(
                    p_in_source_name       => 'ADDITIONAL_INSTRUCTIONS',
                    p_in_page_id           => 341,
                    p_in_value             => :new.additional_instructions,
                    p_out_decode_value     => v_decode_value,
                    p_out_label            => v_decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.additional_instructions,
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
                    p_in_page_id           => 341,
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
            if :old.topic_id is not null then
                auditing.get_audit_label(
                    p_source_name      => 'TOPIC_ID',
                    p_page_id          => 341,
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

            if :old.safety_topic_name is not null then
                auditing.get_audit_label(
                    p_source_name      => 'SAFETY_TOPIC_NAME',
                    p_page_id          => 341,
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

            if :old.incoming_version is not null then
                auditing.get_audit_label(
                    p_source_name      => 'INCOMING_VERSION',
                    p_page_id          => 341,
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

            if :old.gender is not null then
                auditing.get_audit_label(
                    p_source_name      => 'GENDER',
                    p_page_id          => 341,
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

            if :old.age_group is not null then
                auditing.get_audit_label(
                    p_source_name      => 'AGE_GROUP',
                    p_page_id          => 341,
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

            if :old.age_min is not null then
                auditing.get_audit_label(
                    p_source_name      => 'AGE_MIN',
                    p_page_id          => 341,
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

            if :old.age_max is not null then
                auditing.get_audit_label(
                    p_source_name      => 'AGE_MAX',
                    p_page_id          => 341,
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

            if :old.age_unit is not null then
                auditing.get_audit_label(
                    p_source_name      => 'AGE_UNIT',
                    p_page_id          => 341,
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

            if :old.user_soc is not null then
                auditing.get_audit_label(
                    p_source_name      => 'USER_SOC',
                    p_page_id          => 341,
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

            if :old.adr_confirmed is not null then
                auditing.get_audit_label(
                    p_source_name      => 'ADR_CONFIRMED',
                    p_page_id          => 341,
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

            if :old.crscomment is not null then
                auditing.get_audit_label(
                    p_source_name      => 'CRSCOMMENT',
                    p_page_id          => 341,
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

            if :old.rk_dspp is not null then
                auditing.get_audit_label(
                    p_source_name      => 'RK_DSPP',
                    p_page_id          => 341,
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

            if :old.rk_psur is not null then
                auditing.get_audit_label(
                    p_source_name      => 'RK_PSUR',
                    p_page_id          => 341,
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

            if :old.rk_rmp is not null then
                auditing.get_audit_label(
                    p_source_name      => 'RK_RMP',
                    p_page_id          => 341,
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

            if :old.rk_ib is not null then
                auditing.get_audit_label(
                    p_source_name      => 'RK_IB',
                    p_page_id          => 341,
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

            if :old.rk_cds is not null then
                auditing.get_audit_label(
                    p_source_name      => 'RK_CDS',
                    p_page_id          => 341,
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

            if :old.rk_umc is not null then
                auditing.get_audit_label(
                    p_source_name      => 'RK_UMC',
                    p_page_id          => 341,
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

            if :old.rk_smpc is not null then
                auditing.get_audit_label(
                    p_source_name      => 'RK_SMPC',
                    p_page_id          => 341,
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

            if :old.rk_uspi is not null then
                auditing.get_audit_label(
                    p_source_name      => 'RK_USPI',
                    p_page_id          => 341,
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

            if :old.rk_dsur is not null then
                auditing.get_audit_label(
                    p_source_name      => 'RK_DSUR',
                    p_page_id          => 341,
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

            if :old.rk_mi is not null then
                auditing.get_audit_label(
                    p_source_name      => 'RK_MI',
                    p_page_id          => 341,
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

            if :old.rk_os is not null then
                auditing.get_audit_label(
                    p_source_name      => 'RK_OS',
                    p_page_id          => 341,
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

            if :old.rk_jppi is not null then
                auditing.get_audit_label(
                    p_source_name      => 'RK_JPPI',
                    p_page_id          => 341,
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

            if :old.rk_other1 is not null then
                auditing.get_audit_label(
                    p_source_name      => 'RK_OTHER1',
                    p_page_id          => 341,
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

            if :old.rk_other2 is not null then
                auditing.get_audit_label(
                    p_source_name      => 'RK_OTHER2',
                    p_page_id          => 341,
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

            if :old.domain_name is not null then
                auditing.get_audit_label(
                    p_source_name      => 'DOMAIN_NAME',
                    p_page_id          => 341,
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

            if :old.additional_instructions is not null then
                auditing.get_audit_label(
                    p_source_name      => 'ADDITIONAL_INSTRUCTIONS',
                    p_page_id          => 341,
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
                    p_page_id          => 341,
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
            p_procedurename => 'TRG_GOM_SAFETY_TOPIC_AUDIT',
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

alter trigger halodb.trg_gom_safety_topic_audit enable;

