-- liquibase formatted sql
-- changeset HALO:1764329027264 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_cioms_narrative.sql
-- sqlcl_snapshot src/database/halo/views/view_cioms_narrative.sql:null:2c91cafc8efd354b33fd030129c7f6e3ab62e7e2:create

create or replace force editionable view halo.view_cioms_narrative (
    json
) as
    select
            json_object(
                'NARRATIVE' value chunk
            )
        json
    from
        (
            with clob_chunks (
                start_pos,
                chunk,
                clob_data,
                chunk_id
            ) as (
                select
                    1                         as start_pos,
--                gom_format_word_text(
                    substr(narrative, 1, 200)
--                ) 
                     as chunk,
                    narrative                 as clob_data,
                    1                         as chunk_id
                from
                    view_cioms_template
                where
                    master_id = 34178192
                union all
                select
                    start_pos + 200                       as start_pos,
--                gom_format_word_text(
                    substr(clob_data, start_pos + 1, 200)
--                )
                     as chunk,
                    clob_data,
                    chunk_id + 1                          as chunk_id
                from
                    clob_chunks
                where
                    start_pos + 200 <= length(clob_data)
            )
            select
                chunk_id,
                chunk
            from
                clob_chunks
--        WHERE
--            chunk_id <= 2
            order by
                chunk_id
        );

