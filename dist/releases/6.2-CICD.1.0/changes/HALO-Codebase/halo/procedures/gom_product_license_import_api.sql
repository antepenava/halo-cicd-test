-- liquibase formatted sql
-- changeset HALO:1764324949885 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_product_license_import_api.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_product_license_import_api.sql:null:9531fc47d46022b8d07004f107d0750dfbfdfd12:create

create or replace procedure halo.gom_product_license_import_api (
    p_json clob
) as ------------------------------------------------ 
-- Purpose:           Imports product LICENSE data via JSON formattet input. The procedure supports deletion of records. 
-- Input/Output:      P_JSON: Product LICENSE data
-- Changes:           1.0, 16-jun-2021 Created (PSP) JIRA-HAL-6
------------------------------------------------  
    v_json_text           clob;
    errorstring           varchar2(2000);
    new_record_id         number;
    v_revision            number;
    v_territory           number;
    v_masterid            number;
    v_parent_id           number;
    v_existing_license_id number;
    v_type_id             number; -- Dynamically populated
    v_wf_id               number := gom_get_common_profile_value('Product License Import API', 'Workflow ID'); -- Product license WF
    v_product_wf_id       number := gom_get_common_profile_value('Product Import API', 'Workflow ID'); -- Product WF
    v_org_id              number := gom_get_common_profile_value('Product License Import API', 'Organization ID'); -- Organization ID
    v_page_id             number := 34; -- Product child form
begin
    v_json_text := p_json;
    new_record_id := null;
    v_parent_id := null;
    gom_write_log('INFO: GOM_PRODUCT_LICENSE_IMPORT_API. Import Product License process started');
    begin
        for app_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.PRODUCT_LICENSE[*]' null on error
                    columns (
                        license_id varchar2 path '$.LICENSE_ID',
                        trade_name varchar2 path '$.TRADE_NAME',
                        lic_number varchar2 path '$.LIC_NUMBER',
                        award_date varchar2 path '$.AWARD_DATE',
                        a2 varchar2 path '$.A2',
                        license_type varchar2 path '$.MASTER_TYPE',
                        product_id varchar2 path '$.PRODUCT_ID', -- This is used to get the parent in HALO - The Product ID is stamped into the MASTER_URL field of the product
                        deleted varchar2 path '$.DELETED'
                    )
                )
        ) loop
            if app_rec.license_id is null then
                continue; /* Mandatory data missing - skip to next */
            end if;
            v_type_id := null;
            v_parent_id := null;
            -- Get product license based on product id (get latest/max if multiple are available)
            begin
                select
                    max(master_id)
                into v_parent_id
                from
                    gom_process_master
                where
                        current_revision = 1
                    and nvl(master_deactivated, 0) = 0
                    and master_url = app_rec.product_id
                    and master_wf_id = v_product_wf_id;

            exception
                when others then
                    null;
            end;
            -- Get master type
            begin
                select
                    lv_numval1
                into v_type_id
                from
                    gom_lv
                where
                        lv_refid = 10
                    and lv_numval2 = v_wf_id
                    and upper(lv_charval1) = upper(app_rec.license_type);

            exception
                when others then
                    null;
            end;
            -- Find TERRITORY_ID
            begin
                select
                    territory_id
                into v_territory
                from
                    view_territories
                where
                    iso2char = app_rec.a2;

            exception
                when others then
                    null; -- No country - leave blank
            end;

            select
                max(master_id)
            into v_existing_license_id
            from
                gom_process_master
            where
                    current_revision = 1
                and upper(master_url) = app_rec.license_id
                and master_wf_id = v_wf_id
                and nvl(master_deactivated, 0) = 0;

            if v_existing_license_id is not null then
                -- Update
                update gom_process_master
                set
                    master_deactivated = app_rec.deleted,
                    master_parent_id = v_parent_id,
                    master_url = app_rec.license_id,
                    master_type = v_type_id,
                    master_orgentity_id = v_org_id,
                    master_title = app_rec.trade_name
                where
                        master_id = v_existing_license_id
                    and current_revision = 1;

                update gom_process_master_x_territory
                set
                    gxt_territory_id = v_territory
                where
                        gxt_master_id = v_existing_license_id
                    and gxt_revision = gom_current_prec_revision(v_existing_license_id);

                update gom_process_child
                set
                    child_char255_1 = app_rec.trade_name,
                    child_char255_2 = app_rec.lic_number,
                    child_date_2 = to_date(app_rec.award_date, 'DD-MON-YYYY')
                where
                        child_id = v_existing_license_id
                    and child_current_revision = 1
                    and page_id = v_page_id;

            elsif nvl(app_rec.deleted, 0) = 0 then
            
            -- Add new product license
                gom_create_new_record(
                    p_parent_id      => v_parent_id,
                    p_wf_coreprocess => 14, -- For product processes
                    p_org_dest_id    => null,
                    p_orgentity_id   => v_org_id,
                    p_territory_id   => v_territory,
                    p_product_id     => null,
                    p_title          => app_rec.trade_name,
                    p_master_url     => app_rec.license_id,
                    p_wf_id          => v_wf_id,
                    p_description    => null,
                    p_type           => v_type_id,
                    p_comments       => null,
                    p_new_record     => new_record_id
                );

                gom_create_child_record(
                    p_child_id        => new_record_id,
                    p_page_id         => v_page_id,
                    p_child_char255_1 => app_rec.trade_name,
                    p_child_char255_2 => app_rec.lic_number,
                    p_child_date_2    => to_date(app_rec.award_date, 'DD-MON-YYYY')
                );

            end if;

        end loop;

        gom_write_log('INFO: GOM_PRODUCT_LICENSE_IMPORT_API. Import Product License process completed.');
    exception
        when others then
            gom_write_log('ERROR: GOM_PRODUCT_LICENSE_IMPORT_API: An unexpected error occurred during product license load: ' || substr
            (sqlerrm, 1, 2000));
    end;

end;
/

