-- liquibase formatted sql
-- changeset HALODB:1764329289808 stripComments:false  logicalFilePath:HALO-Codebase\halodb\materialized_views\gom_page_327_meddra_impact_report_manual_mat.sql
-- sqlcl_snapshot src/database/halodb/materialized_views/gom_page_327_meddra_impact_report_manual_mat.sql:null:3cfc3cf7353cda9d0ba7a1dd306282948c4e50f9:create

create materialized view halodb.gom_page_327_meddra_impact_report_manual_mat build immediate using index
    refresh force
    on demand
    using enforced constraints
    disable on query computation
    disable query rewrite
as
    select
        *
    from
        halo.gom_page_327_meddra_impact_report_manual;

