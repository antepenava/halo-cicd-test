-- liquibase formatted sql
-- changeset HALO:1764246513772 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_product_family_import_api.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_product_family_import_api.sql:null:b2fc1799d3bfc48a3f69dcb72478553311608cde:create

create or replace procedure halo.gom_product_family_import_api (
    p_json clob
) as ------------------------------------------------ 
-- Purpose:           Imports product family data via JSON formattet input. The procedure supports deletion of records. 
-- Input/Output:      P_JSON: Product family data
-- Changes:           1.0, 16-jun-2021 Created (PSP) JIRA reference added 
------------------------------------------------  
    v_json_text               clob;
    errorstring               varchar2(2000);
    new_record_id             number;
    v_revision                number;
    v_masterid                number;
    v_parent_id               number;
    v_existing_product_fam_id number;
    v_type                    number := gom_get_common_profile_value('Product Family Import API', 'Product Type ID'); -- Type
    v_wf_id                   number := gom_get_common_profile_value('Product Family Import API', 'Workflow ID'); -- Product Family WF
    v_org_id                  number := gom_get_common_profile_value('Product Family Import API', 'Organization ID'); -- Organization ID
    v_page_id                 number := 33; -- Product child form
begin
    v_json_text := p_json;
    new_record_id := null;
    v_parent_id := null;
    gom_write_log('INFO: GOM_PRODUCT_FAMILY_IMPORT_API. Import Product Family process started');
    begin
        for app_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.PRODUCT_FAMILY[*]' null on error
                    columns (
                        family_id varchar2 path '$.FAMILY_ID',
                        sort_id number path '$.SORT_ID',
                        ingredient varchar2 path '$.INGREDIENT',
                        name varchar2 path '$.NAME',
                        deleted varchar2 path '$.DELETED'
                    )
                )
        ) loop
            if app_rec.family_id is null then
                continue;
            end if;
            v_type := null;
            v_parent_id := null;
            select
                max(master_id)
            into v_existing_product_fam_id
            from
                gom_process_master
            where
                    current_revision = 1
                and master_url = app_rec.family_id
                and master_wf_id = v_wf_id
                and nvl(master_deactivated, 0) = 0;

            if v_existing_product_fam_id is not null then
                -- Update
                update gom_process_master
                set
                    master_deactivated = app_rec.deleted,
                    master_url = app_rec.family_id,
                    master_description = app_rec.name,
                    master_type = v_type,
                    master_orgentity_id = v_org_id,
                    master_title = app_rec.name
                where
                        master_id = v_existing_product_fam_id
                    and current_revision = 1;

                update gom_process_child
                set
                    child_char4000_2 = app_rec.ingredient
                where
                        child_id = v_existing_product_fam_id
                    and child_current_revision = 1
                    and page_id = v_page_id;

            elsif nvl(app_rec.deleted, 0) = 0 then
                -- Add new product
                gom_create_new_record(
                    p_parent_id      => null,
                    p_wf_coreprocess => 14, -- Product process
                    p_org_dest_id    => null,
                    p_orgentity_id   => v_org_id,
                    p_territory_id   => null,
                    p_product_id     => null,
                    p_title          => app_rec.name,
                    p_master_url     => app_rec.family_id,
                    p_wf_id          => v_wf_id,
                    p_description    => null,
                    p_type           => v_type,
                    p_comments       => null,
                    p_new_record     => new_record_id
                );

                gom_create_child_record(
                    p_child_id         => new_record_id,
                    p_page_id          => v_page_id,
                    p_child_char4000_2 => app_rec.ingredient
                );

            end if;

        end loop;

        gom_write_log('INFO: GOM_PRODUCT_FAMILY_IMPORT_API. Import Product Family process completed.');
    exception
        when others then
            gom_write_log('ERROR: GOM_PRODUCT_FAMILY_IMPORT_API: An unexpected error occurred during product family load: ' || substr
            (sqlerrm, 1, 2000));
    end;

end;
/

