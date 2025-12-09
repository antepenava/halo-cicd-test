-- liquibase formatted sql
-- changeset HALODB:1764246587697 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_ce_mark.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_ce_mark.sql:null:ae9457d17792e978fca475327f087f6b917986df:create

grant delete on halodb.vw_lk_mir_ce_mark to halo;

grant insert on halodb.vw_lk_mir_ce_mark to halo;

grant select on halodb.vw_lk_mir_ce_mark to halo with grant option;

grant select on halodb.vw_lk_mir_ce_mark to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_ce_mark to halo;

