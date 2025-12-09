-- liquibase formatted sql
-- changeset HALODB:1764329776826 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_d_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_d_audit.sql:null:d4daa7083db8b3c00c644a4d15691e8398966c00:create

create or replace editionable trigger halodb.trg_gom_e2br3_d_audit after
    insert or update or delete on halodb.gom_e2br3_d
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
            -- P683
            if nvl(:old.d_1_1_1,
                   '-1') <> nvl(:new.d_1_1_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_1_1_1',
                    p_page_id          => 683,
                    p_value            => :new.d_1_1_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_1_1_1,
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

            if nvl(:old.d_1_1_2,
                   '-1') <> nvl(:new.d_1_1_2,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_1_1_2',
                    p_page_id          => 683,
                    p_value            => :new.d_1_1_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_1_1_2,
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

            if nvl(:old.d_1_1_3,
                   '-1') <> nvl(:new.d_1_1_3,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_1_1_3',
                    p_page_id          => 683,
                    p_value            => :new.d_1_1_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_1_1_3,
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

            if nvl(:old.d_1_1_4,
                   '-1') <> nvl(:new.d_1_1_4,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_1_1_4',
                    p_page_id          => 683,
                    p_value            => :new.d_1_1_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_1_1_4,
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

            if nvl(:old.d_2_2_1a,
                   '-1') <> nvl(:new.d_2_2_1a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_2_2_1A',
                    p_page_id          => 683,
                    p_value            => :new.d_2_2_1a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_2_2_1a,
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

            if nvl(:old.d_2_2_1b,
                   '-1') <> nvl(:new.d_2_2_1b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_2_2_1B',
                    p_page_id          => 683,
                    p_value            => :new.d_2_2_1b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_2_2_1b,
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

            if nvl(:old.d_7_3,
                   '-1') <> nvl(:new.d_7_3,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_7_3',
                    p_page_id          => 683,
                    p_value            => :new.d_7_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_7_3,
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

            if nvl(:old.d_7_2,
                   '-1') <> nvl(:new.d_7_2,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_7_2',
                    p_page_id          => 683,
                    p_value            => :new.d_7_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_7_2,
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

            if nvl(:old.preg_due_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.preg_due_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'PREG_DUE_DATE',
                    p_page_id          => 683,
                    p_value            => :new.preg_due_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.neonate_del_date,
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

            if nvl(:old.preg_num_of_fetus,
                   '-1') <> nvl(:new.preg_num_of_fetus,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PREG_NUM_OF_FETUS',
                    p_page_id          => 683,
                    p_value            => :new.preg_num_of_fetus,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.preg_num_of_fetus,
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
				-- P684
            if nvl(:old.d_1,
                   '-1') <> nvl(:new.d_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_1',
                    p_page_id          => 684,
                    p_value            => :new.d_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_1,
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

            if nvl(:old.d_9_1,
                   '-1') <> nvl(:new.d_9_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_9_1',
                    p_page_id          => 684,
                    p_value            => :new.d_9_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_9_1,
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

            if nvl(:old.d_9_3,
                   '-1') <> nvl(:new.d_9_3,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_9_3',
                    p_page_id          => 684,
                    p_value            => :new.d_9_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_9_3,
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

            if nvl(:old.resultstestsprocedures,
                   '-1') <> nvl(:new.resultstestsprocedures,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'RESULTSTESTSPROCEDURES',
                    p_page_id          => 684,
                    p_value            => :new.resultstestsprocedures,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.resultstestsprocedures,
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

            if nvl(:old.d_2_1,
                   '-1') <> nvl(:new.d_2_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_2_1',
                    p_page_id          => 684,
                    p_value            => :new.d_2_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_2_1,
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

            if nvl(:old.d_2_2a,
                   '-1') <> nvl(:new.d_2_2a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_2_2A',
                    p_page_id          => 684,
                    p_value            => :new.d_2_2a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_2_2a,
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

            if nvl(:old.d_2_2b,
                   '-1') <> nvl(:new.d_2_2b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_2_2B',
                    p_page_id          => 684,
                    p_value            => :new.d_2_2b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_2_2b,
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

            if nvl(:old.d_2_3,
                   '-1') <> nvl(:new.d_2_3,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_2_3',
                    p_page_id          => 684,
                    p_value            => :new.d_2_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_2_3,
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

            if nvl(:old.d_3,
                   '-1') <> nvl(:new.d_3,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_3',
                    p_page_id          => 684,
                    p_value            => :new.d_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_3,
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

            if nvl(:old.d_4,
                   '-1') <> nvl(:new.d_4,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_4',
                    p_page_id          => 684,
                    p_value            => :new.d_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_4,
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

            if nvl(:old.d_5,
                   '-1') <> nvl(:new.d_5,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_5',
                    p_page_id          => 684,
                    p_value            => :new.d_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_5,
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

            if nvl(:old.d_6,
                   '-1') <> nvl(:new.d_6,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_6',
                    p_page_id          => 684,
                    p_value            => :new.d_6,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_6,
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

            if nvl(:old.patientethnicity,
                   '-1') <> nvl(:new.patientethnicity,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PATIENTETHNICITY',
                    p_page_id          => 684,
                    p_value            => :new.patientethnicity,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.patientethnicity,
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

            if nvl(:old.patient_socialsec_number,
                   '-1') <> nvl(:new.patient_socialsec_number,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PATIENT_SOCIALSEC_NUMBER',
                    p_page_id          => 684,
                    p_value            => :new.patient_socialsec_number,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.patient_socialsec_number,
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

            if nvl(:old.dev_number_of_patients,
                   '-1') <> nvl(:new.dev_number_of_patients,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'DEV_NUMBER_OF_PATIENTS',
                    p_page_id          => 684,
                    p_value            => :new.dev_number_of_patients,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.dev_number_of_patients,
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

            if nvl(:old.neonate_del_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.neonate_del_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'NEONATE_DEL_DATE',
                    p_page_id          => 684,
                    p_value            => :new.neonate_del_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.neonate_del_date,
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

            if nvl(:old.patient_id,
                   '-1') <> nvl(:new.patient_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PATIENT_ID',
                    p_page_id          => 684,
                    p_value            => :new.patient_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.patient_id,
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

            if nvl(:old.preg_prospective,
                   '-1') <> nvl(:new.preg_prospective,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PREG_PROSPECTIVE',
                    p_page_id          => 684,
                    p_value            => :new.preg_prospective,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.preg_prospective,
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

            if nvl(:old.randomization_number,
                   '-1') <> nvl(:new.randomization_number,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'RANDOMIZATION_NUMBER',
                    p_page_id          => 684,
                    p_value            => :new.randomization_number,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.randomization_number,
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

            if nvl(:old.is_pregnant,
                   '-1') <> nvl(:new.is_pregnant,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'IS_PREGNANT',
                    p_page_id          => 684,
                    p_value            => :new.is_pregnant,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.is_pregnant,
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

            if nvl(:old.patient_race,
                   '-1') <> nvl(:new.patient_race,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PATIENT_RACE',
                    p_page_id          => 684,
                    p_value            => :new.patient_race,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.patient_race,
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

		-- P685
            if nvl(:old.d_10_1,
                   '-1') <> nvl(:new.d_10_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_10_1',
                    p_page_id          => 685,
                    p_value            => :new.d_10_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_10_1,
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

            if nvl(:old.d_10_2_1,
                   '-1') <> nvl(:new.d_10_2_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_10_2_1',
                    p_page_id          => 685,
                    p_value            => :new.d_10_2_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_10_2_1,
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

            if nvl(:old.d_10_2_2a,
                   '-1') <> nvl(:new.d_10_2_2a,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_10_2_2A',
                    p_page_id          => 685,
                    p_value            => :new.d_10_2_2a,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_10_2_2a,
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

            if nvl(:old.d_10_2_2b,
                   '-1') <> nvl(:new.d_10_2_2b,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_10_2_2B',
                    p_page_id          => 685,
                    p_value            => :new.d_10_2_2b,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_10_2_2b,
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

            if nvl(:old.parentagegroup,
                   '-1') <> nvl(:new.parentagegroup,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PARENTAGEGROUP',
                    p_page_id          => 685,
                    p_value            => :new.parentagegroup,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.parentagegroup,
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

            if nvl(:old.d_10_3,
                   '-1') <> nvl(:new.d_10_3,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_10_3',
                    p_page_id          => 685,
                    p_value            => :new.d_10_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_10_3,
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

            if nvl(:old.d_10_4,
                   '-1') <> nvl(:new.d_10_4,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_10_4',
                    p_page_id          => 685,
                    p_value            => :new.d_10_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_10_4,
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

            if nvl(:old.d_10_5,
                   '-1') <> nvl(:new.d_10_5,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_10_5',
                    p_page_id          => 685,
                    p_value            => :new.d_10_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_10_5,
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

            if nvl(:old.d_10_6,
                   '-1') <> nvl(:new.d_10_6,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_10_6',
                    p_page_id          => 685,
                    p_value            => :new.d_10_6,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_10_6,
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

            if nvl(:old.d_cn_1,
                   '-1') <> nvl(:new.d_cn_1,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_CN_1',
                    p_page_id          => 685,
                    p_value            => :new.d_cn_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_cn_1,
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

            if nvl(:old.d_cn_2,
                   '-1') <> nvl(:new.d_cn_2,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_CN_2',
                    p_page_id          => 685,
                    p_value            => :new.d_cn_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_cn_2,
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

            if nvl(:old.d_cn_3,
                   '-1') <> nvl(:new.d_cn_3,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_CN_3',
                    p_page_id          => 685,
                    p_value            => :new.d_cn_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_cn_3,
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

            if nvl(:old.d_cn_5,
                   '-1') <> nvl(:new.d_cn_5,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_CN_5',
                    p_page_id          => 685,
                    p_value            => :new.d_cn_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_cn_5,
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

            if nvl(:old.parent_socialsec_number,
                   '-1') <> nvl(:new.parent_socialsec_number,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PARENT_SOCIALSEC_NUMBER',
                    p_page_id          => 685,
                    p_value            => :new.parent_socialsec_number,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.parent_socialsec_number,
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

            if nvl(:old.parent_race,
                   '-1') <> nvl(:new.parent_race,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PARENT_RACE',
                    p_page_id          => 685,
                    p_value            => :new.parent_race,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.parent_race,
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

            if nvl(:old.d_10_7_2,
                   '-1') <> nvl(:new.d_10_7_2,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_10_7_2',
                    p_page_id          => 685,
                    p_value            => :new.d_10_7_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_10_7_2,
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
            -- CLOBs are not audited - instead they are revisioned
            -- CHECK PAGE:
            if nvl(:old.patient_company_code,
                   '-1') <> nvl(:new.patient_company_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PATIENT_COMPANY_CODE',
                    p_page_id          => 683,
                    p_value            => :new.patient_company_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.patient_company_code,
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

            if nvl(:old.patient_given_name,
                   '-1') <> nvl(:new.patient_given_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'PATIENT_GIVEN_NAME',
                    p_page_id          => 683,
                    p_value            => :new.patient_given_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.patient_given_name,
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

            if nvl(:old.d_5_other,
                   '-1') <> nvl(:new.d_5_other,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_5_OTHER',
                    p_page_id          => 683,
                    p_value            => :new.d_5_other,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_5_other,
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

            if nvl(:old.d_5_other_local,
                   '-1') <> nvl(:new.d_5_other_local,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'D_5_OTHER_LOCAL',
                    p_page_id          => 683,
                    p_value            => :new.d_5_other_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.d_5_other_local,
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
            -- P683
            if :old.d_2_2_1a is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_2_2_1A',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_2_2_1a,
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

            if :old.d_2_2_1b is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_2_2_1B',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_2_2_1b,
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

            if :old.d_7_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_7_3',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_7_3,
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

            if :old.d_1_1_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_1_1_1',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_1_1_1,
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

            if :old.d_1_1_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_1_1_2',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_1_1_2,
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

            if :old.d_1_1_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_1_1_3',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_1_1_3,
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

            if :old.d_1_1_4 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_1_1_4',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_1_1_4,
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

            if :old.d_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_1',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_1,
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

            if :old.d_7_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_7_2',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_7_2,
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

            if :old.preg_due_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'PREG_DUE_DATE',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.neonate_del_date,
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

            if :old.preg_num_of_fetus is not null then
                halo.get_audit_values(
                    p_source_name      => 'PREG_NUM_OF_FETUS',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.preg_num_of_fetus,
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
            -- P684            
            if :old.d_9_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_9_1',
                    p_page_id          => 684,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_9_1,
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

            if :old.d_9_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_9_3',
                    p_page_id          => 684,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_9_3,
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

            if :old.resultstestsprocedures is not null then
                halo.get_audit_values(
                    p_source_name      => 'RESULTSTESTSPROCEDURES',
                    p_page_id          => 684,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.resultstestsprocedures,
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

            if :old.d_2_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_2_1',
                    p_page_id          => 684,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_2_1,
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

            if :old.d_2_2a is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_2_2A',
                    p_page_id          => 684,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_2_2a,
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

            if :old.d_2_2b is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_2_2B',
                    p_page_id          => 684,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_2_2b,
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

            if :old.d_2_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_2_3',
                    p_page_id          => 684,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_2_3,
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

            if :old.d_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_3',
                    p_page_id          => 684,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_3,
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

            if :old.d_4 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_4',
                    p_page_id          => 684,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_4,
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

            if :old.d_5 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_5',
                    p_page_id          => 684,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_5,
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

            if :old.d_6 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_6',
                    p_page_id          => 684,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_6,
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

            if :old.patientethnicity is not null then
                halo.get_audit_values(
                    p_source_name      => 'PATIENTETHNICITY',
                    p_page_id          => 684,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.patientethnicity,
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

            if :old.patient_socialsec_number is not null then
                halo.get_audit_values(
                    p_source_name      => 'PATIENT_SOCIALSEC_NUMBER',
                    p_page_id          => 684,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.patient_socialsec_number,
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

            if :old.dev_number_of_patients is not null then
                halo.get_audit_values(
                    p_source_name      => 'DEV_NUMBER_OF_PATIENTS',
                    p_page_id          => 684,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.dev_number_of_patients,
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

            if :old.neonate_del_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'NEONATE_DEL_DATE',
                    p_page_id          => 684,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.neonate_del_date,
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

            if :old.patient_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'PATIENT_ID',
                    p_page_id          => 684,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.patient_id,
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

            if :old.preg_prospective is not null then
                halo.get_audit_values(
                    p_source_name      => 'PREG_PROSPECTIVE',
                    p_page_id          => 684,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.preg_prospective,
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

            if :old.randomization_number is not null then
                halo.get_audit_values(
                    p_source_name      => 'RANDOMIZATION_NUMBER',
                    p_page_id          => 684,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.randomization_number,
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

            if :old.is_pregnant is not null then
                halo.get_audit_values(
                    p_source_name      => 'IS_PREGNANT',
                    p_page_id          => 684,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.is_pregnant,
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

            if :old.patient_race is not null then
                halo.get_audit_values(
                    p_source_name      => 'PATIENT_RACE',
                    p_page_id          => 684,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.patient_race,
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

 -- P685
            if :old.d_10_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_10_1',
                    p_page_id          => 685,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_10_1,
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

            if :old.d_10_2_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_10_2_1',
                    p_page_id          => 685,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_10_2_1,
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

            if :old.d_10_2_2a is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_10_2_2A',
                    p_page_id          => 685,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_10_2_2a,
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

            if :old.d_10_2_2b is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_10_2_2B',
                    p_page_id          => 685,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_10_2_2b,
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

            if :old.parentagegroup is not null then
                halo.get_audit_values(
                    p_source_name      => 'PARENTAGEGROUP',
                    p_page_id          => 685,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.parentagegroup,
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

            if :old.d_10_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_10_3',
                    p_page_id          => 685,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_10_3,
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

            if :old.d_10_4 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_10_4',
                    p_page_id          => 685,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_10_4,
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

            if :old.d_10_5 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_10_5',
                    p_page_id          => 685,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_10_5,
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

            if :old.d_10_6 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_10_6',
                    p_page_id          => 685,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_10_6,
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

            if :old.d_cn_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_CN_1',
                    p_page_id          => 685,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_cn_1,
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

            if :old.d_cn_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_CN_2',
                    p_page_id          => 685,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_cn_2,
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

            if :old.d_cn_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_CN_3',
                    p_page_id          => 685,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_cn_3,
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

            if :old.d_cn_5 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_CN_5',
                    p_page_id          => 685,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_cn_5,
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

            if :old.parent_socialsec_number is not null then
                halo.get_audit_values(
                    p_source_name      => 'PARENT_SOCIALSEC_NUMBER',
                    p_page_id          => 685,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.parent_socialsec_number,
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

            if :old.parent_race is not null then
                halo.get_audit_values(
                    p_source_name      => 'PARENT_RACE',
                    p_page_id          => 685,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.parent_race,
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

            if :old.d_10_7_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_10_7_2',
                    p_page_id          => 685,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_10_7_2,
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
            -- CHECK PAGE:
            if :old.patient_company_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'PATIENT_COMPANY_CODE',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.patient_company_code,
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

            if :old.patient_given_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'PATIENT_GIVEN_NAME',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.patient_given_name,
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

            if :old.d_5_other is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_5_OTHER',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_5_other,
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

            if :old.d_5_other_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'D_5_OTHER_LOCAL',
                    p_page_id          => 683,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.d_5_other_local,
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

alter trigger halodb.trg_gom_e2br3_d_audit enable;

