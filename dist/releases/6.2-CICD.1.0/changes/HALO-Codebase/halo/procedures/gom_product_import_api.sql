-- liquibase formatted sql
-- changeset HALO:1764246513907 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_product_import_api.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_product_import_api.sql:null:b6d640f305a95e604af2b99dd3d70212dc44474f:create

create or replace procedure halo.gom_product_import_api (
    p_json clob
) as ------------------------------------------------ 
-- Purpose:           Imports product data via JSON formattet input. The procedure supports deletion of records. 
-- Input/Output:      P_JSON: Product data
-- Changes:           1.0, 16-jun-2021 Created (PSP) JIRA HAL-6
-- Changes:           2.0, 11-08-2021 Updated nullification of type (erroneously reset), JIRA HAL-6
--                    3.0, 24-20-2021 JIRA HAL-163, updated to use product_id from source as unique ID in HALO (Safety DB ID - CHILD_CHAR255_5)
------------------------------------------------  
    v_json_text           clob;
    errorstring           varchar2(2000);
    new_record_id         number;
    v_revision            number;
    v_masterid            number;
    v_parent_id           number;
    v_existing_product_id number;
    v_type                number := gom_get_common_profile_value('Product Import API', 'Product Type ID'); -- Type
    v_wf_id               number := gom_get_common_profile_value('Product Import API', 'Workflow ID'); -- Product WF
    v_family_wf_id        number := gom_get_common_profile_value('Product Family Import API', 'Workflow ID'); -- Product family WF
    v_org_id              number := gom_get_common_profile_value('Product Import API', 'Organization ID'); -- Organization ID
    v_page_id             number := 31; -- Product child form
begin
    v_json_text := p_json;
    new_record_id := null;
    v_parent_id := null;
    gom_write_log('INFO: GOM_PRODUCT_IMPORT_API. Import Product process started');
    begin
        for app_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.PRODUCT[*]' null on error
                    columns (
                        family_id varchar2 path '$.FAMILY_ID',
                        family_name varchar2 path '$.FAMILY_NAME',
                        product_id varchar2 path '$.PRODUCT_ID',
                        prod_name varchar2 path '$.PROD_NAME',
                        prod_generic_name clob path '$.PROD_GENERIC_NAME',
                        prod_name_abbrv varchar2 path '$.PROD_NAME_ABBRV',
                        concen varchar2 path '$.CONCEN',
                        concen_unit varchar2 path '$.CONCEN_UNIT',
                        formulation varchar2 path '$.FORMULATION',
                        dibd varchar2 path '$.DIBD',
                        ibd varchar2 path '$.IBD',
                        drug_code varchar2 path '$.DRUG_CODE',
                        deleted varchar2 path '$.DELETED'
                    )
                )
        ) loop
            if app_rec.product_id is null then
                continue; /* Mandatory data missing - skip to next */
            end if;
            gom_write_log('INFO: Product records processing ' || app_rec.product_id);
            v_parent_id := null;
            -- Get product family based on family id (get latest/max if multiple are available)
            select
                max(master_id)
            into v_parent_id
            from
                gom_process_master
            where
                    current_revision = 1
                and nvl(master_deactivated, 0) = 0
                and master_url = app_rec.family_id
                and master_wf_id = v_family_wf_id;

            select
                max(master_id)
            into v_existing_product_id
            from
                gom_process_master
            where
                    current_revision = 1
                and master_url = app_rec.product_id
                and master_wf_id = v_wf_id
                and nvl(master_deactivated, 0) = 0;

            if v_existing_product_id is not null then
                -- Update
                update gom_process_master
                set
                    master_deactivated = app_rec.deleted,
                    master_parent_id = v_parent_id,
                    master_url = app_rec.product_id,
                    master_description = app_rec.prod_generic_name,
                    master_type = v_type,
                    master_notes = app_rec.prod_name_abbrv,
                    master_orgentity_id = v_org_id,
                    master_title = app_rec.prod_name
                where
                        master_id = v_existing_product_id
                    and current_revision = 1;

                update gom_process_child
                set
                    child_date_1 = app_rec.ibd,
                    child_date_2 = app_rec.dibd,
                    child_char255_2 = app_rec.drug_code,
                    child_char255_3 = app_rec.concen,
                    child_char255_4 = app_rec.concen_unit,
                    child_char255_1 = app_rec.formulation,
                    child_char255_5 = app_rec.product_id
                    -- Not mapped: APP_REC.COMMENTS, APP_REC.MANU_NAME, APP_REC.INDICATION_TEXT, APP_REC.DEVICE_CODE, APP_REC.IND_CODE_STATUS_DESC, APP_REC.WHO_CODE
                where
                        child_id = v_existing_product_id
                    and child_current_revision = 1
                    and page_id = v_page_id;

            elsif nvl(app_rec.deleted, 0) = 0 then
                -- Add new product
                gom_create_new_record(
                    p_parent_id      => v_parent_id,
                    p_wf_coreprocess => 14, -- Product process
                    p_org_dest_id    => null,
                    p_orgentity_id   => v_org_id,
                    p_territory_id   => null,
                    p_product_id     => null,
                    p_title          => app_rec.prod_name,
                    p_master_url     => app_rec.product_id,
                    p_wf_id          => v_wf_id,
                    p_description    => app_rec.prod_generic_name,
                    p_type           => v_type,
                    p_comments       => app_rec.prod_name_abbrv,
                    p_new_record     => new_record_id
                );

                gom_create_child_record(
                    p_child_id        => new_record_id,
                    p_page_id         => v_page_id, -- Product child form
                    p_child_date_1    => app_rec.ibd,
                    p_child_date_2    => app_rec.dibd,
                    p_child_char255_2 => app_rec.drug_code,
                    p_child_char255_3 => app_rec.concen,
                    p_child_char255_4 => app_rec.concen_unit,
                    p_child_char255_5 => app_rec.product_id,
                    p_child_char255_1 => app_rec.formulation
                    -- Not mapped: APP_REC.COMMENTS, APP_REC.MANU_NAME, APP_REC.INDICATION_TEXT, APP_REC.DEVICE_CODE, APP_REC.IND_CODE_STATUS_DESC, APP_REC.WHO_CODE
                );

            end if;

        end loop;

        gom_write_log('INFO: GOM_PRODUCT_IMPORT_API. Import Product process completed.');
    exception
        when others then
            gom_write_log('ERROR: GOM_PRODUCT_IMPORT_API: An unexpected error occurred during product load: ' || substr(sqlerrm, 1, 2000
            ));
    end;

end;
/

