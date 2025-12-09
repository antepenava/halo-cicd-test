-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329975546 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mpd_auth_proc.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mpd_auth_proc.sql:null:047adf75bf76e9b7d0a64f356d381c82037c0713:create

create or replace force editionable view interface_datamart.vw_lk_mpd_auth_proc (
    id,
    code,
    description
) as
    select
        src.id,
        src.code,
        src.description
   --SRC.TODO
   --SRC.LAST_MODIFIED_DATE
    from
        halodb.vw_lk_mpd_auth_proc src;

