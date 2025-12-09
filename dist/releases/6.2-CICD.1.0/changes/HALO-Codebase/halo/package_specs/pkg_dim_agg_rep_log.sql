-- liquibase formatted sql
-- changeset HALO:1764246449375 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\pkg_dim_agg_rep_log.sql
-- sqlcl_snapshot src/database/halo/package_specs/pkg_dim_agg_rep_log.sql:null:43f42e67e45ec5d82bf5d2843c124a6939a589b4:create

create or replace package halo.pkg_dim_agg_rep_log as
/******************************************************************************
    NAME:       PKG_DIM_AGG_REP_LOG
    PUSPOSE:    This package is used to log dimension refresh activity and error log if any
                    Added procedures: 
                    1: proc_dim_activity_log
                    2: proc_dim_error_log
    AUTHOR:     Amit Kumar
    Ver         Date        Author      Description
    ---------   ----------  ---------   ------------------------------------
    1.0         2025-07-15  Amit Kr.    Created this Package
******************************************************************************/

    procedure proc_dim_activity_log (
        acty_desc varchar2,
        acty_obj  varchar2,
        entity_id number
    );

    procedure proc_dim_error_log (
        er_desc   varchar2,
        er_obj    varchar2,
        entity_id number
    );

end pkg_dim_agg_rep_log;
/

