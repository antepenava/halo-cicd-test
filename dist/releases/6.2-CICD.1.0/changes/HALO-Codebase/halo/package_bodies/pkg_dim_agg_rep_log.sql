-- liquibase formatted sql
-- changeset HALO:1764246385646 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\pkg_dim_agg_rep_log.sql
-- sqlcl_snapshot src/database/halo/package_bodies/pkg_dim_agg_rep_log.sql:null:dc10453b055603c716cc62002211570573c38c5e:create

create or replace package body halo.pkg_dim_agg_rep_log as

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
    ) is
    begin
        insert into halo.dimension_execution_log (
            activity_id,
            activity_description,
            activity_time,
            activity_entity_id
        ) values ( seq_mart_actvy_log.nextval,
                   acty_desc,
                   current_timestamp,
                   entity_id );

        commit;
    exception
        when others then
            rollback;
            proc_dim_error_log('ERROR WHILE LOGGING DATA IN ACTVY_LOG '
                               || sqlerrm
                               || sqlcode
                               || ' '
                               || dbms_utility.format_error_backtrace, acty_obj, entity_id);

    end;

    procedure proc_dim_error_log (
        er_desc   varchar2,
        er_obj    varchar2,
        entity_id number
    ) is
        pragma autonomous_transaction;
    begin
        insert into halo.dimension_stage_error_log (
            error_id,
            error_description,
            error_time,
            error_object,
            error_entity_id
        ) values ( seq_mart_err_log.nextval,
                   er_desc,
                   current_timestamp,
                   er_obj,
                   entity_id );

        commit;
    exception
        when others then
            raise;
    end;

end pkg_dim_agg_rep_log;
/

