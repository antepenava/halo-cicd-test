-- liquibase formatted sql
-- changeset HALO:1764328443747 stripComments:false  logicalFilePath:HALO-Codebase\halo\materialized_views\gom_page_327_meddra_impact_report_mat.sql
-- sqlcl_snapshot src/database/halo/materialized_views/gom_page_327_meddra_impact_report_mat.sql:null:3449548ba6ccef5b469bb3b7585c552a2ba78cb8:create

create materialized view halo.gom_page_327_meddra_impact_report_mat build immediate using index
    refresh force
    on demand
    using enforced constraints
    disable on query computation
    disable query rewrite
as
    select
        *
    from
        gom_page_327_meddra_impact_report;

