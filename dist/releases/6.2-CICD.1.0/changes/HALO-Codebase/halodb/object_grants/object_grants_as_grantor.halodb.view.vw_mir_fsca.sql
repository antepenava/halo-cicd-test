-- liquibase formatted sql
-- changeset HALODB:1764246594248 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_fsca.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_fsca.sql:null:d0c8bdbd077c8b664f09095777446d2eb557cca6:create

grant delete on halodb.vw_mir_fsca to halo;

grant insert on halodb.vw_mir_fsca to halo;

grant select on halodb.vw_mir_fsca to halo with grant option;

grant select on halodb.vw_mir_fsca to interface_datamart with grant option;

grant update on halodb.vw_mir_fsca to halo;

