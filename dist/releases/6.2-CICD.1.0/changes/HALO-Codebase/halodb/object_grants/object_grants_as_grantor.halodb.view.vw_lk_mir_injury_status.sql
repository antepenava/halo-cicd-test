-- liquibase formatted sql
-- changeset HALODB:1764246588153 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_injury_status.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_injury_status.sql:null:361b1d933816f2bd3d0eba8390630de28a0766a7:create

grant delete on halodb.vw_lk_mir_injury_status to halo;

grant insert on halodb.vw_lk_mir_injury_status to halo;

grant select on halodb.vw_lk_mir_injury_status to halo with grant option;

grant select on halodb.vw_lk_mir_injury_status to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_injury_status to halo;

