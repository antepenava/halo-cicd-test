-- liquibase formatted sql
-- changeset HALO:1764328443845 stripComments:false  logicalFilePath:HALO-Codebase\halo\materialized_views\mv_gom_page161_drug_codes.sql
-- sqlcl_snapshot src/database/halo/materialized_views/mv_gom_page161_drug_codes.sql:null:d49e4c4eb5f16a646f4ffbbbd0b1dfa30b53bb10:create

create materialized view halo.mv_gom_page161_drug_codes (
    drugcode,
    child_id,
    child_revision
)
    parallel
build immediate using index
    refresh force
    on demand
    using enforced constraints
    disable on query computation
    disable query rewrite
as
    with t as (
        select
            child_char4000_3 str,
            child_id,
            child_revision
        from
            gom_process_child
        where
                page_id = 161
            and child_current_revision = 1
            and child_id in (
                select
                    master_id
                from
                    gom_process_master
                where
                        nvl(master_deactivated, 0) = 0
                    and current_revision = 1
            )
    )  
         -- Check if the drug code appears in a license record  
    (
        select
            drugcode,
            child_id,
            child_revision
        from
            t,
            xmltable ( '/root/e/text()'
                    passing xmltype('<root><e>'
                                    || replace(
                        replace(t.str, ',', ';'),
                        ';',
                        '</e><e>'
                    ) || '</e></root>')
                columns
                    drugcode varchar2(255) path '/'
            )
    );

