-- liquibase formatted sql
-- changeset HALODB:1764329856439 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_reporter_details_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_reporter_details_audit.sql:null:e76d94e3c197876607c271382c20f4e79bd206fd:create

create or replace editionable trigger halodb.trg_mir_reporter_details_audit after
    insert or update or delete on halodb.mir_reporter_details
    for each row
declare
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
   --l_revision_only    NUMBER;
    record_version   number := null;
    v_master_id      number;
    v_revision       number;
    type_id          number;
    prefix           varchar2(4000 char);
    v_pk             number;
begin
    if v('APP_USER') is not null then -- For ICSR, bypass audit if the update is not made by an end user (i.e. updated via interface)
        begin
            v_pk := :old.mir_reporter_details_id;
            select
                master_id,
                revision
            into
                v_master_id,
                v_revision
            from
                mir_contact_info_reporter
            where
                v_pk = mir_contact_info_auth_rep_details_id
                or v_pk = mir_contact_info_mfr_rep_details_id
                or v_pk = mir_contact_info_other_rep_details_id;

        exception
            when others then
                null;
        end;

        type_id := nvl(:old.mir_reporter_details_type_id,
                       1);
        case type_id
            when 1 then
                prefix := ''; --Initial
            when 2 then
                prefix := 'MFR_'; --Manufacturer
            when 3 then
                prefix := 'AR_'; --Authorized
            when 4 then
                prefix := 'OTHER_';  --Other
            --WHEN 1 THEN prefix := '_MANU'; --Manufacturer
            --WHEN 2 THEN prefix := '_AUTH'; --Authorized
            --WHEN 3 THEN prefix := '_OTH';  --Other
            --WHEN 4 THEN prefix := '_INIT'; --Initial
            else
                prefix := '';
        end case;

        if inserting
        or updating then
            if nvl(:old.org_name,
                   '-1') <> nvl(:new.org_name,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'ORG_NAME',
                    p_in_page_id           => 245,
                    p_in_value             => :new.org_name,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.org_name,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.single_reg_num,
                   '-1') <> nvl(:new.single_reg_num,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'SINGLE_REG_NUM',
                    p_in_page_id           => 245,
                    p_in_value             => :new.single_reg_num,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.single_reg_num,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.contact_first_name,
                   '-1') <> nvl(:new.contact_first_name,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'CONTACT_FIRST_NAME',
                    p_in_page_id           => 245,
                    p_in_value             => :new.contact_first_name,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.contact_first_name,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.contact_last_name,
                   '-1') <> nvl(:new.contact_last_name,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'CONTACT_LAST_NAME',
                    p_in_page_id           => 245,
                    p_in_value             => :new.contact_last_name,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.contact_last_name,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.address,
                   '-1') <> nvl(:new.address,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'ADDRESS',
                    p_in_page_id           => 245,
                    p_in_value             => :new.address,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.address,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.street,
                   '-1') <> nvl(:new.street,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'STREET',
                    p_in_page_id           => 245,
                    p_in_value             => :new.street,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.street,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.street_num,
                   '-1') <> nvl(:new.street_num,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'STREET_NUM',
                    p_in_page_id           => 245,
                    p_in_value             => :new.street_num,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.street_num,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.city,
                   '-1') <> nvl(:new.city,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'CITY',
                    p_in_page_id           => 245,
                    p_in_value             => :new.city,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.city,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.country,
                   '-1') <> nvl(:new.country,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'COUNTRY',
                    p_in_page_id           => 245,
                    p_in_value             => :new.country,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.country,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.po_box,
                   '-1') <> nvl(:new.po_box,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'PO_BOX',
                    p_in_page_id           => 245,
                    p_in_value             => :new.po_box,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.po_box,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.postcode,
                   '-1') <> nvl(:new.postcode,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'POSTCODE',
                    p_in_page_id           => 245,
                    p_in_value             => :new.postcode,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.postcode,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.phone,
                   '-1') <> nvl(:new.phone,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'PHONE',
                    p_in_page_id           => 245,
                    p_in_value             => :new.phone,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.phone,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.fax,
                   '-1') <> nvl(:new.fax,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'FAX',
                    p_in_page_id           => 245,
                    p_in_value             => :new.fax,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.fax,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.email_address,
                   '-1') <> nvl(:new.email_address,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'EMAIL_ADDRESS',
                    p_in_page_id           => 245,
                    p_in_value             => :new.email_address,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.email_address,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.mir_reporter_details_type_id,
                   '-1') <> nvl(:new.mir_reporter_details_type_id,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'MIR_REPORTER_DETAILS_TYPE_ID',
                    p_in_page_id           => 245,
                    p_in_value             => :new.mir_reporter_details_type_id,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.mir_reporter_details_type_id,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.map_org_entities_id,
                   '-1') <> nvl(:new.map_org_entities_id,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'MAP_ORG_ENTITIES_ID',
                    p_in_page_id           => 245,
                    p_in_value             => :new.map_org_entities_id,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.map_org_entities_id,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.parent_org_name,
                   '-1') <> nvl(:new.parent_org_name,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'PARENT_ORG_NAME',
                    p_in_page_id           => 245,
                    p_in_value             => :new.parent_org_name,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.parent_org_name,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.phone_extension,
                   '-1') <> nvl(:new.phone_extension,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'PHONE_EXTENSION',
                    p_in_page_id           => 245,
                    p_in_value             => :new.phone_extension,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.phone_extension,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.alt_phone,
                   '-1') <> nvl(:new.alt_phone,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'ALT_PHONE',
                    p_in_page_id           => 245,
                    p_in_value             => :new.alt_phone,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.alt_phone,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.alt_email,
                   '-1') <> nvl(:new.alt_email,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'ALT_EMAIL',
                    p_in_page_id           => 245,
                    p_in_value             => :new.alt_email,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.alt_email,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.alt_phone_extension,
                   '-1') <> nvl(:new.alt_phone_extension,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'ALT_PHONE_EXTENSION',
                    p_in_page_id           => 245,
                    p_in_value             => :new.alt_phone_extension,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.alt_phone_extension,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.allow_contact_flag,
                   '-1') <> nvl(:new.allow_contact_flag,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'ALLOW_CONTACT_FLAG',
                    p_in_page_id           => 245,
                    p_in_value             => :new.allow_contact_flag,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.allow_contact_flag,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.alt_contact_first_name,
                   '-1') <> nvl(:new.alt_contact_first_name,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'ALT_CONTACT_FIRST_NAME',
                    p_in_page_id           => 245,
                    p_in_value             => :new.alt_contact_first_name,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.alt_contact_first_name,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.alt_contact_last_name,
                   '-1') <> nvl(:new.alt_contact_last_name,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'ALT_CONTACT_LAST_NAME',
                    p_in_page_id           => 245,
                    p_in_value             => :new.alt_contact_last_name,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.alt_contact_last_name,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if nvl(:old.inform_mdso_flag,
                   '-1') <> nvl(:new.inform_mdso_flag,
                                '-1') then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'INFORM_MDSO_FLAG',
                    p_in_page_id           => 245,
                    p_in_value             => :new.inform_mdso_flag,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_value_old         => :old.inform_mdso_flag,
                    p_in_interactive_grid  => 0,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => decode_value,
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

        elsif deleting then
            if :old.org_name is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'ORG_NAME',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.org_name,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.single_reg_num is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'SINGLE_REG_NUM',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.single_reg_num,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.contact_first_name is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'CONTACT_FIRST_NAME',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.contact_first_name,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.contact_last_name is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'CONTACT_LAST_NAME',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.contact_last_name,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.address is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'ADDRESS',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.address,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.street is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'STREET',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.street,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.street_num is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'STREET_NUM',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.street_num,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.city is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'CITY',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.city,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.country is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'COUNTRY',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.country,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.po_box is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'PO_BOX',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.po_box,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.postcode is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'POSTCODE',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.postcode,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.phone is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'PHONE',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.phone,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.fax is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'FAX',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.fax,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.email_address is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'EMAIL_ADDRESS',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.email_address,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.mir_reporter_details_type_id is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'MIR_REPORTER_DETAILS_TYPE_ID',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.mir_reporter_details_type_id,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.map_org_entities_id is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'MAP_ORG_ENTITIES_ID',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.map_org_entities_id,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.parent_org_name is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'PARENT_ORG_NAME',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.parent_org_name,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.phone_extension is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'PHONE_EXTENSION',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.phone_extension,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.alt_phone is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'ALT_PHONE',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.alt_phone,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.alt_email is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'ALT_EMAIL',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.alt_email,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.alt_phone_extension is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'ALT_PHONE_EXTENSION',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.alt_phone_extension,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.allow_contact_flag is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'ALLOW_CONTACT_FLAG',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.allow_contact_flag,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.alt_phone_extension is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'ALT_PHONE_EXTENSION',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.alt_phone_extension,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.allow_contact_flag is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'ALLOW_CONTACT_FLAG',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.allow_contact_flag,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.alt_contact_first_name is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'ALT_CONTACT_FIRST_NAME',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.alt_contact_first_name,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.alt_contact_last_name is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'ALT_CONTACT_LAST_NAME',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.alt_contact_last_name,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

            if :old.inform_mdso_flag is not null then
                halo.auditing.get_audit_values(
                    p_in_source_name       => prefix || 'INFORM_MDSO_FLAG',
                    p_in_page_id           => 245,
                    p_in_value             => null,
                    p_out_decode_value     => decode_value,
                    p_out_label            => decode_label,
                    p_in_interactive_grid  => 0,
                    p_in_value_old         => :old.inform_mdso_flag,
                    p_out_decode_value_old => decode_value_old
                );

                halo.auditing.gom_audit_char_add(
                    p_user_id         => v('APP_USER'),
                    p_audit_timestamp => current_timestamp,
                    p_field_label     => decode_label,
                    p_field_value     => '[Deleted]',
                    p_master_id       => v_master_id,
                    p_revision        => v_revision,
                    p_audit_value_old => decode_value_old
                );

            end if;

        end if;

    end if;
end;
/

alter trigger halodb.trg_mir_reporter_details_audit enable;

