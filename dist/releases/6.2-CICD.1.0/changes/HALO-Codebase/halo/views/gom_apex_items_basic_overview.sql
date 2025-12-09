-- liquibase formatted sql
-- changeset HALO:1764329009862 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_apex_items_basic_overview.sql
-- sqlcl_snapshot src/database/halo/views/gom_apex_items_basic_overview.sql:null:c1170f945c2bf929a7b9f01cbc05e31d31f1d581:create

create or replace force editionable view halo.gom_apex_items_basic_overview (
    page_name,
    item_name,
    page_id,
    display_as,
    label,
    item_source,
    list_of_value
) as
    select
        page_name,
        item_name,
        page_id,
        display_as,
        label,
        item_source,
        decode(list_of_values_name, null, lov_definition, list_of_values_name) list_of_value
    from
        (
            select
                i.item_name,
                i.page_id,
                i.display_as,
                i.label,
                i.item_source,
                i.lov_definition,
                l.list_of_values_name,
                l.list_of_values_query,
                p.page_name
            from
                apex_application_page_items i
                left join apex_application_lovs       l on i.lov_definition = '.'
                                                                        || l.lov_id
                                                                        || '.'
                left join apex_application_pages      p on p.page_id = i.page_id
            where
                i.label is not null
        )
    where
        page_id in ( 27, 68, 69, 70, 72,
                     75, 78, 85, 98 );

