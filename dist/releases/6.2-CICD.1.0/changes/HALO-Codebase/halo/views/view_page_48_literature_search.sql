-- liquibase formatted sql
-- changeset HALO:1764329066171 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_page_48_literature_search.sql
-- sqlcl_snapshot src/database/halo/views/view_page_48_literature_search.sql:null:64408d7a055fa0f06b42a64606c54de5bf038713:create

create or replace force editionable view halo.view_page_48_literature_search (
    journals_covered,
    territories_covered,
    search_string,
    from_date,
    to_date,
    apply_nlp,
    outcome_description,
    master_id,
    revision,
    current_revision
) as
    select
        (
            select
                listagg(lv_charval1
                        || '-'
                        || lv_charval2
                        || '-'
                        || lv_charval3, '; ') within group(
                order by
                    1 asc
                )
            from
                gom_lv
            where
                    lv_refid = 12
                and lv_numval1 in (
                    select
                        regexp_substr(child_char4000_1, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char4000_1, '[^:]+', 1, level) is not null
                )
        )                      as journals_covered,
        (
            select
                listagg(territory
                        || ' ('
                        || iso2char
                        || ')', '; ') within group(
                order by
                    1 asc
                )
            from
                view_territories
            where
                territory_id in (
                    select
                        regexp_substr(child_char4000_2, '[^:]+', 1, level)
                    from
                        dual
                    connect by
                        regexp_substr(child_char4000_2, '[^:]+', 1, level) is not null
                )
        )                      as territories_covered,
        child_char4000_4       as search_string,
        child_date_1           as from_date,
        child_date_2           as to_date,
        child_char255_1        as apply_nlp,
        child_char4000_3       as outcome_description,
        child_id               as master_id,
        child_revision         as revision,
        child_current_revision as current_revision
    from
        gom_process_child
    where
            child_current_revision = 1
        and page_id = 48;

