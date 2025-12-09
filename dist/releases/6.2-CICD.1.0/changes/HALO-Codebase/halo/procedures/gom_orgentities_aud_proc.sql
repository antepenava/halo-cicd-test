-- liquibase formatted sql
-- changeset HALO:1764246503102 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_orgentities_aud_proc.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_orgentities_aud_proc.sql:null:0e3f19cbe825781381c0c05b590924ff1e836a38:create

create or replace procedure halo.gom_orgentities_aud_proc (
    p_master_id in number default null
) is
   ------------------------------------------------
   -- Purpose:            Writes pending audit records to the shared audit log for GOM_ORGENTITIES
   -- Input/Output:       p_master_id: ID of the record to audit
   -- Version:            2.0
   -- Changes:            1.0, 2019-06-10 Created (PSP)
   --                     2.0, 2019-07-30 (PSP) Updated to support the new column orgentities_x_orgentities
   --                     3.0, 2020-01-24 p_master_id parameter added (PSP) [HALO Patch 2.1.1 / CSSERVICE-21896]
   --                     4.0, 2020-04-01 orgentities_x_orgentities removed (HALO 2.2)
   --                     5.0, 2021-10-24 JIRA HAL-156, added ORGENTITIES_PRODUCT_DESCRIPTION
   --                     6.0, 15-11-2021 Updated to align with changes to gom_orgentities (reporting destination details) - JIRA HLP-233
   --                     7.0, 2022-02-04 PSP: Added limit to max rows to process per iteration
   --                     8.0, 2022-08-04 PSP, HLP-1904: Added old value support
   --                     9.0, 2022-11-01 JD,  HLP-2485: Added ORGENTITIES_STATE
   --                     9.1, 2023-03-09 DAL: HLP-4051: Trying tweaked query for main cursor to avoid performance problems.
   --                     9.2, 2023-04-11 JD,  HLP-4440: Added OUTB_FILE_PREFIX_ID
   --                    10.0, 2023-10-19 JD, Added context filter for multi-tenancy
   --                    11.0, 2024-11-28 HLP-10294 reset the deleting flag
   ------------------------------------------------
    old_row          gom_orgentities_temp_audit%rowtype;
    new_row          gom_orgentities_temp_audit%rowtype;
    deleting         number := 0;
    record_version   number;
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
    cursor audit_recs is
      -- Fetch unprocessed audit records (ordered to ensure the audit entries are processed in the correct order if multiple exist for the same record)
    select distinct
        audit_seq
    from
        gom_orgentities_temp_audit
    where
        ( orgentities_id = nvl(p_master_id, orgentities_id) )
        and entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
        and rownum < 10000 /* limit processing to 10.000 records per iteration */
    order by
        audit_seq asc;

