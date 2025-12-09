-- liquibase formatted sql
-- changeset HALODB:1764329867788 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_license_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_license_audit.sql:null:6aea7fc08286061ce2800fcb1d69245ca69d6b89:create

create or replace editionable trigger halodb.trg_mpd_mp_license_audit after
    insert or update or delete on halodb.mpd_mp_license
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
            if nvl(:old.mpd_mp_license_id,
                   '-1') <> nvl(:new.mpd_mp_license_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MPD_MP_LICENSE_ID',
                    p_page_id          => 202,
                    p_value            => :new.mpd_mp_license_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mpd_mp_license_id,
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

            if nvl(:old.trade_name,
                   '-1') <> nvl(:new.trade_name,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'TRADE_NAME',
                    p_page_id          => 202,
                    p_value            => :new.trade_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.trade_name,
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

            if nvl(:old.international_birth_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.international_birth_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'INTERNATIONAL_BIRTH_DATE',
                    p_page_id          => 202,
                    p_value            => :new.international_birth_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.international_birth_date,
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
                    p_page_id          => 202,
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

            if nvl(:old.legal_basis_id,
                   '-1') <> nvl(:new.legal_basis_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'LEGAL_BASIS_ID',
                    p_page_id          => 202,
                    p_value            => :new.legal_basis_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.legal_basis_id,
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

            if nvl(:old.application_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.application_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'APPLICATION_DATE',
                    p_page_id          => 202,
                    p_value            => :new.application_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.application_date,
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
                    p_page_id          => 202,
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

            if nvl(:old.application_num,
                   '-1') <> nvl(:new.application_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'APPLICATION_NUM',
                    p_page_id          => 202,
                    p_value            => :new.application_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.application_num,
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

            if nvl(:old.auth_procedure_id,
                   '-1') <> nvl(:new.auth_procedure_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AUTH_PROCEDURE_ID',
                    p_page_id          => 202,
                    p_value            => :new.auth_procedure_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.auth_procedure_id,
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

            if nvl(:old.auth_procedure_start_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.auth_procedure_start_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'AUTH_PROCEDURE_START_DATE',
                    p_page_id          => 202,
                    p_value            => :new.auth_procedure_start_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.auth_procedure_start_date,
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

            if nvl(:old.auth_num,
                   '-1') <> nvl(:new.auth_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AUTH_NUM',
                    p_page_id          => 202,
                    p_value            => :new.auth_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.auth_num,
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

            if nvl(:old.auth_procedure,
                   '-1') <> nvl(:new.auth_procedure,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AUTH_PROCEDURE',
                    p_page_id          => 202,
                    p_value            => :new.auth_procedure,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.auth_procedure,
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

            if nvl(:old.auth_procedure_end_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.auth_procedure_end_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'AUTH_PROCEDURE_END_DATE',
                    p_page_id          => 202,
                    p_value            => :new.auth_procedure_end_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.auth_procedure_end_date,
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

            if nvl(:old.validity_period_start_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.validity_period_start_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'VALIDITY_PERIOD_START_DATE',
                    p_page_id          => 202,
                    p_value            => :new.validity_period_start_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.validity_period_start_date,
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

            if nvl(:old.application_type_id,
                   '-1') <> nvl(:new.application_type_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'APPLICATION_TYPE_ID',
                    p_page_id          => 202,
                    p_value            => :new.application_type_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.application_type_id,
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

            if nvl(:old.validity_period_end_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.validity_period_end_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'VALIDITY_PERIOD_END_DATE',
                    p_page_id          => 202,
                    p_value            => :new.validity_period_end_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.validity_period_end_date,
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

            if nvl(:old.auth_status_id,
                   '-1') <> nvl(:new.auth_status_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AUTH_STATUS_ID',
                    p_page_id          => 202,
                    p_value            => :new.auth_status_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.auth_status_id,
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

            if nvl(:old.exclusivity_start_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.exclusivity_start_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'EXCLUSIVITY_START_DATE',
                    p_page_id          => 202,
                    p_value            => :new.exclusivity_start_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.exclusivity_start_date,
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

            if nvl(:old.auth_country_code,
                   '-1') <> nvl(:new.auth_country_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AUTH_COUNTRY_CODE',
                    p_page_id          => 202,
                    p_value            => :new.auth_country_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.auth_country_code,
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

            if nvl(:old.exclusivity_end_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.exclusivity_end_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'EXCLUSIVITY_END_DATE',
                    p_page_id          => 202,
                    p_value            => :new.exclusivity_end_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.exclusivity_end_date,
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

            if nvl(:old.auth_jurisdiction,
                   '-1') <> nvl(:new.auth_jurisdiction,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AUTH_JURISDICTION',
                    p_page_id          => 202,
                    p_value            => :new.auth_jurisdiction,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.auth_jurisdiction,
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

            if nvl(:old.auth_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.auth_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'AUTH_DATE',
                    p_page_id          => 202,
                    p_value            => :new.auth_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.auth_date,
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

            if nvl(:old.marketing_status_id,
                   '-1') <> nvl(:new.marketing_status_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MARKETING_STATUS_ID',
                    p_page_id          => 202,
                    p_value            => :new.marketing_status_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.marketing_status_id,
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

            if nvl(:old.first_authorised_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.first_authorised_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'FIRST_AUTHORISED_DATE',
                    p_page_id          => 202,
                    p_value            => :new.first_authorised_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.first_authorised_date,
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

            if nvl(:old.risk_of_supply_shortage_flag,
                   '-1') <> nvl(:new.risk_of_supply_shortage_flag,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'RISK_OF_SUPPLY_SHORTAGE_FLAG',
                    p_page_id          => 202,
                    p_value            => :new.risk_of_supply_shortage_flag,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.risk_of_supply_shortage_flag,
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

            if nvl(:old.marketing_start_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.marketing_start_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'MARKETING_START_DATE',
                    p_page_id          => 202,
                    p_value            => :new.marketing_start_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.marketing_start_date,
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

            if nvl(:old.risk_of_supply_shortage_comments,
                   '-1') <> nvl(:new.risk_of_supply_shortage_comments,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'RISK_OF_SUPPLY_SHORTAGE_COMMENTS',
                    p_page_id          => 202,
                    p_value            => :new.risk_of_supply_shortage_comments,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.risk_of_supply_shortage_comments,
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

            if nvl(:old.marketing_stop_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.marketing_stop_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'MARKETING_STOP_DATE',
                    p_page_id          => 202,
                    p_value            => :new.marketing_stop_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.marketing_stop_date,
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

            if nvl(:old.comment_license,
                   '-1') <> nvl(:new.comment_license,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'COMMENT_LICENSE',
                    p_page_id          => 202,
                    p_value            => :new.comment_license,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.comment_license,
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

            if nvl(:old.withdrawal_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.withdrawal_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'WITHDRAWAL_DATE',
                    p_page_id          => 202,
                    p_value            => :new.withdrawal_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.withdrawal_date,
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
            if :old.mpd_mp_license_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MPD_MP_LICENSE_ID',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mpd_mp_license_id,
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

            if :old.trade_name is not null then
                halo.get_audit_values(
                    p_source_name      => 'TRADE_NAME',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.trade_name,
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

            if :old.international_birth_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'INTERNATIONAL_BIRTH_DATE',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.international_birth_date,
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
                    p_page_id          => 202,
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

            if :old.legal_basis_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'LEGAL_BASIS_ID',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.legal_basis_id,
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

            if :old.application_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'APPLICATION_DATE',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.application_date,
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
                    p_page_id          => 202,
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

            if :old.application_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'APPLICATION_NUM',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.application_num,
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

            if :old.auth_procedure_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'AUTH_PROCEDURE_ID',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.auth_procedure_id,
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

            if :old.auth_procedure_start_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'AUTH_PROCEDURE_START_DATE',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.auth_procedure_start_date,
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

            if :old.auth_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'AUTH_NUM',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.auth_num,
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

            if :old.auth_procedure is not null then
                halo.get_audit_values(
                    p_source_name      => 'AUTH_PROCEDURE',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.auth_procedure,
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

            if :old.auth_procedure_end_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'AUTH_PROCEDURE_END_DATE',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.auth_procedure_end_date,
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

            if :old.validity_period_start_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'VALIDITY_PERIOD_START_DATE',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.validity_period_start_date,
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

            if :old.application_type_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'APPLICATION_TYPE_ID',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.application_type_id,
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

            if :old.validity_period_end_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'VALIDITY_PERIOD_END_DATE',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.validity_period_end_date,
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

            if :old.auth_status_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'AUTH_STATUS_ID',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.auth_status_id,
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

            if :old.exclusivity_start_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'EXCLUSIVITY_START_DATE',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.exclusivity_start_date,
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

            if :old.auth_country_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'AUTH_COUNTRY_CODE',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.auth_country_code,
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

            if :old.exclusivity_end_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'EXCLUSIVITY_END_DATE',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.exclusivity_end_date,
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

            if :old.auth_jurisdiction is not null then
                halo.get_audit_values(
                    p_source_name      => 'AUTH_JURISDICTION',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.auth_jurisdiction,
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

            if :old.auth_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'AUTH_DATE',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.auth_date,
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

            if :old.marketing_status_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MARKETING_STATUS_ID',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.marketing_status_id,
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

            if :old.first_authorised_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'FIRST_AUTHORISED_DATE',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.first_authorised_date,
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

            if :old.risk_of_supply_shortage_flag is not null then
                halo.get_audit_values(
                    p_source_name      => 'RISK_OF_SUPPLY_SHORTAGE_FLAG',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.risk_of_supply_shortage_flag,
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

            if :old.marketing_start_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'MARKETING_START_DATE',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.marketing_start_date,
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

            if :old.risk_of_supply_shortage_comments is not null then
                halo.get_audit_values(
                    p_source_name      => 'RISK_OF_SUPPLY_SHORTAGE_COMMENTS',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.risk_of_supply_shortage_comments,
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

            if :old.marketing_stop_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'MARKETING_STOP_DATE',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.marketing_stop_date,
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

            if :old.comment_license is not null then
                halo.get_audit_values(
                    p_source_name      => 'COMMENT_LICENSE',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.comment_license,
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

            if :old.withdrawal_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'WITHDRAWAL_DATE',
                    p_page_id          => 202,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.withdrawal_date,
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

alter trigger halodb.trg_mpd_mp_license_audit disable;

