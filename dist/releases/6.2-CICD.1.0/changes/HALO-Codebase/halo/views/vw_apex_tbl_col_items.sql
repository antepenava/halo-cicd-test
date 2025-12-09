-- liquibase formatted sql
-- changeset HALO:1764329078281 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_apex_tbl_col_items.sql
-- sqlcl_snapshot src/database/halo/views/vw_apex_tbl_col_items.sql:null:8e149e0dfc362e64d8c54c30d6789fdcdc0bc5c5:create

create or replace force editionable view halo.vw_apex_tbl_col_items (
    table_name,
    item_source,
    page_id,
    page_name,
    item_name,
    region,
    display_as,
    label,
    tbl_col_rn
) as
    select
        t.table_name,
        t.item_source,
        t.page_id,
        t.page_name,
        t.item_name,
        t.region,
        t.display_as,
        t.label,
        row_number()
        over(partition by table_name, item_source
             order by
                 page_id
        ) tbl_col_rn
    from
        (
            select
                a.page_id,
                a.page_name,
                a.item_name,
                a.region,
                a.display_as,
                a.label,
                a.item_source,
                (
                    select
                        listagg(c.table_name, ', ' on overflow truncate)
                    from
                        all_tab_cols c
                    where
                            c.column_name = nvl(a.item_source, '-')
                        and c.owner = 'HALO'
                        and c.table_name not like 'VIEW%'
                ) table_name
            from
                apex_application_page_items a
            where
                ( ( a.page_id > 239
                    and a.page_id < 250 )
                  or ( a.page_id > 599
                       and a.page_id < 700 ) )
                and a.display_as != 'Hidden'
                and a.application_id = 100
        ) t
    order by
        1,
        2,
        3,
        4,
        5,
        6,
        7;

