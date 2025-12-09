-- liquibase formatted sql
-- changeset HALODB:1764329755003 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_c_2_r_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_c_2_r_audit.sql:null:fe21f4a9f6e50c310f896ae5deb6886bca456f29:create

create or replace editionable trigger halodb.trg_gom_e2br3_c_2_r_audit after
    insert or update or delete on halodb.gom_e2br3_c_2_r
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
            if nvl(:old.c_2_r_1_1,
                   -1) <> nvl(:new.c_2_r_1_1,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_1_1',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_1_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_1_1,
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

            if nvl(:old.c_2_r_1_2,
                   -1) <> nvl(:new.c_2_r_1_2,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_1_2',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_1_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_1_2,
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

            if nvl(:old.c_2_r_1_3,
                   -1) <> nvl(:new.c_2_r_1_3,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_1_3',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_1_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_1_3,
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

            if nvl(:old.c_2_r_1_4,
                   -1) <> nvl(:new.c_2_r_1_4,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_1_4',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_1_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_1_4,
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

            if nvl(:old.c_2_r_2_1,
                   -1) <> nvl(:new.c_2_r_2_1,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_1',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_2_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_2_1,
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

            if nvl(:old.c_2_r_2_2,
                   -1) <> nvl(:new.c_2_r_2_2,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_2',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_2_2,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_2_2,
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

            if nvl(:old.c_2_r_2_3,
                   -1) <> nvl(:new.c_2_r_2_3,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_3',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_2_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_2_3,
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

            if nvl(:old.c_2_r_2_4,
                   -1) <> nvl(:new.c_2_r_2_4,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_4',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_2_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_2_4,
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

            if nvl(:old.c_2_r_2_5,
                   -1) <> nvl(:new.c_2_r_2_5,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_5',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_2_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_2_5,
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

            if nvl(:old.c_2_r_2_6,
                   -1) <> nvl(:new.c_2_r_2_6,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_6',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_2_6,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_2_6,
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

            if nvl(:old.c_2_r_2_7,
                   -1) <> nvl(:new.c_2_r_2_7,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_7',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_2_7,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_2_7,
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

            if nvl(:old.c_2_r_3,
                   -1) <> nvl(:new.c_2_r_3,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_3',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_3,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_3,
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

            if nvl(:old.c_2_r_4,
                   -1) <> nvl(:new.c_2_r_4,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_4',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_4,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_4,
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

            if nvl(:old.c_2_r_5,
                   -1) <> nvl(:new.c_2_r_5,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_5',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_5,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_5,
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

            if nvl(:old.reporteremailaddress,
                   -1) <> nvl(:new.reporteremailaddress,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'REPORTEREMAILADDRESS',
                    p_page_id          => 601,
                    p_value            => :new.reporteremailaddress,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.reporteremailaddress,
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

            if nvl(:old.reporter_fax,
                   -1) <> nvl(:new.reporter_fax,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'REPORTER_FAX',
                    p_page_id          => 601,
                    p_value            => :new.reporter_fax,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.reporter_fax,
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

            if nvl(:old.c_2_r_4_kr_1,
                   -1) <> nvl(:new.c_2_r_4_kr_1,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_4_KR_1',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_4_kr_1,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_4_kr_1,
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
                   -1) <> nvl(:new.seq_num,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'SEQ_NUM',
                    p_page_id          => 601,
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

            if nvl(:old.othercontact,
                   -1) <> nvl(:new.othercontact,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'OTHERCONTACT',
                    p_page_id          => 601,
                    p_value            => :new.othercontact,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.othercontact,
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

            if nvl(:old.speciality,
                   -1) <> nvl(:new.speciality,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'SPECIALITY',
                    p_page_id          => 601,
                    p_value            => :new.speciality,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.speciality,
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

            if nvl(:old.organization_number,
                   -1) <> nvl(:new.organization_number,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'ORGANIZATION_NUMBER',
                    p_page_id          => 601,
                    p_value            => :new.organization_number,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.organization_number,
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

            if nvl(:old.intermediary_id,
                   -1) <> nvl(:new.intermediary_id,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'INTERMEDIARY_ID',
                    p_page_id          => 601,
                    p_value            => :new.intermediary_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.intermediary_id,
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

            if nvl(:old.intermediary_type_id,
                   -1) <> nvl(:new.intermediary_type_id,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'INTERMEDIARY_TYPE_ID',
                    p_page_id          => 601,
                    p_value            => :new.intermediary_type_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.intermediary_type_id,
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

            if nvl(:old.is_reporter_contactable_flag,
                   -1) <> nvl(:new.is_reporter_contactable_flag,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'IS_REPORTER_CONTACTABLE_FLAG',
                    p_page_id          => 601,
                    p_value            => :new.is_reporter_contactable_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.is_reporter_contactable_flag,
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

            if nvl(:old.is_correspondence_contact_flag,
                   -1) <> nvl(:new.is_correspondence_contact_flag,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'IS_CORRESPONDENCE_CONTACT_FLAG',
                    p_page_id          => 601,
                    p_value            => :new.is_correspondence_contact_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.is_correspondence_contact_flag,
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

            if nvl(:old.reporter_id,
                   -1) <> nvl(:new.reporter_id,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'REPORTER_ID',
                    p_page_id          => 601,
                    p_value            => :new.reporter_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.reporter_id,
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

            if nvl(:old.report_media,
                   -1) <> nvl(:new.report_media,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'REPORT_MEDIA',
                    p_page_id          => 601,
                    p_value            => :new.report_media,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.report_media,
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

            if nvl(:old.c_2_r_1_1_local,
                   -1) <> nvl(:new.c_2_r_1_1_local,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_1_1_LOCAL',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_1_1_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_1_1_local,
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

            if nvl(:old.c_2_r_1_2_local,
                   -1) <> nvl(:new.c_2_r_1_2_local,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_1_2_LOCAL',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_1_2_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_1_2_local,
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

            if nvl(:old.c_2_r_1_3_local,
                   -1) <> nvl(:new.c_2_r_1_3_local,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_1_3_LOCAL',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_1_3_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_1_3_local,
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

            if nvl(:old.c_2_r_1_4_local,
                   -1) <> nvl(:new.c_2_r_1_4_local,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_1_4_LOCAL',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_1_4_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_1_4_local,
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

            if nvl(:old.c_2_r_2_1_local,
                   -1) <> nvl(:new.c_2_r_2_1_local,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_1_LOCAL',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_2_1_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_2_1_local,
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

            if nvl(:old.c_2_r_2_2_local,
                   -1) <> nvl(:new.c_2_r_2_2_local,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_2_LOCAL',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_2_2_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_2_2_local,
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

            if nvl(:old.c_2_r_2_4_local,
                   -1) <> nvl(:new.c_2_r_2_4_local,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_4_LOCAL',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_2_4_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_2_4_local,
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

            if nvl(:old.c_2_r_2_6_local,
                   -1) <> nvl(:new.c_2_r_2_6_local,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_6_LOCAL',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_2_6_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_2_6_local,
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

            if nvl(:old.c_2_r_2_7_local,
                   -1) <> nvl(:new.c_2_r_2_7_local,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_7_LOCAL',
                    p_page_id          => 601,
                    p_value            => :new.c_2_r_2_7_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.c_2_r_2_7_local,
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

            if nvl(:old.is_reporter_consent_flag,
                   -1) <> nvl(:new.is_reporter_consent_flag,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'IS_REPORTER_CONSENT_FLAG',
                    p_page_id          => 601,
                    p_value            => :new.is_reporter_consent_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.is_reporter_consent_flag,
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

            if nvl(:old.is_reporter_contact_fu_flag,
                   -1) <> nvl(:new.is_reporter_contact_fu_flag,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'IS_REPORTER_CONTACT_FU_FLAG',
                    p_page_id          => 601,
                    p_value            => :new.is_reporter_contact_fu_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.is_reporter_contact_fu_flag,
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

            if nvl(:old.organization_number,
                   -1) <> nvl(:new.organization_number,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'ORGANIZATION_NUMBER',
                    p_page_id          => 601,
                    p_value            => :new.organization_number,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.organization_number,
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

            if nvl(:old.reporteremailaddress_local,
                   -1) <> nvl(:new.reporteremailaddress_local,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'REPORTEREMAILADDRESS_LOCAL',
                    p_page_id          => 601,
                    p_value            => :new.reporteremailaddress_local,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.reporteremailaddress_local,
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

            if nvl(:old.mfr_contacted_flag,
                   -1) <> nvl(:new.mfr_contacted_flag,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'MFR_CONTACTED_FLAG',
                    p_page_id          => 601,
                    p_value            => :new.mfr_contacted_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mfr_contacted_flag,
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

            if nvl(:old.reporter_institution,
                   -1) <> nvl(:new.reporter_institution,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'REPORTER_INSTITUTION',
                    p_page_id          => 601,
                    p_value            => :new.reporter_institution,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.reporter_institution,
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

            if nvl(:old.healthcare_facility_name,
                   -1) <> nvl(:new.healthcare_facility_name,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'HEALTHCARE_FACILITY_NAME',
                    p_page_id          => 601,
                    p_value            => :new.healthcare_facility_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.healthcare_facility_name,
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

            if nvl(:old.status_reporter,
                   -1) <> nvl(:new.status_reporter,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'STATUS_REPORTER',
                    p_page_id          => 601,
                    p_value            => :new.status_reporter,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.status_reporter,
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

            if nvl(:old.other_reporter_type_text,
                   -1) <> nvl(:new.other_reporter_type_text,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'OTHER_REPORTER_TYPE_TEXT',
                    p_page_id          => 601,
                    p_value            => :new.other_reporter_type_text,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.other_reporter_type_text,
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

            if nvl(:old.initr_role,
                   -1) <> nvl(:new.initr_role,
                              -1) then
                halo.get_audit_values(
                    p_source_name      => 'INITR_ROLE',
                    p_page_id          => 601,
                    p_value            => :new.initr_role,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.initr_role,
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
            if :old.c_2_r_1_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_1_1',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_1_1,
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

            if :old.c_2_r_1_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_1_2',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_1_2,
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

            if :old.c_2_r_1_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_1_3',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_1_3,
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

            if :old.c_2_r_1_4 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_1_4',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_1_4,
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

            if :old.c_2_r_2_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_1',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_2_1,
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

            if :old.c_2_r_2_2 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_2',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_2_2,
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

            if :old.c_2_r_2_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_3',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_2_3,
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

            if :old.c_2_r_2_4 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_4',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_2_4,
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

            if :old.c_2_r_2_5 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_5',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_2_5,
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

            if :old.c_2_r_2_6 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_6',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_2_6,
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

            if :old.c_2_r_2_7 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_7',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_2_7,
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

            if :old.c_2_r_3 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_3',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_3,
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

            if :old.c_2_r_4 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_4',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_4,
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

            if :old.c_2_r_5 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_5',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_5,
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

            if :old.reporteremailaddress is not null then
                halo.get_audit_values(
                    p_source_name      => 'REPORTEREMAILADDRESS',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.reporteremailaddress,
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

            if :old.reporter_fax is not null then
                halo.get_audit_values(
                    p_source_name      => 'REPORTER_FAX',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.reporter_fax,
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

            if :old.c_2_r_4_kr_1 is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_4_KR_1',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_4_kr_1,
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
                    p_page_id          => 601,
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

            if :old.othercontact is not null then
                halo.get_audit_values(
                    p_source_name      => 'OTHERCONTACT',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.othercontact,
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

            if :old.speciality is not null then
                halo.get_audit_values(
                    p_source_name      => 'SPECIALITY',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.speciality,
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

            if :old.organization_number is not null then
                halo.get_audit_values(
                    p_source_name      => 'ORGANIZATION_NUMBER',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.organization_number,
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

            if :old.intermediary_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'INTERMEDIARY_ID',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.intermediary_id,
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

            if :old.intermediary_type_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'INTERMEDIARY_TYPE_ID',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.intermediary_type_id,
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

            if :old.is_reporter_contactable_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'IS_REPORTER_CONTACTABLE_FLAG',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.is_reporter_contactable_flag,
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

            if :old.is_correspondence_contact_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'IS_CORRESPONDENCE_CONTACT_FLAG',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.is_correspondence_contact_flag,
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

            if :old.reporter_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'REPORTER_ID',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.reporter_id,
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

            if :old.report_media is not null then
                halo.get_audit_values(
                    p_source_name      => 'REPORT_MEDIA',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.report_media,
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

            if :old.c_2_r_1_1_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_1_1_LOCAL',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_1_1_local,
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

            if :old.c_2_r_1_2_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_1_2_LOCAL',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_1_2_local,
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

            if :old.c_2_r_1_3_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_1_3_LOCAL',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_1_3_local,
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

            if :old.c_2_r_1_4_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_1_4_LOCAL',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_1_4_local,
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

            if :old.c_2_r_2_1_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_1_LOCAL',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_2_1_local,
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

            if :old.c_2_r_2_2_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_2_LOCAL',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_2_2_local,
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

            if :old.c_2_r_2_4_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_4_LOCAL',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_2_4_local,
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

            if :old.c_2_r_2_6_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_6_LOCAL',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_2_6_local,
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

            if :old.c_2_r_2_7_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'C_2_R_2_7_LOCAL',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.c_2_r_2_7_local,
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

            if :old.is_reporter_consent_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'IS_REPORTER_CONSENT_FLAG',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.is_reporter_consent_flag,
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

            if :old.is_reporter_contact_fu_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'IS_REPORTER_CONTACT_FU_FLAG',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.is_reporter_contact_fu_flag,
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

            if :old.organization_number is not null then
                halo.get_audit_values(
                    p_source_name      => 'ORGANIZATION_NUMBER',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.organization_number,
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

            if :old.reporteremailaddress_local is not null then
                halo.get_audit_values(
                    p_source_name      => 'REPORTEREMAILADDRESS_LOCAL',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.reporteremailaddress_local,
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

            if :old.mfr_contacted_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'MFR_CONTACTED_FLAG',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mfr_contacted_flag,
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

            if :old.reporter_institution is not null then
                halo.get_audit_values(
                    p_source_name      => 'REPORTER_INSTITUTION',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.reporter_institution,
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

            if :old.healthcare_facility_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'HEALTHCARE_FACILITY_NAME',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.healthcare_facility_name,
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

            if :old.status_reporter is not null then
                halo.get_audit_values(
                    p_source_name      => 'STATUS_REPORTER',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.status_reporter,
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

            if :old.other_reporter_type_text is not null then
                halo.get_audit_values(
                    p_source_name      => 'OTHER_REPORTER_TYPE_TEXT',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.other_reporter_type_text,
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

            if :old.initr_role is not null then
                halo.get_audit_values(
                    p_source_name      => 'INITR_ROLE',
                    p_page_id          => 601,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.initr_role,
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

alter trigger halodb.trg_gom_e2br3_c_2_r_audit enable;

