-- liquibase formatted sql
-- changeset HALO:1764328443660 stripComments:false  logicalFilePath:HALO-Codebase\halo\materialized_views\gom_page_327_meddra_impact_report_manual_mat.sql
-- sqlcl_snapshot src/database/halo/materialized_views/gom_page_327_meddra_impact_report_manual_mat.sql:null:c32185184be2ce612e3d6ea46286583e3451bbb5:create

create materialized view halo.gom_page_327_meddra_impact_report_manual_mat build immediate using index
    refresh force
    on demand
    using enforced constraints
    disable on query computation
    disable query rewrite
as
    select
        *
    from
        gom_page_327_meddra_impact_report_manual;

