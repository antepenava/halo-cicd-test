-- liquibase formatted sql
-- changeset HALO:1764329048260 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_data_load_config.sql
-- sqlcl_snapshot src/database/halo/views/view_data_load_config.sql:null:f3cdf5bff897512eb9f84f83d4f3a21d156b2115:create

create or replace force editionable view halo.view_data_load_config (
    "Data Load Template",
    "Column ID (Loader)",
    "HALO Source field",
    "HALO Target Page Name",
    "Excel source column",
    "Fixed value"
) as
    select
        gom_dl_map_name                                                                                     "Data Load Template",
        gom_dl_col_name                                                                                     "Column ID (Loader)",
        case
            when gom_dl_map_target_page is not null then
                (
                    select
                        nvl(label, gom_dl_map_target_item_name)
                    from
                        apex_application_page_items
                    where
                        item_name = gom_dl_map_target_item_name
                )
            else
                gom_dl_map_target_item_name
        end                                                                                                 "HALO Source field",
        (
            select
                page_name
                || ' ('
                || gom_dl_map_target_page
                || ')'
            from
                apex_application_pages
            where
                page_id = gom_dl_map_target_page
        )                                                                                                   "HALO Target Page Name",
        replace(gom_dl_map_source_field, 'col', 'Column ')                                                  "Excel source column",
        decode(gom_dl_map_target_field_value, null, null, 'Fixed value: ' || gom_dl_map_target_field_value) "Fixed value"
    from
        gom_data_load_templates;

