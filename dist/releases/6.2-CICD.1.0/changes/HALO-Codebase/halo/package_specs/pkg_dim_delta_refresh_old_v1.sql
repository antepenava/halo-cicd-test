-- liquibase formatted sql
-- changeset HALO:1764246449522 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\pkg_dim_delta_refresh_old_v1.sql
-- sqlcl_snapshot src/database/halo/package_specs/pkg_dim_delta_refresh_old_v1.sql:null:4d1e32a837e70374206dbb99066db7611d7d27b5:create

create or replace package halo.pkg_dim_delta_refresh_old_v1 as
/******************************************************************************
   NAME:        PKG_DIM_DELTA_REFRESH
   PUSPOSE:     Proc used to populate delta changes in Aggregate reports dimensions:
--                        1) ICSR_REVISION_PER_LINE
--                        2) ICSR_EVENT_PRODUCT_LINE
--                        3) ICSR_CASE_PER_LINE
--                        4) ICSR_SUBMISSION_PER_LINE
--                        5) ICSR_ACTIVITIES_PER_LINE
-- Changes:     1.0, 2024-10-17 Created (Utkarsh)
******************************************************************************/
    procedure proc_aggr_delta_refresh;

    procedure proc_delta_activity_log (
        acty_desc varchar2,
        entity_id number
    );

    procedure proc_delta_error_log (
        er_desc   varchar2,
        er_obj    varchar2,
        entity_id number
    );

end pkg_dim_delta_refresh_old_v1;
/

