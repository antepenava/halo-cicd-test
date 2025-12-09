-- liquibase formatted sql
-- changeset HALODB:1764246588626 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_yesno_type.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_yesno_type.sql:null:1907b4d741ab01b8accfd49fe24bc7268566e28a:create

grant delete on halodb.vw_lk_mir_yesno_type to halo;

grant insert on halodb.vw_lk_mir_yesno_type to halo;

grant select on halodb.vw_lk_mir_yesno_type to halo with grant option;

grant select on halodb.vw_lk_mir_yesno_type to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_yesno_type to halo;

