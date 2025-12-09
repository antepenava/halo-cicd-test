-- liquibase formatted sql
-- changeset HALODB:1764246599986 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_sdb_x_gom_regreq.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_sdb_x_gom_regreq.sql:null:ea30aad502270973745f29fe8285c854c4fe2392:create

grant delete on halodb.vw_sdb_x_gom_regreq to halo;

grant insert on halodb.vw_sdb_x_gom_regreq to halo;

grant select on halodb.vw_sdb_x_gom_regreq to halo with grant option;

grant select on halodb.vw_sdb_x_gom_regreq to interface_datamart with grant option;

grant update on halodb.vw_sdb_x_gom_regreq to halo;

