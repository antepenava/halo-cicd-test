-- liquibase formatted sql
-- changeset HALO:1764324958706 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_study_import_api.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_study_import_api.sql:null:4841ec959051e8a86706c7956f0e64e8dc3483f2:create

create or replace procedure halo.gom_study_import_api (
    p_json clob
) as ------------------------------------------------ 
-- Purpose:           Imports product LICENSE data via JSON formattet input. The procedure supports deletion of records.
-- Input/Output:      P_JSON: Product LICENSE data
-- Changes:           1.0, 16-jun-2021 Created (PSP)  JIRA-HAL-6
--                    2.0, 11-aug-2021 PSP, JIRA-HAL-6 (added after unit test dry-run)           
--                           Added NVL function on NVL(APP_REC.DELETED, 0) != 1
--                           Product deletion/addition logic updated to ensure that products are deleted - and only added if not already present
--                    3.0, 17-10-2022 PSP: Updated to use source_system_ref instead of master_url to retrieve existing records (https://insife.atlassian.net/browse/HLP-1924)
--                                         Updated to set the initial workflow task (p_wf_task_id) 
--                                         Updated to keep organization if already assigned 
--                                         Added Other study ID (keyword)     
--                    4.1 17-01-2025 DH : Modified the procedure to work with GOM_STUDY table instead of child table
--                    4.2 14-07-2025 JD : added v_root_org_id in case V_ORG_ID is not configured
------------------------------------------------  
    v_json_text             clob;
    errorstring             varchar2(2000);
    new_record_id           number;
    v_revision              number;
    v_masterid              number;
    v_existing_study_id     number;
    v_existing_product_id   number;
    v_type_id               number; -- Dynamically populated
    v_wf_id                 number := gom_get_common_profile_value('Study Import API', 'Workflow ID'); -- study WF
    v_product_wf_id         number := gom_get_common_profile_value('Product Import API', 'Workflow ID'); -- Product WF
    v_org_id                number := gom_get_common_profile_value('Study Import API', 'Organization ID'); -- Organization ID
    v_wf_task_id            number := gom_get_common_profile_value('Study Import API', 'Workflow Task ID'); -- Task ID for incoming study updates
    v_non_int_study_type_id number := gom_get_common_profile_value('Study Import API', 'Non-interventional Study type ID'); -- ID of non interventioanl study type
    v_product_exists        number;
    v_is_completed          number;
    v_root_org_id           number;
begin
    v_json_text := p_json;
    new_record_id := null;
    gom_write_log('INFO: GOM_STUDY_IMPORT_API. Import Study process started: study');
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
            v_root_org_id := null;
    end;

    if v_org_id is null then
        v_org_id := v_root_org_id;
    end if;
    
    -- STUDY DETAILS
    begin
        for app_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.STUDY[*]' null on error
                    columns (
                        protocol_desc varchar2 path '$.PROTOCOL_DESC',
                        protocol_id varchar2 path '$.PROTOCOL_ID',
                        study_key varchar2 path '$.STUDY_KEY',
                        study_desc varchar2 path '$.STUDY_DESC',
                        study_num varchar2 path '$.STUDY_NUM',
                        protocol_num varchar2 path '$.PROTOCOL_NUM',
                        study_abbrev varchar2 path '$.STUDY_ABBREV',
                        other_num varchar2 path '$.OTHER_NUM',
                        non_interventional varchar2 path '$.NON_INTERVENTIONAL',
                        dev_phase varchar2 path '$.DEV_PHASE',
                        deleted varchar2 path '$.DELETED'
                    )
                )
        ) loop
            if app_rec.study_key is null then
                continue; /* Mandatory data missing - skip to next */
            end if;
            v_type_id := null;
            -- Gets study based on study key (get latest/max if multiple are available)
            begin
                select
                    max(master_id)
                into v_existing_study_id
                from
                    gom_process_master
                where
                        current_revision = 1
                    and nvl(master_deactivated, 0) = 0
                    and source_system_ref = app_rec.study_key
                    and master_wf_id = v_wf_id;

            exception
                when others then
                    null;
            end;
            -- Get master type
            if nvl(app_rec.non_interventional, '') = 'YES' then
                v_type_id := v_non_int_study_type_id;
            else
                begin
                    select
                        lv_numval1
                    into v_type_id
                    from
                        gom_lv
                    where
                            lv_refid = 10
                        and lv_numval2 = v_wf_id
                        and upper(lv_charval1) = upper(app_rec.dev_phase);

                exception
                    when others then
                        null;
                end;
            end if;

            if v_existing_study_id is not null then
                -- Check if workflow on existing study is complete
                select
                    nvl(master_workflow_complete, 0)
                into v_is_completed
                from
                    gom_process_master
                where
                        current_revision = 1
                    and master_id = v_existing_study_id;

                -- Restart workflow, if the existing study is complete
                if v_is_completed = 1 then
                    gom_restart_workflow(
                        p_master_id    => v_existing_study_id,
                        p_new_revision => v_revision
                    );
                end if;
                -- Route to the mapped task (if provided)
                if v_wf_task_id is not null then
                    sdb_set_current_wf_task(
                        p_master_id       => v_existing_study_id,
                        p_wf_task_id      => v_wf_task_id,
                        p_run_automations => 0
                    );
                end if;
                -- Update
                update gom_process_master
                set
                    master_deactivated = app_rec.deleted,
                    source_system_ref = app_rec.study_key,
                    master_title = app_rec.study_num,
                    master_type = v_type_id,
                    master_description = app_rec.study_desc,
                    master_orgentity_id = nvl(master_orgentity_id, v_org_id)
                where
                        master_id = v_existing_study_id
                    and current_revision = 1;

                dbms_output.put_line(v_existing_study_id);
                update gom_study
                set
                    protocol_title = app_rec.protocol_desc,
                    project_id = app_rec.protocol_id,
                    phase = app_rec.dev_phase,
                    trial_identifier = app_rec.study_num,
                    protocol_num = app_rec.protocol_num,
                    focus = app_rec.study_abbrev
                where
                        master_id = v_existing_study_id
                    and revision = ( gom_current_prec_revision(v_existing_study_id) );

                gom_add_keywords(
                    p_master_id   => v_existing_study_id,
                    p_keyword     => app_rec.other_num,
                    p_update      => 1,
                    p_context     => 'Other Study ID',
                    p_modified_by => 'Integration'
                );

            elsif nvl(app_rec.deleted, 0) = 0 then

            -- Add study 
                gom_create_new_record(
                    p_parent_id      => null,
                    p_wf_coreprocess => 11, -- For STUDY processes
                    p_org_dest_id    => null,
                    p_orgentity_id   => v_org_id,
                    p_territory_id   => null,
                    p_product_id     => null,
                    p_title          => app_rec.study_num,
                    p_source_id      => app_rec.study_key,
                    p_wf_id          => v_wf_id,
                    p_description    => app_rec.study_desc,
                    p_type           => v_type_id,
                    p_comments       => null,
                    p_new_record     => new_record_id,
                    p_wf_task_id     => v_wf_task_id
                );

                gom_create_study_record(
                    p_master_id        => new_record_id,
                    p_protocol_title   => app_rec.protocol_desc,
                    p_project_id       => app_rec.protocol_id,
                    p_phase            => app_rec.dev_phase,
                    p_trial_identifier => app_rec.study_num,
                    p_protocol_num     => app_rec.protocol_num,
                    p_focus            => app_rec.study_abbrev
                );

                dbms_output.put_line(new_record_id);
                gom_add_keywords(
                    p_master_id   => new_record_id,
                    p_keyword     => app_rec.other_num,
                    p_update      => 1,
                    p_context     => 'Other Study ID',
                    p_modified_by => 'Integration'
                );

            end if;

        end loop;
        ----------------------------    
        -- PRODUCT LINK
        ----------------------------
        -- Clean product list (Added in next section)
        gom_write_log('INFO: GOM_STUDY_IMPORT_API. Import Study process started:product link');
        for app_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.PROD_STUDY_MAP[*]' null on error
                    columns (
                        product_id varchar2 path '$.PRODUCT_ID',
                        study_key varchar2 path '$.STUDY_KEY',
                        deleted varchar2 path '$.DELETED'
                    )
                )
        ) loop
            v_type_id := null;
            gom_write_log('INFO: GOM_STUDY_IMPORT_API. in product loop, V_PRODUCT_WF_ID : ' || v_product_wf_id);
            -- Get study based on Study Key (get latest/max if multiple are available)
            begin
                select
                    max(master_id)
                into v_existing_study_id
                from
                    gom_process_master
                where
                        current_revision = 1
                    and nvl(master_deactivated, 0) = 0
                    and source_system_ref = app_rec.study_key
                    and master_wf_id = v_wf_id;

            exception
                when others then
                    null;
            end;
            -- Gets product based on Product ID (get latest/max if multiple are available)
            begin
                select
                    max(master_id)
                into v_existing_product_id 
                --FROM GOM_PROCESS_MASTER WHERE CURRENT_REVISION = 1 AND NVL(MASTER_DEACTIVATED, 0) = 0 AND MASTER_URL = APP_REC.PRODUCT_ID AND MASTER_WF_ID = V_PRODUCT_WF_ID;
                from
                    gom_process_master
                where
                        current_revision = 1
                    and nvl(master_deactivated, 0) = 0
                    and source_system_ref = app_rec.product_id
                    and master_wf_id = v_product_wf_id;

            exception
                when others then
                    null;
            end;

            select
                count(1)
            into v_product_exists
            from
                gom_process_master_x_product
            where
                    gxp_master_id = v_existing_study_id
                and gxp_product_id = v_existing_product_id
                and gxp_revision = gom_current_prec_revision(v_existing_study_id);

            if
                v_existing_study_id is not null
                and v_existing_product_id is not null
            then
                if
                    nvl(app_rec.deleted, 0) != 1
                    and v_product_exists = 0
                then
                    insert into gom_process_master_x_product (
                        gxp_master_id,
                        gxp_product_id,
                        gxp_revision
                    ) values ( v_existing_study_id,
                               v_existing_product_id,
                               gom_current_prec_revision(v_existing_study_id) );

                    gom_write_log('INFO: GOM_STUDY_IMPORT_API. Akash test 1.');
                elsif
                    nvl(app_rec.deleted, 0) = 1
                    and v_product_exists > 0
                then -- Delete product
                    delete from gom_process_master_x_product
                    where
                            gxp_master_id = v_existing_study_id
                        and gxp_product_id = v_existing_product_id
                        and gxp_revision = gom_current_prec_revision(v_existing_study_id);

                    gom_write_log('INFO: GOM_STUDY_IMPORT_API. Akash test 2.');
                else
                    null; -- Do nothing - products are already aligned
                    gom_write_log('INFO: GOM_STUDY_IMPORT_API. Akash test 3.');
                end if;
            end if;

        end loop;

        gom_write_log('INFO: GOM_STUDY_IMPORT_API. Import study process completed.');
    exception
        when others then
            gom_write_log('ERROR: GOM_STUDY_IMPORT_API: An unexpected error occurred during study load: ' || substr(sqlerrm, 1, 2000)
            );
    end;

end;
/