begin
   -- Loop through each unprocessed dataset (old and new values)
    for recs in audit_recs loop
        select
            *
        into old_row
        from
            gom_orgentities_temp_audit
        where
                audit_seq = recs.audit_seq
            and old_new = 'OLD';

        begin
            select
                *
            into new_row
            from
                gom_orgentities_temp_audit
            where
                    audit_seq = recs.audit_seq
                and old_new = 'NEW';

         -- New record found so NOT deleting
            deleting := 0;
        exception
            when no_data_found then
                deleting := 1;
        end;

        if deleting = 0 then                                                                                                                                                      -- Updating or inserting
            record_version := gom_current_record_version(new_row.orgentities_id) + 1;
            if nvl(old_row.orgentities_product_families, -1) <> nvl(new_row.orgentities_product_families, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_PRODUCT_FAMILIES',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_product_families,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_product_families,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_no_agreement, -1) <> nvl(new_row.orgentities_no_agreement, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_NO_AGREEMENT',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_no_agreement,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_no_agreement,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_blinded_identifier, -1) <> nvl(new_row.orgentities_blinded_identifier, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_BLINDED_IDENTIFIER',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_blinded_identifier,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_blinded_identifier,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_name, -1) <> nvl(new_row.orgentities_name, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_NAME',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_name,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_roles_description, -1) <> nvl(new_row.orgentities_roles_description, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_ROLES_DESCRIPTION',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_roles_description,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_roles_description,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_no_agreement_desc, -1) <> nvl(new_row.orgentities_no_agreement_desc, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_NO_AGREEMENT_DESC',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_no_agreement_desc,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_no_agreement_desc,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_benchmark_grouping, -1) <> nvl(new_row.orgentities_benchmark_grouping, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_BENCHMARK_GROUPING',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_benchmark_grouping,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_benchmark_grouping,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_email, -1) <> nvl(new_row.orgentities_email, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_EMAIL',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_email,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_email,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_address, -1) <> nvl(new_row.orgentities_address, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_ADDRESS',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_address,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_address,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_email_clin, -1) <> nvl(new_row.orgentities_email_clin, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_EMAIL_CLIN',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_email_clin,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_email_clin,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_agreement_owner_ty, -1) <> nvl(new_row.orgentities_agreement_owner_ty, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_AGREEMENT_OWNER_TY',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_agreement_owner_ty,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_agreement_owner_ty,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_postal, -1) <> nvl(new_row.orgentities_postal, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_POSTAL',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_postal,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_postal,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_email_other, -1) <> nvl(new_row.orgentities_email_other, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_EMAIL_OTHER',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_email_other,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_email_other,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_agreement_owner, -1) <> nvl(new_row.orgentities_agreement_owner, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_AGREEMENT_OWNER',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_agreement_owner,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_agreement_owner,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_city, -1) <> nvl(new_row.orgentities_city, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_CITY',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_city,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_city,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_state, -1) <> nvl(new_row.orgentities_state, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_STATE',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_state,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_state,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_country, -1) <> nvl(new_row.orgentities_country, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_COUNTRY',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_country,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_country,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_phone, -1) <> nvl(new_row.orgentities_phone, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_PHONE',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_phone,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_phone,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_contract_no, -1) <> nvl(new_row.orgentities_contract_no, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_CONTRACT_NO',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_contract_no,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_contract_no,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_24h, -1) <> nvl(new_row.orgentities_24h, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_24H',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_24h,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_24h,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.agreement_location, -1) <> nvl(new_row.agreement_location, -1) then
                get_audit_values(
                    p_source_name      => 'AGREEMENT_LOCATION',
                    p_page_id          => 128,
                    p_value            => new_row.agreement_location,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.agreement_location,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_fax, -1) <> nvl(new_row.orgentities_fax, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_FAX',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_fax,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_fax,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_other_contacts, -1) <> nvl(new_row.orgentities_other_contacts, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_OTHER_CONTACTS',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_other_contacts,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_other_contacts,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.agreement_contract_owner, -1) <> nvl(new_row.agreement_contract_owner, -1) then
                get_audit_values(
                    p_source_name      => 'AGREEMENT_CONTRACT_OWNER',
                    p_page_id          => 128,
                    p_value            => new_row.agreement_contract_owner,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.agreement_contract_owner,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.agreement_version, -1) <> nvl(new_row.agreement_version, -1) then
                get_audit_values(
                    p_source_name      => 'AGREEMENT_VERSION',
                    p_page_id          => 128,
                    p_value            => new_row.agreement_version,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.agreement_version,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_url, -1) <> nvl(new_row.orgentities_url, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_URL',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_url,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_url,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.agreement_start_date, to_date('01-jan-1900', 'dd-mon-yyyy')) <> nvl(new_row.agreement_start_date, to_date(
            '01-jan-1900', 'dd-mon-yyyy')) then
                get_audit_values(
                    p_source_name      => 'AGREEMENT_START_DATE',
                    p_page_id          => 128,
                    p_value            => new_row.agreement_start_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.agreement_start_date,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.agreement_stop_date, to_date('01-jan-1900', 'dd-mon-yyyy')) <> nvl(new_row.agreement_stop_date, to_date('01-jan-1900'
            , 'dd-mon-yyyy')) then
                get_audit_values(
                    p_source_name      => 'AGREEMENT_STOP_DATE',
                    p_page_id          => 128,
                    p_value            => new_row.agreement_stop_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.agreement_stop_date,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_agreementdescr, -1) <> nvl(new_row.orgentities_agreementdescr, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_AGREEMENTDESCR',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_agreementdescr,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_agreementdescr,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.agreement_template_version, -1) <> nvl(new_row.agreement_template_version, -1) then
                get_audit_values(
                    p_source_name      => 'AGREEMENT_TEMPLATE_VERSION',
                    p_page_id          => 128,
                    p_value            => new_row.agreement_template_version,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.agreement_template_version,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_agreementid, -1) <> nvl(new_row.orgentities_agreementid, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_AGREEMENTID',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_agreementid,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_agreementid,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.master_agreement_start_date, to_date('01-jan-1900', 'dd-mon-yyyy')) <> nvl(new_row.master_agreement_start_date
            , to_date('01-jan-1900', 'dd-mon-yyyy')) then
                get_audit_values(
                    p_source_name      => 'MASTER_AGREEMENT_START_DATE',
                    p_page_id          => 128,
                    p_value            => new_row.master_agreement_start_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.master_agreement_start_date,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.master_agreement_late_reason, -1) <> nvl(new_row.master_agreement_late_reason, -1) then
                get_audit_values(
                    p_source_name      => 'MASTER_AGREEMENT_LATE_REASON',
                    p_page_id          => 128,
                    p_value            => new_row.master_agreement_late_reason,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.master_agreement_late_reason,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.e2b_identifier, -1) <> nvl(new_row.e2b_identifier, -1) then
                get_audit_values(
                    p_source_name      => 'E2B_IDENTIFIER',
                    p_page_id          => 128,
                    p_value            => new_row.e2b_identifier,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.e2b_identifier,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.e2b_type, -1) <> nvl(new_row.e2b_type, -1) then
                get_audit_values(
                    p_source_name      => 'E2B_TYPE',
                    p_page_id          => 128,
                    p_value            => new_row.e2b_type,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.e2b_type,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.e2b_organization, -1) <> nvl(new_row.e2b_organization, -1) then
                get_audit_values(
                    p_source_name      => 'E2B_ORGANIZATION',
                    p_page_id          => 128,
                    p_value            => new_row.e2b_organization,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.e2b_organization,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.orgentities_eu_obligations, -1) <> nvl(new_row.orgentities_eu_obligations, -1) then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_EU_OBLIGATIONS',
                    p_page_id          => 128,
                    p_value            => new_row.orgentities_eu_obligations,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.orgentities_eu_obligations,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.e2b_department, -1) <> nvl(new_row.e2b_department, -1) then
                get_audit_values(
                    p_source_name      => 'E2B_DEPARTMENT',
                    p_page_id          => 128,
                    p_value            => new_row.e2b_department,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.e2b_department,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.e2b_title, -1) <> nvl(new_row.e2b_title, -1) then
                get_audit_values(
                    p_source_name      => 'E2B_TITLE',
                    p_page_id          => 128,
                    p_value            => new_row.e2b_title,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.e2b_title,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.e2b_givenname, -1) <> nvl(new_row.e2b_givenname, -1) then
                get_audit_values(
                    p_source_name      => 'E2B_GIVENNAME',
                    p_page_id          => 128,
                    p_value            => new_row.e2b_givenname,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.e2b_givenname,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.e2b_middlename, -1) <> nvl(new_row.e2b_middlename, -1) then
                get_audit_values(
                    p_source_name      => 'E2B_MIDDLENAME',
                    p_page_id          => 128,
                    p_value            => new_row.e2b_middlename,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.e2b_middlename,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.e2b_familyname, -1) <> nvl(new_row.e2b_familyname, -1) then
                get_audit_values(
                    p_source_name      => 'E2B_FAMILYNAME',
                    p_page_id          => 128,
                    p_value            => new_row.e2b_familyname,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.e2b_familyname,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.e2b_streetaddress, -1) <> nvl(new_row.e2b_streetaddress, -1) then
                get_audit_values(
                    p_source_name      => 'E2B_STREETADDRESS',
                    p_page_id          => 128,
                    p_value            => new_row.e2b_streetaddress,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.e2b_streetaddress,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.e2b_state, -1) <> nvl(new_row.e2b_state, -1) then
                get_audit_values(
                    p_source_name      => 'E2B_STATE',
                    p_page_id          => 128,
                    p_value            => new_row.e2b_state,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.e2b_state,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.e2b_city, -1) <> nvl(new_row.e2b_city, -1) then
                get_audit_values(
                    p_source_name      => 'E2B_CITY',
                    p_page_id          => 128,
                    p_value            => new_row.e2b_city,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.e2b_city,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.e2b_postcode, -1) <> nvl(new_row.e2b_postcode, -1) then
                get_audit_values(
                    p_source_name      => 'E2B_POSTCODE',
                    p_page_id          => 128,
                    p_value            => new_row.e2b_postcode,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.e2b_postcode,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.e2b_countrycode, -1) <> nvl(new_row.e2b_countrycode, -1) then
                get_audit_values(
                    p_source_name      => 'E2B_COUNTRYCODE',
                    p_page_id          => 128,
                    p_value            => new_row.e2b_countrycode,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.e2b_countrycode,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.e2b_tel, -1) <> nvl(new_row.e2b_tel, -1) then
                get_audit_values(
                    p_source_name      => 'E2B_TEL',
                    p_page_id          => 128,
                    p_value            => new_row.e2b_tel,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.e2b_tel,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.e2b_telextension, -1) <> nvl(new_row.e2b_telextension, -1) then
                get_audit_values(
                    p_source_name      => 'E2B_TELEXTENSION',
                    p_page_id          => 128,
                    p_value            => new_row.e2b_telextension,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.e2b_telextension,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.e2b_telcountrycode, -1) <> nvl(new_row.e2b_telcountrycode, -1) then
                get_audit_values(
                    p_source_name      => 'E2B_TELCOUNTRYCODE',
                    p_page_id          => 128,
                    p_value            => new_row.e2b_telcountrycode,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.e2b_telcountrycode,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.e2b_fax, -1) <> nvl(new_row.e2b_fax, -1) then
                get_audit_values(
                    p_source_name      => 'E2B_FAX',
                    p_page_id          => 128,
                    p_value            => new_row.e2b_fax,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.e2b_fax,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.e2b_faxextension, -1) <> nvl(new_row.e2b_faxextension, -1) then
                get_audit_values(
                    p_source_name      => 'E2B_FAXEXTENSION',
                    p_page_id          => 128,
                    p_value            => new_row.e2b_faxextension,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.e2b_faxextension,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.e2b_faxcountrycode, -1) <> nvl(new_row.e2b_faxcountrycode, -1) then
                get_audit_values(
                    p_source_name      => 'E2B_FAXCOUNTRYCODE',
                    p_page_id          => 128,
                    p_value            => new_row.e2b_faxcountrycode,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.e2b_faxcountrycode,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.e2b_emailaddress, -1) <> nvl(new_row.e2b_emailaddress, -1) then
                get_audit_values(
                    p_source_name      => 'E2B_EMAILADDRESS',
                    p_page_id          => 128,
                    p_value            => new_row.e2b_emailaddress,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.e2b_emailaddress,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if nvl(old_row.outb_file_prefix_id, -1) <> nvl(new_row.outb_file_prefix_id, -1) then
                get_audit_values(
                    p_source_name      => 'OUTB_FILE_PREFIX_ID',
                    p_page_id          => 128,
                    p_value            => new_row.outb_file_prefix_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => new_row.orgentities_id,
                    p_value_old        => old_row.outb_file_prefix_id,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, decode_label, decode_value, new_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

        elsif deleting = 1 then
            record_version := gom_current_record_version(old_row.orgentities_id) + 1;
            if old_row.orgentities_product_families is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_PRODUCT_FAMILIES',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_product_families,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_product_families,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_no_agreement is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_NO_AGREEMENT',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_no_agreement,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_no_agreement,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_blinded_identifier is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_BLINDED_IDENTIFIER',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_blinded_identifier,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_blinded_identifier,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_name is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_NAME',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_name,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_name,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_roles_description is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_ROLES_DESCRIPTION',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_roles_description,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_roles_description,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_no_agreement_desc is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_NO_AGREEMENT_DESC',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_no_agreement_desc,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_no_agreement_desc,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_benchmark_grouping is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_BENCHMARK_GROUPING',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_benchmark_grouping,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_benchmark_grouping,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_email is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_EMAIL',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_email,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_email,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_address is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_ADDRESS',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_address,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_address,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_email_clin is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_EMAIL_CLIN',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_email_clin,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_email_clin,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_agreement_owner_ty is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_AGREEMENT_OWNER_TY',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_agreement_owner_ty,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_agreement_owner_ty,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_postal is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_POSTAL',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_postal,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_postal,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_email_other is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_EMAIL_OTHER',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_email_other,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_email_other,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_agreement_owner is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_AGREEMENT_OWNER',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_agreement_owner,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_agreement_owner,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_city is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_CITY',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_city,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_city,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_state is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_STATE',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_state,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_state,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_country is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_COUNTRY',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_country,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_country,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_phone is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_PHONE',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_phone,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_phone,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_contract_no is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_CONTRACT_NO',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_contract_no,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_contract_no,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_24h is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_24H',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_24h,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_24h,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.agreement_location is not null then
                get_audit_values(
                    p_source_name      => 'AGREEMENT_LOCATION',
                    p_page_id          => 128,
                    p_value            => old_row.agreement_location,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.agreement_location,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_fax is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_FAX',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_fax,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_fax,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_other_contacts is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_OTHER_CONTACTS',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_other_contacts,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_other_contacts,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.agreement_contract_owner is not null then
                get_audit_values(
                    p_source_name      => 'AGREEMENT_CONTRACT_OWNER',
                    p_page_id          => 128,
                    p_value            => old_row.agreement_contract_owner,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.agreement_contract_owner,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.agreement_version is not null then
                get_audit_values(
                    p_source_name      => 'AGREEMENT_VERSION',
                    p_page_id          => 128,
                    p_value            => old_row.agreement_version,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.agreement_version,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_url is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_URL',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_url,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_url,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.agreement_start_date is not null then
                get_audit_values(
                    p_source_name      => 'AGREEMENT_START_DATE',
                    p_page_id          => 128,
                    p_value            => old_row.agreement_start_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.agreement_start_date,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.agreement_stop_date is not null then
                get_audit_values(
                    p_source_name      => 'AGREEMENT_STOP_DATE',
                    p_page_id          => 128,
                    p_value            => old_row.agreement_stop_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.agreement_stop_date,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_agreementdescr is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_AGREEMENTDESCR',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_agreementdescr,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_agreementdescr,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.agreement_template_version is not null then
                get_audit_values(
                    p_source_name      => 'AGREEMENT_TEMPLATE_VERSION',
                    p_page_id          => 128,
                    p_value            => old_row.agreement_template_version,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.agreement_template_version,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_agreementid is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_AGREEMENTID',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_agreementid,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_agreementid,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.master_agreement_start_date is not null then
                get_audit_values(
                    p_source_name      => 'MASTER_AGREEMENT_START_DATE',
                    p_page_id          => 128,
                    p_value            => old_row.master_agreement_start_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.master_agreement_start_date,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.master_agreement_late_reason is not null then
                get_audit_values(
                    p_source_name      => 'MASTER_AGREEMENT_LATE_REASON',
                    p_page_id          => 128,
                    p_value            => old_row.master_agreement_late_reason,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.master_agreement_late_reason,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.e2b_identifier is not null then
                get_audit_values(
                    p_source_name      => 'E2B_IDENTIFIER',
                    p_page_id          => 128,
                    p_value            => old_row.e2b_identifier,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.e2b_identifier,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.e2b_type is not null then
                get_audit_values(
                    p_source_name      => 'E2B_TYPE',
                    p_page_id          => 128,
                    p_value            => old_row.e2b_type,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.e2b_type,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.e2b_organization is not null then
                get_audit_values(
                    p_source_name      => 'E2B_ORGANIZATION',
                    p_page_id          => 128,
                    p_value            => old_row.e2b_organization,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.e2b_organization,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.orgentities_eu_obligations is not null then
                get_audit_values(
                    p_source_name      => 'ORGENTITIES_EU_OBLIGATIONS',
                    p_page_id          => 128,
                    p_value            => old_row.orgentities_eu_obligations,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.orgentities_eu_obligations,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.e2b_department is not null then
                get_audit_values(
                    p_source_name      => 'E2B_DEPARTMENT',
                    p_page_id          => 128,
                    p_value            => old_row.e2b_department,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.e2b_department,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.e2b_title is not null then
                get_audit_values(
                    p_source_name      => 'E2B_TITLE',
                    p_page_id          => 128,
                    p_value            => old_row.e2b_title,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.e2b_title,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.e2b_givenname is not null then
                get_audit_values(
                    p_source_name      => 'E2B_GIVENNAME',
                    p_page_id          => 128,
                    p_value            => old_row.e2b_givenname,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.e2b_givenname,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.e2b_middlename is not null then
                get_audit_values(
                    p_source_name      => 'E2B_MIDDLENAME',
                    p_page_id          => 128,
                    p_value            => old_row.e2b_middlename,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.e2b_middlename,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.e2b_familyname is not null then
                get_audit_values(
                    p_source_name      => 'E2B_FAMILYNAME',
                    p_page_id          => 128,
                    p_value            => old_row.e2b_familyname,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.e2b_familyname,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.e2b_streetaddress is not null then
                get_audit_values(
                    p_source_name      => 'E2B_STREETADDRESS',
                    p_page_id          => 128,
                    p_value            => old_row.e2b_streetaddress,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.e2b_streetaddress,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.e2b_state is not null then
                get_audit_values(
                    p_source_name      => 'E2B_STATE',
                    p_page_id          => 128,
                    p_value            => old_row.e2b_state,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.e2b_state,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.e2b_city is not null then
                get_audit_values(
                    p_source_name      => 'E2B_CITY',
                    p_page_id          => 128,
                    p_value            => old_row.e2b_city,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.e2b_city,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.e2b_postcode is not null then
                get_audit_values(
                    p_source_name      => 'E2B_POSTCODE',
                    p_page_id          => 128,
                    p_value            => old_row.e2b_postcode,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.e2b_postcode,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.e2b_countrycode is not null then
                get_audit_values(
                    p_source_name      => 'E2B_COUNTRYCODE',
                    p_page_id          => 128,
                    p_value            => old_row.e2b_countrycode,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.e2b_countrycode,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.e2b_tel is not null then
                get_audit_values(
                    p_source_name      => 'E2B_TEL',
                    p_page_id          => 128,
                    p_value            => old_row.e2b_tel,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.e2b_tel,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.e2b_telextension is not null then
                get_audit_values(
                    p_source_name      => 'E2B_TELEXTENSION',
                    p_page_id          => 128,
                    p_value            => old_row.e2b_telextension,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.e2b_telextension,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.e2b_telcountrycode is not null then
                get_audit_values(
                    p_source_name      => 'E2B_TELCOUNTRYCODE',
                    p_page_id          => 128,
                    p_value            => old_row.e2b_telcountrycode,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.e2b_telcountrycode,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.e2b_fax is not null then
                get_audit_values(
                    p_source_name      => 'E2B_FAX',
                    p_page_id          => 128,
                    p_value            => old_row.e2b_fax,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.e2b_fax,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.e2b_faxextension is not null then
                get_audit_values(
                    p_source_name      => 'E2B_FAXEXTENSION',
                    p_page_id          => 128,
                    p_value            => old_row.e2b_faxextension,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.e2b_faxextension,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.e2b_faxcountrycode is not null then
                get_audit_values(
                    p_source_name      => 'E2B_FAXCOUNTRYCODE',
                    p_page_id          => 128,
                    p_value            => old_row.e2b_faxcountrycode,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.e2b_faxcountrycode,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.e2b_emailaddress is not null then
                get_audit_values(
                    p_source_name      => 'E2B_EMAILADDRESS',
                    p_page_id          => 128,
                    p_value            => old_row.e2b_emailaddress,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.e2b_emailaddress,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

            if old_row.outb_file_prefix_id is not null then
                get_audit_values(
                    p_source_name      => 'OUTB_FILE_PREFIX_ID',
                    p_page_id          => 128,
                    p_value            => old_row.outb_file_prefix_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_master_id        => old_row.orgentities_id,
                    p_value_old        => old_row.outb_file_prefix_id,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, decode_label, decode_value, old_row.orgentities_id,
                                   record_version, decode_value_old);

            end if;

        end if;

      -- Clear temp audit record after moving data into the audit log

        delete from gom_orgentities_temp_audit
        where
            audit_seq = recs.audit_seq;

    end loop;
end;
/

