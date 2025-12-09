-- liquibase formatted sql
-- changeset HALO:1764246461277 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_blood_orgentity.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_blood_orgentity.sql:null:4d9117bdb2b97b2ed711d271af153350144fff9e:create

create or replace procedure halo.gom_blood_orgentity (
    p_json_text  in clob,
    p_statuscode out number,
    p_response   out clob
) is
/* 
------------------------------------------------  
Purpose: Import procedure for importing Haemovigilance orgentities
Input/Output:      p_json_text: ORGANIZATION JSON data
                   p_statuscode: api return status code
				   p_response: api response JSON
-- Changes:        1.0 2025-07-08 JD HLP-13780 MHRA Bloods Backport 
------------------------------------------------  
*/
    v_is_active      number;
    v_json_text      clob;
    v_master_id      number;
    v_revision       number;
    wf_imp_name      varchar2(300);
    l_imp_wf_id      number;
    v_master_type_id number;
    v_statuscode     number;
    v_response       json_object_t := json_object_t();
    v_count_success  number := 0;
    v_count_fail     number := 0;
    v_created        json_array_t := json_array_t();
    v_updated        json_array_t := json_array_t();
    v_failed         json_array_t := json_array_t();
    v_root_org_id    number;
begin
    begin
        select
            root_orgentity_id
        into v_root_org_id
        from
            gom_halo_entities
        where
            entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

    exception
        when others then
            halo_db_logger.write_log('ORG', 'HALO', 'ORGANISATION', 'GOM_ORG_DATA_INSERT_CALL', 4,
                                     'No root organization defined for current entity');
            return;
    end;

    v_json_text := p_json_text;
    wf_imp_name := gom_get_common_profile_value('ORG_WORKFLOWS', 'IMPORTED_WORKFLOW');
    select
        wf_id
    into l_imp_wf_id
    from
        gom_wf
    where
        upper(wf_name) = upper(wf_imp_name);

    v_master_type_id := mpd_lookups.get_org_type_id('Haemovigilance Organization', l_imp_wf_id);
    for org_rec in (
        select
            j.org_code,
            j.org_type,
            j.org_name,
            j.street_address,
            j.org_city,
            j.org_state,
            j.org_postcode,
            j.org_phone,
            j.org_countrycode,
            j.nbs_region,
            j.is_active,
            j.rep_title,
            j.given_name,
            j.family_name,
            j.rep_position,
            j.rep_tel,
            j.lead_email,
            listagg(j.email_address, '; ') as all_email_addresses
        from
                json_table ( v_json_text, '$[*]'
                    columns (
                        org_code varchar2 ( 4 ) path '$.orgCode',
                        org_type varchar2 ( 4000 ) path '$.orgType',
                        org_name varchar2 ( 250 ) path '$.orgName',
                        street_address varchar2 ( 250 ) path '$.streetAddress',
                        org_city varchar2 ( 250 ) path '$.city',
                        org_state varchar2 ( 250 ) path '$.state',
                        org_postcode varchar2 ( 250 ) path '$.postcode',
                        org_phone varchar2 ( 250 ) path '$.tel',
                        org_countrycode varchar2 ( 250 ) path '$.countryCode',
                        nbs_region varchar2 ( 250 ) path '$.nbsRegion',
                        is_active varchar2 ( 5 ) path '$.isActive',
                        rep_title varchar2 ( 50 ) path '$.leadReporters[0].title',
                        given_name varchar2 ( 50 ) path '$.leadReporters[0].givenName',
                        family_name varchar2 ( 100 ) path '$.leadReporters[0].familyName',
                        rep_position varchar2 ( 75 ) path '$.leadReporters[0].reporterPosition',
                        rep_tel varchar2 ( 75 ) path '$.leadReporters[0].tel',
                        lead_email varchar2 ( 255 ) path '$.leadReporters[0].emailAddress',
                        nested path '$.leadReporters[*]'
                            columns (
                                email_address varchar2 ( 255 ) path '$.emailAddress'
                            )
                    )
                )
            j
        group by
            j.org_code,
            j.org_type,
            j.org_name,
            j.street_address,
            j.org_city,
            j.org_state,
            j.org_postcode,
            j.org_phone,
            j.org_countrycode,
            j.nbs_region,
            j.is_active,
            j.rep_title,
            j.given_name,
            j.family_name,
            j.rep_position,
            j.rep_tel,
            j.lead_email
    ) loop
        begin
            select
                case
                    when org_rec.is_active = 'false' then
                        1
                    else
                        0
                end
            into v_is_active
            from
                dual;

            begin
                select
                    master_id,
                    revision
                into
                    v_master_id,
                    v_revision
                from
                    gom_process_master
                where
                        source_system_ref = org_rec.org_code
                    and master_wf_id = l_imp_wf_id
                    and current_revision = 1
                    and nvl(master_deactivated, 0) = 0;

            exception
                when no_data_found then
                    v_master_id := null;
                    v_revision := null;
            end;

            if v_master_id is not null then
                update gom_process_master
                set
                    master_title = nvl(org_rec.org_name, master_title),
                    master_deactivated = nvl(v_is_active, master_deactivated),
                    master_type = nvl(v_master_type_id, master_type)
                where
                        master_id = v_master_id
                    and revision = v_revision;

                update gom_orgentities
                set
                    orgentities_name = nvl(org_rec.org_name, orgentities_name),
                    orgentities_address = nvl(org_rec.street_address, orgentities_address),
                    orgentities_city = nvl(org_rec.org_city, orgentities_city),
                    orgentities_state = nvl(org_rec.org_state, orgentities_state),
                    orgentities_postal = nvl(org_rec.org_postcode, orgentities_postal),
                    orgentities_phone = nvl(org_rec.org_phone, orgentities_phone),
                    orgentities_country = nvl((
                        select
                            territory_id
                        from
                            view_territories
                        where
                            iso2char = org_rec.org_countrycode
                    ), orgentities_country),
                    orgentities_other_contacts = nvl(org_rec.all_email_addresses, orgentities_other_contacts),
                    orgentities_email_other = nvl(org_rec.lead_email, orgentities_email_other),
                    comment_org = 'Type: '
                                  || org_rec.org_type
                                  || '. NBS Region: '
                                  || org_rec.nbs_region
                where
                        orgentities_id = v_master_id
                    and revision = v_revision;

                v_updated.append(org_rec.org_code);
            else
                gom_create_new_record(
                    p_wf_coreprocess => 2,
                    p_title          => org_rec.org_name,
                    p_orgentity_id   => v_root_org_id,
                    p_wf_id          => l_imp_wf_id,
                    p_description    => org_rec.org_name,
                    p_type           => v_master_type_id,
                    p_new_record     => v_master_id,
                    p_source_id      => org_rec.org_code
                );

                insert into gom_orgentities (
                    orgentities_id,
                    revision,
                    sender_local_code,
                    orgentities_name,
                    orgentities_address,
                    orgentities_city,
                    orgentities_state,
                    orgentities_postal,
                    orgentities_phone,
                    orgentities_country,
                    orgentities_other_contacts,
                    orgentities_email_other,
                    comment_org
                ) values ( v_master_id,
                           1,
                           org_rec.org_code,
                           org_rec.org_name,
                           org_rec.street_address,
                           org_rec.org_city,
                           org_rec.org_state,
                           org_rec.org_postcode,
                           org_rec.org_phone,
                           (
                               select
                                   territory_id
                               from
                                   view_territories
                               where
                                   iso2char = org_rec.org_countrycode
                           ),
                           org_rec.all_email_addresses,
                           org_rec.lead_email,
                           'Type: '
                           || org_rec.org_type
                           || '. NBS Region: '
                           || org_rec.nbs_region );

                update gom_process_master
                set
                    master_deactivated = nvl((
                        case
                            when upper(org_rec.is_active) = 'FALSE' then
                                1
                            else
                                0
                        end
                    ),
                                             master_deactivated)
                where
                        master_id = v_master_id
                    and revision = 1;

                v_created.append(org_rec.org_code);
            end if;

            v_count_success := v_count_success + 1;
        exception
            when others then
                v_failed.append(org_rec.org_code);
                v_count_fail := v_count_fail + 1;
                halo_db_logger.write_log('ORG',
                                         'HALO',
                                         'ORGANISATION',
                                         'GOM_BLOOD_ORGENTITY',
                                         4,
                                         'Iteration failed with backtrace: '
                                         || dbms_utility.format_error_backtrace
                                         || 'and message: '
                                         || substr(sqlerrm, 1, 1000));

        end;
    end loop;

    commit;
    v_response.put('successMessage',
                   to_char(v_count_success)
                   || ' records successfully processed.');
    v_response.put('errorMessage',
                   to_char(v_count_fail)
                   || ' records failed during processing.');
    v_response.put('created', v_created);
    v_response.put('updated', v_updated);
    v_response.put('failed', v_failed);
    v_statuscode := 200;
    p_statuscode := v_statuscode;
    p_response := v_response.to_clob();
exception
    when others then
        halo_db_logger.write_log('ORG',
                                 'HALO',
                                 'ORGANISATION',
                                 'GOM_BLOOD_ORGENTITY',
                                 4,
                                 substr(sqlerrm, 1, 1000));

        v_statuscode := 500;
        v_response.put('errorMessage', 'Unexpected error during organisation import. Please contact system administrator.');
        p_statuscode := v_statuscode;
        p_response := v_response.to_clob();
        rollback;
end;
/

