-- liquibase formatted sql
-- changeset HALODB:1764329739373 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_agreements_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_agreements_audit.sql:null:be7373486fce493c3872f8b9d42c288c2e5fddd4:create

create or replace editionable trigger halodb.trg_gom_agreements_audit after
    insert or update or delete on halodb.gom_agreements
    for each row
declare
    record_version   number;
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
    l_revision_only  number;
begin
    if v('APP_USER') is not null then -- bypass audit if the update is not made by an end user (i.e. updated via interface)   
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
            if nvl(:old.agreement_no_agreement,
                   '-1') <> nvl(:new.agreement_no_agreement,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_NO_AGREEMENT',
                    p_page_id          => 181,
                    p_value            => :new.agreement_no_agreement,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_no_agreement,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_no_agreement_desc,
                   '-1') <> nvl(:new.agreement_no_agreement_desc,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_NO_AGREEMENT_DESC',
                    p_page_id          => 181,
                    p_value            => :new.agreement_no_agreement_desc,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_no_agreement_desc,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_owner_type,
                   '-1') <> nvl(:new.agreement_owner_type,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_OWNER_TYPE',
                    p_page_id          => 181,
                    p_value            => :new.agreement_owner_type,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_owner_type,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_owner,
                   '-1') <> nvl(:new.agreement_owner,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_OWNER',
                    p_page_id          => 181,
                    p_value            => :new.agreement_owner,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_owner,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_contract_no,
                   '-1') <> nvl(:new.agreement_contract_no,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_CONTRACT_NO',
                    p_page_id          => 181,
                    p_value            => :new.agreement_contract_no,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_contract_no,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_status_business_rel,
                   '-1') <> nvl(:new.agreement_status_business_rel,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_STATUS_BUSINESS_REL',
                    p_page_id          => 181,
                    p_value            => :new.agreement_status_business_rel,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_status_business_rel,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_location,
                   '-1') <> nvl(:new.agreement_location,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_LOCATION',
                    p_page_id          => 181,
                    p_value            => :new.agreement_location,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_location,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_contract_owner,
                   '-1') <> nvl(:new.agreement_contract_owner,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_CONTRACT_OWNER',
                    p_page_id          => 181,
                    p_value            => :new.agreement_contract_owner,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_contract_owner,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_version,
                   '-1') <> nvl(:new.agreement_version,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_VERSION',
                    p_page_id          => 181,
                    p_value            => :new.agreement_version,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_version,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_start_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.agreement_start_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_START_DATE',
                    p_page_id          => 181,
                    p_value            => :new.agreement_start_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_start_date,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_stop_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.agreement_stop_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_STOP_DATE',
                    p_page_id          => 181,
                    p_value            => :new.agreement_stop_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_stop_date,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_stop_date_actual,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.agreement_stop_date_actual,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_STOP_DATE_ACTUAL',
                    p_page_id          => 181,
                    p_value            => :new.agreement_stop_date_actual,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_stop_date_actual,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_descr,
                   '-1') <> nvl(:new.agreement_descr,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_DESCR',
                    p_page_id          => 181,
                    p_value            => :new.agreement_descr,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_descr,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_appendix_update,
                   '-1') <> nvl(:new.agreement_appendix_update,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_APPENDIX_UPDATE',
                    p_page_id          => 181,
                    p_value            => :new.agreement_appendix_update,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_appendix_update,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_template,
                   '-1') <> nvl(:new.agreement_template,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_TEMPLATE',
                    p_page_id          => 181,
                    p_value            => :new.agreement_template,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_template,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_template_version,
                   '-1') <> nvl(:new.agreement_template_version,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_TEMPLATE_VERSION',
                    p_page_id          => 181,
                    p_value            => :new.agreement_template_version,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_template_version,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_id,
                   '-1') <> nvl(:new.agreement_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_ID',
                    p_page_id          => 181,
                    p_value            => :new.agreement_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.master_agreement_start_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.master_agreement_start_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'MASTER_AGREEMENT_START_DATE',
                    p_page_id          => 181,
                    p_value            => :new.master_agreement_start_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.master_agreement_start_date,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.master_agreement_late_reason,
                   '-1') <> nvl(:new.master_agreement_late_reason,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MASTER_AGREEMENT_LATE_REASON',
                    p_page_id          => 181,
                    p_value            => :new.master_agreement_late_reason,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.master_agreement_late_reason,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_eu_obligations,
                   '-1') <> nvl(:new.agreement_eu_obligations,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_EU_OBLIGATIONS',
                    p_page_id          => 181,
                    p_value            => :new.agreement_eu_obligations,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_eu_obligations,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_address,
                   '-1') <> nvl(:new.agreement_address,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_ADDRESS',
                    p_page_id          => 181,
                    p_value            => :new.agreement_address,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_address,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_contact_info,
                   '-1') <> nvl(:new.agreement_contact_info,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_CONTACT_INFO',
                    p_page_id          => 181,
                    p_value            => :new.agreement_contact_info,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_contact_info,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.orgentities_agreement_reconciliation,
                   '-1') <> nvl(:new.orgentities_agreement_reconciliation,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'ORGENTITIES_AGREEMENT_RECONCILIATION',
                    p_page_id          => 181,
                    p_value            => :new.orgentities_agreement_reconciliation,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.orgentities_agreement_reconciliation,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_roles_description,
                   '-1') <> nvl(:new.agreement_roles_description,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_ROLES_DESCRIPTION',
                    p_page_id          => 181,
                    p_value            => :new.agreement_roles_description,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_roles_description,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_product_families,
                   '-1') <> nvl(:new.agreement_product_families,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_PRODUCT_FAMILIES',
                    p_page_id          => 181,
                    p_value            => :new.agreement_product_families,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_product_families,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    :new.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.agreement_product_description,
                   '-1') <> nvl(:new.agreement_product_description,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_PRODUCT_DESCRIPTION',
                    p_page_id          => 181,
                    p_value            => :new.agreement_product_description,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :new.master_id,
                    p_value_old        => :old.agreement_product_description,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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
            if :old.agreement_no_agreement is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_NO_AGREEMENT',
                    p_page_id          => 181,
                    p_value            => :old.agreement_no_agreement,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_no_agreement,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_no_agreement_desc is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_NO_AGREEMENT_DESC',
                    p_page_id          => 181,
                    p_value            => :old.agreement_no_agreement_desc,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_no_agreement_desc,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_owner_type is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_OWNER_TYPE',
                    p_page_id          => 181,
                    p_value            => :old.agreement_owner_type,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_owner_type,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_owner is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_OWNER',
                    p_page_id          => 181,
                    p_value            => :old.agreement_owner,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_owner,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_contract_no is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_CONTRACT_NO',
                    p_page_id          => 181,
                    p_value            => :old.agreement_contract_no,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_contract_no,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_status_business_rel is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_STATUS_BUSINESS_REL',
                    p_page_id          => 181,
                    p_value            => :old.agreement_status_business_rel,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_status_business_rel,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_location is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_LOCATION',
                    p_page_id          => 181,
                    p_value            => :old.agreement_location,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_location,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_contract_owner is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_CONTRACT_OWNER',
                    p_page_id          => 181,
                    p_value            => :old.agreement_contract_owner,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_contract_owner,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_version is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_VERSION',
                    p_page_id          => 181,
                    p_value            => :old.agreement_version,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_version,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_start_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_START_DATE',
                    p_page_id          => 181,
                    p_value            => :old.agreement_start_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_start_date,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_stop_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_STOP_DATE',
                    p_page_id          => 181,
                    p_value            => :old.agreement_stop_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_stop_date,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_stop_date_actual is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_STOP_DATE_ACTUAL',
                    p_page_id          => 181,
                    p_value            => :old.agreement_stop_date_actual,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_stop_date_actual,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_descr is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_DESCR',
                    p_page_id          => 181,
                    p_value            => :old.agreement_descr,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_descr,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_appendix_update is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_APPENDIX_UPDATE',
                    p_page_id          => 181,
                    p_value            => :old.agreement_appendix_update,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_appendix_update,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_template is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_TEMPLATE',
                    p_page_id          => 181,
                    p_value            => :old.agreement_template,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_template,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_template_version is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_TEMPLATE_VERSION',
                    p_page_id          => 181,
                    p_value            => :old.agreement_template_version,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_template_version,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_ID',
                    p_page_id          => 181,
                    p_value            => :old.agreement_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.master_agreement_start_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'MASTER_AGREEMENT_START_DATE',
                    p_page_id          => 181,
                    p_value            => :old.master_agreement_start_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.master_agreement_start_date,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.master_agreement_late_reason is not null then
                halo.get_audit_values(
                    p_source_name      => 'MASTER_AGREEMENT_LATE_REASON',
                    p_page_id          => 181,
                    p_value            => :old.master_agreement_late_reason,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.master_agreement_late_reason,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_eu_obligations is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_EU_OBLIGATIONS',
                    p_page_id          => 181,
                    p_value            => :old.agreement_eu_obligations,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_eu_obligations,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_address is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_ADDRESS',
                    p_page_id          => 181,
                    p_value            => :old.agreement_address,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_eu_obligations,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_contact_info is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_CONTACT_INFO',
                    p_page_id          => 181,
                    p_value            => :old.agreement_contact_info,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_eu_obligations,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.orgentities_agreement_reconciliation is not null then
                halo.get_audit_values(
                    p_source_name      => 'ORGENTITIES_AGREEMENT_RECONCILIATION',
                    p_page_id          => 181,
                    p_value            => :old.orgentities_agreement_reconciliation,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.orgentities_agreement_reconciliation,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_roles_description is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_ROLES_DESCRIPTION',
                    p_page_id          => 181,
                    p_value            => :old.agreement_roles_description,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_roles_description,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_product_families is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_PRODUCT_FAMILIES',
                    p_page_id          => 181,
                    p_value            => :old.agreement_product_families,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_product_families,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.agreement_product_description is not null then
                halo.get_audit_values(
                    p_source_name      => 'AGREEMENT_PRODUCT_DESCRIPTION',
                    p_page_id          => 181,
                    p_value            => :old.agreement_product_description,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => :old.master_id,
                    p_value_old        => :old.agreement_product_description,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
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

alter trigger halodb.trg_gom_agreements_audit enable;

